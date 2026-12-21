/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "MySQLConnection.h"
#include "Common.h"
#include "IoContext.h"
#include "Log.h"
#include "MySQLHacks.h"
#include "MySQLPreparedStatement.h"
#include "PreparedStatement.h"
#include "QueryResult.h"
#include "StringConvert.h"
#include "Timer.h"
#include "Transaction.h"
#include "Util.h"
#include <errmsg.h>
#include "MySQLWorkaround.h"
#include <mysqld_error.h>
#include <algorithm>
#include <atomic>

namespace
{
    std::atomic<uint32> ConnectTimeout{ 5 };
    std::atomic<uint32> OutageTime{ 300 };

    // Each thread's database call in progress: when it started (getMSTime, never 0), or 0. Threads register their slot once,
    // and a call only stores into its own slot, so a query costs two relaxed stores; GetLongestWaitMs reads every slot.
    struct WaitSlots
    {
        std::mutex Lock;
        std::vector<std::shared_ptr<std::atomic<uint32>>> Slots;
    };

    WaitSlots& GetWaitSlots()
    {
        static WaitSlots slots;
        return slots;
    }

    std::atomic<uint32>& ThisThreadWaitSlot()
    {
        thread_local std::shared_ptr<std::atomic<uint32>> slot = []
        {
            auto newSlot = std::make_shared<std::atomic<uint32>>(0);
            WaitSlots& slots = GetWaitSlots();
            std::scoped_lock lock(slots.Lock);
            slots.Slots.push_back(newSlot);
            return newSlot;
        }();
        return *slot;
    }

    // Marks this thread as waiting on the database for its lifetime; a nested call (a retry, a reconnect) keeps the outer start
    class DatabaseWait
    {
    public:
        DatabaseWait() : _slot(ThisThreadWaitSlot()), _outer(_slot.load(std::memory_order_relaxed) == 0)
        {
            if (_outer)
                _slot.store(std::max<uint32>(getMSTime(), 1), std::memory_order_relaxed);
        }

        ~DatabaseWait()
        {
            if (_outer)
                _slot.store(0, std::memory_order_relaxed);
        }

        DatabaseWait(DatabaseWait const&) = delete;
        DatabaseWait& operator=(DatabaseWait const&) = delete;

    private:
        std::atomic<uint32>& _slot;
        bool _outer;
    };
}

void MySQLConnection::SetTimeouts(uint32 connectTimeout, uint32 outageTime)
{
    ConnectTimeout = connectTimeout;
    OutageTime = outageTime;
}

uint32 MySQLConnection::GetOutageTimeMs()
{
    return OutageTime * IN_MILLISECONDS;
}

uint32 MySQLConnection::GetLongestWaitMs()
{
    uint32 const now = getMSTime();
    uint32 longest = 0;
    WaitSlots& slots = GetWaitSlots();
    std::scoped_lock lock(slots.Lock);
    for (std::shared_ptr<std::atomic<uint32>> const& slot : slots.Slots)
        if (uint32 const since = slot->load(std::memory_order_relaxed))
            longest = std::max(longest, getMSTimeDiff(since, now));
    return longest;
}

MySQLConnectionInfo::MySQLConnectionInfo(std::string const& infoString)
{
    std::vector<std::string_view> tokens = Trinity::Tokenize(infoString, ';', true);

    if (tokens.size() != 5 && tokens.size() != 6)
        return;

    host.assign(tokens[0]);
    port_or_socket.assign(tokens[1]);
    user.assign(tokens[2]);
    password.assign(tokens[3]);
    database.assign(tokens[4]);

    if (tokens.size() == 6)
        ssl.assign(tokens[5]);
}

struct MySQLConnection::WorkerThread
{
    std::thread ThreadHandle;
    boost::asio::executor_work_guard<Trinity::Asio::IoContextExecutor> WorkGuard;
};

MySQLConnection::MySQLConnection(MySQLConnectionInfo& connInfo, ConnectionFlags connectionFlags) :
m_reconnecting(false),
m_prepareError(false),
m_Mysql(nullptr),
m_connectionInfo(connInfo),
m_connectionFlags(connectionFlags)
{
}

MySQLConnection::~MySQLConnection()
{
    Close();
}

void MySQLConnection::Close()
{
    // Stop the worker thread before the statements are cleared
    if (m_workerThread)
    {
        m_workerThread->WorkGuard.reset();
        m_workerThread->ThreadHandle.join();
        m_workerThread.reset();
    }

    m_stmts.clear();

    if (m_Mysql)
    {
        mysql_close(m_Mysql);
        m_Mysql = nullptr;
    }
}

uint32 MySQLConnection::Open()
{
    MYSQL *mysqlInit;
    mysqlInit = mysql_init(nullptr);
    if (!mysqlInit)
    {
        TC_LOG_ERROR("sql.sql", "Could not initialize Mysql connection to database `{}`", m_connectionInfo.database);
        return CR_UNKNOWN_ERROR;
    }

    int port = 0;
    char const* unix_socket = nullptr;

    mysql_options(mysqlInit, MYSQL_SET_CHARSET_NAME, "utf8mb4");
    // Bounds each reconnect attempt while the database is unreachable (packets dropped, not refused): without it one attempt
    // waits until TCP gives up. 0 leaves the library's default.
    if (unsigned int const connectTimeout = ConnectTimeout)
        mysql_options(mysqlInit, MYSQL_OPT_CONNECT_TIMEOUT, (char const*)&connectTimeout);
    if (m_connectionInfo.host != ".")
    {
        port = Trinity::StringTo<int32>(m_connectionInfo.port_or_socket).value_or(0);
    }
    else                                                                        // named pipe/unix socket option
    {
#if TRINITY_PLATFORM == TRINITY_PLATFORM_WINDOWS
        unsigned int opt = MYSQL_PROTOCOL_PIPE;
#else
        m_connectionInfo.host = "localhost";
        unix_socket = m_connectionInfo.port_or_socket.c_str();
        unsigned int opt = MYSQL_PROTOCOL_SOCKET;
#endif
        mysql_options(mysqlInit, MYSQL_OPT_PROTOCOL, (char const*)&opt);

#if !defined(MARIADB_VERSION_ID) && MYSQL_VERSION_ID >= 80000
        /*
          ensure connections over named pipes work for users authenticating with caching_sha2_password

          If the mysql server is restarted, and you connect it using named pipe, the connection will fail and it will continue to fail until you connect it using tcp.
          Source: https://bugs.mysql.com/bug.php?id=106852
        */
        MySQLBool geterverPublicKey = MySQLBool(1);
        mysql_options(mysqlInit, MYSQL_OPT_GET_SERVER_PUBLIC_KEY, (char const*)&geterverPublicKey);
#endif
    }

    if (!m_connectionInfo.ssl.empty())
    {
#if !defined(MARIADB_VERSION_ID) && MYSQL_VERSION_ID >= 80000
        mysql_ssl_mode opt_use_ssl = SSL_MODE_DISABLED;
        if (m_connectionInfo.ssl == "ssl")
        {
            opt_use_ssl = SSL_MODE_REQUIRED;
        }
        mysql_options(mysqlInit, MYSQL_OPT_SSL_MODE, (char const*)&opt_use_ssl);
#else
        MySQLBool opt_use_ssl = MySQLBool(0);
        if (m_connectionInfo.ssl == "ssl")
        {
            opt_use_ssl = MySQLBool(1);
        }
        mysql_options(mysqlInit, MYSQL_OPT_SSL_ENFORCE, (char const*)&opt_use_ssl);
#endif
    }

    m_Mysql = reinterpret_cast<MySQLHandle*>(mysql_real_connect(mysqlInit, m_connectionInfo.host.c_str(), m_connectionInfo.user.c_str(),
        m_connectionInfo.password.c_str(), m_connectionInfo.database.c_str(), port, unix_socket, 0));

    if (m_Mysql)
    {
        if (!m_reconnecting)
        {
            TC_LOG_INFO("sql.sql", "MySQL client library: {}", mysql_get_client_info());
            TC_LOG_INFO("sql.sql", "MySQL server ver: {} ", mysql_get_server_info(m_Mysql));
            // MySQL version above 5.1 IS required in both client and server and there is no known issue with different versions above 5.1
            // if (mysql_get_server_version(m_Mysql) != mysql_get_client_version())
            //     TC_LOG_INFO("sql.sql", "[WARNING] MySQL client/server version mismatch; may conflict with behaviour of prepared statements.");
        }

        TC_LOG_INFO("sql.sql", "Connected to MySQL database at {}", m_connectionInfo.host);
        mysql_autocommit(m_Mysql, 1);

        // set connection properties to UTF8 to properly handle locales for different
        // server configs - core sends data in UTF8, so MySQL must expect UTF8 too
        mysql_set_character_set(m_Mysql, "utf8mb4");
        return 0;
    }
    else
    {
        TC_LOG_ERROR("sql.sql", "Could not connect to MySQL database at {}: {}", m_connectionInfo.host, mysql_error(mysqlInit));
        uint32 errorCode = mysql_errno(mysqlInit);
        mysql_close(mysqlInit);
        return errorCode;
    }
}

bool MySQLConnection::PrepareStatements()
{
    DoPrepareStatements();
    return !m_prepareError;
}

bool MySQLConnection::Execute(char const* sql)
{
    if (!m_Mysql)
        return false;

    DatabaseWait wait;

    {
        uint32 _s = getMSTime();

        if (mysql_query(m_Mysql, sql))
        {
            uint32 lErrno = mysql_errno(m_Mysql);

            TC_LOG_INFO("sql.sql", "SQL: {}", sql);
            TC_LOG_ERROR("sql.sql", "[{}] {}", lErrno, mysql_error(m_Mysql));

            if (_HandleMySQLErrno(lErrno))  // If it returns true, an error was handled successfully (i.e. reconnection)
            {
                if (_LostOpenTransaction())
                    return false;
                return Execute(sql);       // Try again
            }

            return false;
        }
        else
            TC_LOG_DEBUG("sql.sql", "[{} ms] SQL: {}", getMSTimeDiff(_s, getMSTime()), sql);
    }

    return true;
}

bool MySQLConnection::Execute(PreparedStatementBase* stmt)
{
    if (!m_Mysql)
        return false;

    DatabaseWait wait;

    uint32 index = stmt->GetIndex();

    MySQLPreparedStatement* m_mStmt = GetPreparedStatement(index);
    ASSERT(m_mStmt);            // Can only be null if preparation failed, server side error or bad query

    m_mStmt->BindParameters(stmt);

    MYSQL_STMT* msql_STMT = m_mStmt->GetSTMT();
    MYSQL_BIND* msql_BIND = m_mStmt->GetBind();

    uint32 _s = getMSTime();

    if (mysql_stmt_bind_param(msql_STMT, msql_BIND))
    {
        uint32 lErrno = mysql_errno(m_Mysql);
        TC_LOG_ERROR("sql.sql", "SQL(p): {}\n [ERROR]: [{}] {}", m_mStmt->getQueryString(), lErrno, mysql_stmt_error(msql_STMT));

        if (_HandleMySQLErrno(lErrno))  // If it returns true, an error was handled successfully (i.e. reconnection)
        {
            if (_LostOpenTransaction())
                return false;           // m_mStmt went with the old connection's statements: don't touch it
            return Execute(stmt);       // Try again
        }

        m_mStmt->ClearParameters();
        return false;
    }

    if (mysql_stmt_execute(msql_STMT))
    {
        uint32 lErrno = mysql_errno(m_Mysql);
        TC_LOG_ERROR("sql.sql", "SQL(p): {}\n [ERROR]: [{}] {}", m_mStmt->getQueryString(), lErrno, mysql_stmt_error(msql_STMT));

        if (_HandleMySQLErrno(lErrno))  // If it returns true, an error was handled successfully (i.e. reconnection)
        {
            if (_LostOpenTransaction())
                return false;           // m_mStmt went with the old connection's statements: don't touch it
            return Execute(stmt);       // Try again
        }

        m_mStmt->ClearParameters();
        return false;
    }

    TC_LOG_DEBUG("sql.sql", "[{} ms] SQL(p): {}", getMSTimeDiff(_s, getMSTime()), m_mStmt->getQueryString());

    m_mStmt->ClearParameters();
    return true;
}

bool MySQLConnection::_Query(PreparedStatementBase* stmt, MySQLPreparedStatement** mysqlStmt, MySQLResult** pResult, uint64* pRowCount, uint32* pFieldCount)
{
    if (!m_Mysql)
        return false;

    DatabaseWait wait;

    uint32 index = stmt->GetIndex();

    MySQLPreparedStatement* m_mStmt = GetPreparedStatement(index);
    ASSERT(m_mStmt);            // Can only be null if preparation failed, server side error or bad query

    m_mStmt->BindParameters(stmt);
    *mysqlStmt = m_mStmt;

    MYSQL_STMT* msql_STMT = m_mStmt->GetSTMT();
    MYSQL_BIND* msql_BIND = m_mStmt->GetBind();

    uint32 _s = getMSTime();

    if (mysql_stmt_bind_param(msql_STMT, msql_BIND))
    {
        uint32 lErrno = mysql_errno(m_Mysql);
        TC_LOG_ERROR("sql.sql", "SQL(p): {}\n [ERROR]: [{}] {}", m_mStmt->getQueryString(), lErrno, mysql_stmt_error(msql_STMT));

        if (_HandleMySQLErrno(lErrno))  // If it returns true, an error was handled successfully (i.e. reconnection)
            return _Query(stmt, mysqlStmt, pResult, pRowCount, pFieldCount);       // Try again

        m_mStmt->ClearParameters();
        return false;
    }

    if (mysql_stmt_execute(msql_STMT))
    {
        uint32 lErrno = mysql_errno(m_Mysql);
        TC_LOG_ERROR("sql.sql", "SQL(p): {}\n [ERROR]: [{}] {}",
            m_mStmt->getQueryString(), lErrno, mysql_stmt_error(msql_STMT));

        if (_HandleMySQLErrno(lErrno))  // If it returns true, an error was handled successfully (i.e. reconnection)
            return _Query(stmt, mysqlStmt, pResult, pRowCount, pFieldCount);      // Try again

        m_mStmt->ClearParameters();
        return false;
    }

    TC_LOG_DEBUG("sql.sql", "[{} ms] SQL(p): {}", getMSTimeDiff(_s, getMSTime()), m_mStmt->getQueryString());

    m_mStmt->ClearParameters();

    *pResult = reinterpret_cast<MySQLResult*>(mysql_stmt_result_metadata(msql_STMT));
    *pRowCount = mysql_stmt_num_rows(msql_STMT);
    *pFieldCount = mysql_stmt_field_count(msql_STMT);

    return true;
}

ResultSet* MySQLConnection::Query(char const* sql)
{
    if (!sql)
        return nullptr;

    DatabaseWait wait;
    MySQLResult* result = nullptr;
    MySQLField* fields = nullptr;
    uint64 rowCount = 0;
    uint32 fieldCount = 0;

    if (!_Query(sql, &result, &fields, &rowCount, &fieldCount))
        return nullptr;

    return new ResultSet(result, fields, rowCount, fieldCount);
}

bool MySQLConnection::_Query(const char* sql, MySQLResult** pResult, MySQLField** pFields, uint64* pRowCount, uint32* pFieldCount)
{
    if (!m_Mysql)
        return false;

    DatabaseWait wait;

    {
        uint32 _s = getMSTime();

        if (mysql_query(m_Mysql, sql))
        {
            uint32 lErrno = mysql_errno(m_Mysql);
            TC_LOG_INFO("sql.sql", "SQL: {}", sql);
            TC_LOG_ERROR("sql.sql", "[{}] {}", lErrno, mysql_error(m_Mysql));

            if (_HandleMySQLErrno(lErrno))      // If it returns true, an error was handled successfully (i.e. reconnection)
                return _Query(sql, pResult, pFields, pRowCount, pFieldCount);    // We try again

            return false;
        }
        else
            TC_LOG_DEBUG("sql.sql", "[{} ms] SQL: {}", getMSTimeDiff(_s, getMSTime()), sql);

        *pResult = reinterpret_cast<MySQLResult*>(mysql_store_result(m_Mysql));
        *pRowCount = mysql_affected_rows(m_Mysql);
        *pFieldCount = mysql_field_count(m_Mysql);
    }

    if (!*pResult )
        return false;

    if (!*pRowCount)
    {
        mysql_free_result(*pResult);
        return false;
    }

    *pFields = reinterpret_cast<MySQLField*>(mysql_fetch_fields(*pResult));

    return true;
}

// A reconnect while a transaction is open leaves the new connection in autocommit, with the statements already sent rolled back by
// the server. Re-running the failed statement there (as Execute does outside a transaction) split the transaction: what came before
// the loss was gone, what came after committed one statement at a time. So inside a transaction a reconnect fails the statement, and
// ExecuteTransaction runs the whole transaction again (Karrz1/ForeverCore issue #424, reported by pjerra).
bool MySQLConnection::_LostOpenTransaction()
{
    if (!m_inTransaction)
        return false;

    m_inTransaction = false;
    m_lostInTransaction = true;
    return true;
}

bool MySQLConnection::BeginTransaction()
{
    m_lostInTransaction = false;
    if (!Execute("START TRANSACTION"))
        return false;

    m_inTransaction = true;
    return true;
}

void MySQLConnection::RollbackTransaction()
{
    m_inTransaction = false;
    Execute("ROLLBACK");
}

bool MySQLConnection::CommitTransaction()
{
    bool const committed = Execute("COMMIT");
    m_inTransaction = false;
    return committed;
}

int MySQLConnection::ExecuteTransaction(std::shared_ptr<TransactionBase> transaction)
{
    std::vector<TransactionData> const& queries = transaction->m_queries;
    if (queries.empty())
        return -1;

    DatabaseWait wait;

    // A connection lost before the COMMIT was sent leaves nothing applied (the server rolls the open transaction back), so the whole
    // transaction is run again on the new connection. The queries are only cleaned up by the callers once it is all done.
    for (uint32 attempt = 1; ; ++attempt)
    {
        int const errorCode = TryExecuteTransaction(queries);
        if (!m_lostInTransaction)
            return errorCode;

        if (attempt >= 3)
        {
            TC_LOG_ERROR("sql.sql", "Transaction lost its connection {} times, giving up. {} queries not executed.", attempt, queries.size());
            return CR_SERVER_LOST;
        }

        TC_LOG_WARN("sql.sql", "Transaction lost its connection, running all {} queries again (attempt {}).", queries.size(), attempt + 1);
    }
}

int MySQLConnection::TryExecuteTransaction(std::vector<TransactionData> const& queries)
{
    if (!BeginTransaction())
        return m_lostInTransaction ? CR_SERVER_LOST : NonZeroLastError();

    for (auto itr = queries.begin(); itr != queries.end(); ++itr)
    {
        if (!std::visit([this](auto&& data) { return this->Execute(TransactionData::ToExecutable(data)); }, itr->query))
        {
            if (m_lostInTransaction)
                return CR_SERVER_LOST;  // nothing to roll back: the server already did

            TC_LOG_WARN("sql.sql", "Transaction aborted. {} queries not executed.", queries.size());
            int errorCode = NonZeroLastError();
            RollbackTransaction();
            return errorCode;
        }
    }

    // we might encounter errors during certain queries, and depending on the kind of error
    // we might want to restart the transaction. So to prevent data loss, we only clean up when it's all done.
    // This is done in calling functions DatabaseWorkerPool<T>::DirectCommitTransaction and TransactionTask::Execute,
    // and not while iterating over every element.

    // The COMMIT's own result was ignored, so a transaction the server refused to commit was reported as a success.
    if (!CommitTransaction())
    {
        if (m_lostInTransaction)
        {
            // The connection went while the COMMIT was on its way: it may or may not have been applied, and running the
            // transaction again could apply it twice. Report it, don't retry it.
            m_lostInTransaction = false;
            TC_LOG_ERROR("sql.sql", "Lost the connection during COMMIT: the transaction ({} queries) may or may not have been applied.", queries.size());
            return CR_SERVER_LOST;
        }

        int errorCode = NonZeroLastError();
        TC_LOG_WARN("sql.sql", "Transaction COMMIT failed with MySQL errno {}. {} queries not applied.", errorCode, queries.size());
        RollbackTransaction();
        return errorCode;
    }

    return 0;
}

int MySQLConnection::NonZeroLastError()
{
    uint32 const errorCode = GetLastError();
    return errorCode ? int(errorCode) : int(CR_UNKNOWN_ERROR);
}

size_t MySQLConnection::EscapeString(char* to, const char* from, size_t length)
{
    // The pool escapes on its first synchronous connection without locking it, so this can run while that connection is
    // reconnecting on another thread and has no handle (live segfaults in mysql_real_escape_string reading 0x341 of a null
    // MYSQL*). Escaping needs no server: without a handle, escape for the client character set (utf8mb4, ASCII-safe).
    if (MySQLHandle* handle = m_Mysql)
        return mysql_real_escape_string(handle, to, from, length);
    return mysql_escape_string(to, from, length);
}

void MySQLConnection::Ping()
{
    DatabaseWait wait;

    // A connection left without a handle (a reconnect that failed) crashed in mysql_ping(nullptr): reconnect it instead.
    if (!m_Mysql)
    {
        _HandleMySQLErrno(CR_CONN_HOST_ERROR);
        return;
    }

    if (mysql_ping(m_Mysql))
    {
        uint32 const error = mysql_errno(m_Mysql);
        TC_LOG_ERROR("sql.sql", "MySQL ping failed for database `{}`: [{}] {}", m_connectionInfo.database, error, mysql_error(m_Mysql));
        _HandleMySQLErrno(error);
    }
}

uint32 MySQLConnection::GetLastError()
{
    if (!m_Mysql)
        return CR_SERVER_GONE_ERROR;
    return mysql_errno(m_Mysql);
}

void MySQLConnection::StartWorkerThread(Trinity::Asio::IoContext* context)
{
    boost::asio::executor_work_guard executorWorkGuard = boost::asio::make_work_guard(context->get_executor()); // construct guard before thread starts running

    m_workerThread = std::make_unique<WorkerThread>(WorkerThread{
        .ThreadHandle = std::thread([context] { context->run(); }),
        .WorkGuard = std::move(executorWorkGuard)
    });
}

std::thread::id MySQLConnection::GetWorkerThreadId() const
{
    if (m_workerThread)
        return m_workerThread->ThreadHandle.get_id();

    return {};
}

bool MySQLConnection::LockIfReady()
{
    return m_Mutex.try_lock();
}

void MySQLConnection::Unlock()
{
    m_Mutex.unlock();
}

uint32 MySQLConnection::GetServerVersion() const
{
    return mysql_get_server_version(m_Mysql);
}

MySQLPreparedStatement* MySQLConnection::GetPreparedStatement(uint32 index)
{
    ASSERT(index < m_stmts.size(), "Tried to access invalid prepared statement index %u (max index " SZFMTD ") on database `%s`, connection type: %s",
        index, m_stmts.size(), m_connectionInfo.database.c_str(), (m_connectionFlags & CONNECTION_ASYNC) ? "asynchronous" : "synchronous");
    MySQLPreparedStatement* ret = m_stmts[index].get();
    if (!ret)
        TC_LOG_ERROR("sql.sql", "Could not fetch prepared statement {} on database `{}`, connection type: {}.",
            index, m_connectionInfo.database, (m_connectionFlags & CONNECTION_ASYNC) ? "asynchronous" : "synchronous");

    return ret;
}

void MySQLConnection::PrepareStatement(uint32 index, std::string_view sql, ConnectionFlags flags)
{
    // Check if specified query should be prepared on this connection
    // i.e. don't prepare async statements on synchronous connections
    // to save memory that will not be used.
    if (!(m_connectionFlags & flags))
    {
        m_stmts[index].reset();
        return;
    }

    MYSQL_STMT* stmt = mysql_stmt_init(m_Mysql);
    if (!stmt)
    {
        TC_LOG_ERROR("sql.sql", "In mysql_stmt_init() id: {}, sql: \"{}\"", index, sql);
        TC_LOG_ERROR("sql.sql", "{}", mysql_error(m_Mysql));
        m_prepareError = true;
    }
    else
    {
        if (mysql_stmt_prepare(stmt, sql.data(), static_cast<unsigned long>(sql.size())))
        {
            TC_LOG_ERROR("sql.sql", "In mysql_stmt_prepare() id: {}, sql: \"{}\"", index, sql);
            TC_LOG_ERROR("sql.sql", "{}", mysql_stmt_error(stmt));
            mysql_stmt_close(stmt);
            m_prepareError = true;
        }
        else
            m_stmts[index] = std::make_unique<MySQLPreparedStatement>(reinterpret_cast<MySQLStmt*>(stmt), std::string(sql));
    }
}

PreparedResultSet* MySQLConnection::Query(PreparedStatementBase* stmt)
{
    DatabaseWait wait;  // also covers fetching the rows (PreparedResultSet)
    MySQLPreparedStatement* mysqlStmt = nullptr;
    MySQLResult* result = nullptr;
    uint64 rowCount = 0;
    uint32 fieldCount = 0;

    if (!_Query(stmt, &mysqlStmt, &result, &rowCount, &fieldCount))
        return nullptr;

    if (mysql_more_results(m_Mysql))
    {
        mysql_next_result(m_Mysql);
    }
    return new PreparedResultSet(mysqlStmt->GetSTMT(), result, rowCount, fieldCount);
}

bool MySQLConnection::_HandleMySQLErrno(uint32 errNo)
{
    switch (errNo)
    {
        case CR_SERVER_GONE_ERROR:
        case CR_SERVER_LOST:
        case CR_SERVER_LOST_EXTENDED:
        case ER_SERVER_SHUTDOWN:    // a clean MySQL shutdown answers the query in progress with 1053: the connection is going away too
        {
            if (m_Mysql)
            {
                TC_LOG_ERROR("sql.sql", "Lost the connection to the MySQL server!");

                for (auto& stmt : m_stmts)
                    stmt.reset();
                mysql_close(m_Mysql);
                m_Mysql = nullptr;
            }
            [[fallthrough]];
        }
        case CR_CONN_HOST_ERROR:
        {
            TC_LOG_INFO("sql.sql", "Attempting to reconnect to the MySQL server...");

            DatabaseWait wait;
            m_reconnecting = true;

            // Keep trying for Database.OutageTime: a database restart or failover, or a network cut, of a few minutes is
            // ridden out, and the world server's freeze detector waits for this rather than crashing (FreezeDetector::Handler).
            uint32 const start = getMSTime();
            for (uint32 attempt = 1; ; ++attempt)
            {
                // Try again whatever the failed attempt answered. Passing its errno on gave up on any error not listed here:
                // while the MySQL container restarts its host name does not resolve (CR_UNKNOWN_HOST 2005), that fell to
                // "Unhandled MySQL errno", and the connection stayed open with no handle until a ping or escape on it crashed
                // (live segfaults in mysql_ping / mysql_real_escape_string on a null MYSQL*).
                uint32 const lErrno = Open();
                if (!lErrno)
                {
                    // Don't remove 'this' pointer unless you want to skip loading all prepared statements...
                    if (!this->PrepareStatements())
                    {
                        TC_LOG_FATAL("sql.sql", "Could not re-prepare statements!");
                        std::this_thread::sleep_for(std::chrono::seconds(10));
                        ABORT();
                    }

                    TC_LOG_INFO("sql.sql", "Successfully reconnected to {} @{}:{} ({}) after {} attempt(s) in {} ms.",
                        m_connectionInfo.database, m_connectionInfo.host, m_connectionInfo.port_or_socket,
                        (m_connectionFlags & CONNECTION_ASYNC) ? "asynchronous" : "synchronous", attempt, getMSTimeDiff(start, getMSTime()));

                    m_reconnecting = false;
                    return true;
                }

                uint32 const elapsed = getMSTimeDiff(start, getMSTime());
                if (elapsed >= GetOutageTimeMs())
                {
                    // Shut down the server when the mysql server isn't reachable for some time
                    TC_LOG_FATAL("sql.sql", "Failed to reconnect to the MySQL server in {} s (Database.OutageTime), "
                                 "terminating the server to prevent data corruption!", elapsed / IN_MILLISECONDS);

                    std::this_thread::sleep_for(std::chrono::seconds(10));
                    ABORT();
                }

                TC_LOG_ERROR("sql.sql", "Reconnect attempt {} failed with MySQL errno {}; trying again for up to {} more s.",
                    attempt, lErrno, (GetOutageTimeMs() - elapsed) / IN_MILLISECONDS);
                std::this_thread::sleep_for(std::chrono::seconds(3));
            }
        }

        case ER_LOCK_DEADLOCK:
            return false;    // Implemented in TransactionTask::Execute and DatabaseWorkerPool<T>::DirectCommitTransaction
        // Query related errors - skip query
        case ER_WRONG_VALUE_COUNT:
        case ER_DUP_ENTRY:
            return false;

        // Outdated table or database structure - terminate core
        case ER_BAD_FIELD_ERROR:
        case ER_NO_SUCH_TABLE:
            TC_LOG_ERROR("sql.sql", "Your database structure is not up to date. Please make sure you've executed all queries in the sql/updates folders.");
            std::this_thread::sleep_for(std::chrono::seconds(10));
            ABORT();
            return false;
        case ER_PARSE_ERROR:
            TC_LOG_ERROR("sql.sql", "Error while parsing SQL. Core fix required.");
            std::this_thread::sleep_for(std::chrono::seconds(10));
            ABORT();
            return false;
        default:
            TC_LOG_ERROR("sql.sql", "Unhandled MySQL errno {}. Unexpected behaviour possible.", errNo);
            return false;
    }
}
