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

#include "UpdateFetcher.h"
#include "CryptoHash.h"
#include "DBUpdater.h"
#include "Field.h"
#include "Log.h"
#include "QueryResult.h"
#include "Util.h"
#include <boost/filesystem/directory.hpp>
#include <boost/filesystem/operations.hpp>
#include <fstream>
#include <sstream>

using namespace boost::filesystem;

struct UpdateFetcher::DirectoryEntry
{
    DirectoryEntry(Path const& path_, State state_) : path(path_), state(state_) { }

    Path const path;
    State const state;
};

UpdateFetcher::UpdateFetcher(Path const& sourceDirectory,
    std::function<void(std::string const&)> const& apply,
    std::function<void(Path const& path)> const& applyFile,
    std::function<QueryResult(std::string const&)> const& retrieve) :
        _sourceDirectory(std::make_unique<Path>(sourceDirectory)), _apply(apply), _applyFile(applyFile),
        _retrieve(retrieve)
{
}

UpdateFetcher::~UpdateFetcher() = default;

UpdateFetcher::LocaleFileStorage UpdateFetcher::GetFileList() const
{
    LocaleFileStorage files;
    DirectoryStorage directories = ReceiveIncludedDirectories();
    for (auto const& entry : directories)
        FillFileListRecursively(entry.path, files, entry.state, 1);

    return files;
}

void UpdateFetcher::FillFileListRecursively(Path const& path, LocaleFileStorage& storage, State const state, uint32 const depth) const
{
    static uint32 const MAX_DEPTH = 10;
    static directory_iterator const end;

    for (directory_iterator itr(path); itr != end; ++itr)
    {
        if (is_directory(itr->path()))
        {
            if (depth < MAX_DEPTH)
                FillFileListRecursively(itr->path(), storage, state, depth + 1);
        }
        else if (itr->path().extension() == ".sql")
        {
            TC_LOG_TRACE("sql.updates", "Added locale file \"{}\".", itr->path().filename().generic_string());

            LocaleFileEntry const entry = { itr->path(), state };

            // Check for doubled filenames
            // Because elements are only compared by their filenames, this is ok
            if (storage.contains(entry))
            {
                TC_LOG_FATAL("sql.updates", "Duplicate filename \"{}\" occurred. Because updates are ordered " \
                    "by their filenames, every name needs to be unique!", itr->path().generic_string());

                throw UpdateException("Updating failed, see the log for details.");
            }

            storage.insert(entry);
        }
    }
}

UpdateFetcher::DirectoryStorage UpdateFetcher::ReceiveIncludedDirectories() const
{
    DirectoryStorage directories;

    QueryResult const result = _retrieve("SELECT `path`, `state` FROM `updates_include`");
    if (!result)
        return directories;

    do
    {
        Field* fields = result->Fetch();

        std::string path = fields[0].GetString();
        if (path.starts_with("$"))
            path = _sourceDirectory->generic_string() + path.substr(1);

        Path const p(path);

        if (!is_directory(p))
        {
            TC_LOG_WARN("sql.updates", "DBUpdater: Given update include directory \"{}\" does not exist, skipped!", p.generic_string());
            continue;
        }

        DirectoryEntry const entry = { p, AppliedFileEntry::StateConvert(fields[1].GetStringView()) };
        directories.push_back(entry);

        TC_LOG_TRACE("sql.updates", "Added applied file \"{}\" from remote.", p.filename().generic_string());

    } while (result->NextRow());

    return directories;
}

UpdateFetcher::AppliedFileStorage UpdateFetcher::ReceiveAppliedFiles() const
{
    AppliedFileStorage map;

    QueryResult result = _retrieve("SELECT `name`, `hash`, `state`, UNIX_TIMESTAMP(`timestamp`) FROM `updates` ORDER BY `name` ASC");
    if (!result)
        return map;

    do
    {
        Field* fields = result->Fetch();

        AppliedFileEntry const entry = { fields[0].GetString(), fields[1].GetString(),
            AppliedFileEntry::StateConvert(fields[2].GetStringView()), fields[3].GetUInt64() };

        map.insert(std::make_pair(entry.name, entry));
    }
    while (result->NextRow());

    return map;
}

std::string UpdateFetcher::ReadSQLUpdate(boost::filesystem::path const& file) const
{
    // Classic 1.60 fork: read the raw bytes on every platform (see SqlFileHashes for the two hashes made from them)
    std::ifstream in(file.c_str(), std::ios::binary);
    if (!in.is_open())
    {
        TC_LOG_FATAL("sql.updates", "Failed to open the sql update \"{}\" for reading! "
                     "Stopping the server to keep the database integrity, "
                     "try to identify and solve the issue or disable the database updater.",
                     file.generic_string());

        throw UpdateException("Opening the sql update failed!");
    }

    auto update = [&in]  {
        std::ostringstream ss;
        ss << in.rdbuf();
        return ss.str();
    }();

    in.close();
    return update;
}

namespace
{
// Classic 1.60 fork: a SQL file has two possible stored hashes. Before 2026-10-14 the file was read in text mode, which turns
// CRLF into LF only on Windows: files with CRLF bytes in their git copy (the world baselines have line breaks inside text
// strings) were stored with the LF hash by Windows and the raw hash by Linux. Both mean "already applied"; the LF hash is the one
// stored from now on, so a database moved between Windows and Linux never re-runs a file just because of line endings.
struct SqlFileHashes
{
    std::string Normalized; // CRLF -> LF, the hash stored from now on
    std::string Raw;        // bytes as they are (what Linux stored before)

    bool Matches(std::string const& stored) const { return stored == Normalized || stored == Raw; }
};

SqlFileHashes HashSqlFile(std::string const& raw)
{
    std::string normalized = raw;
    std::size_t out = 0;
    for (std::size_t i = 0; i < normalized.size(); ++i)
        if (normalized[i] != '\r' || i + 1 >= normalized.size() || normalized[i + 1] != '\n')
            normalized[out++] = normalized[i];
    normalized.resize(out);

    return { ByteArrayToHexStr(Trinity::Crypto::SHA1::GetDigestOf(normalized)), ByteArrayToHexStr(Trinity::Crypto::SHA1::GetDigestOf(raw)) };
}

// Classic 1.60 fork: custom files whose only change since they shipped is in their -- comment lines (2026-12-03: a
// contributor's name taken out of the comments). A database that holds the hash of the shipped file gets the new hash
// stored without running the file again, so the edit does not re-run these files and every custom file after them.
// Add a row here only when nothing but comment lines changed.
struct CommentOnlyEdit
{
    char const* File;
    char const* ShippedHash; // hash of the file as it shipped (CRLF -> LF)
};

CommentOnlyEdit const CommentOnlyEdits[] =
{
    { "2026_11_12_34_world_classic_tome_of_divinity_handout.sql", "0117D764D0D17EBB7C24089635FCD7B9ADE9105E" },
    { "2026_11_12_35_world_classic_sm_whitemane_resurrection.sql", "3789C3E2305014E9C1BF4BB29CE33D24D87914FB" },
    { "2026_11_12_36_world_forever_whispering_horror_one_spawn.sql", "1524665893F4AF54C606E21B90EFB95097BB0E8B" },
    { "2026_11_12_37_world_classic_baron_rivendare_no_evade_on_pull.sql", "4FF4605FB771AB74BAE5882753CFD65A4B5016A5" },
    { "2026_11_12_38_world_forever_goldshire_jason_mathers_fish.sql", "6AA65825BB75872B62E1F70F4C6D353DB1D37825" },
    { "2026_11_16_59_world_local_clean_rows_from_replaced_files.sql", "606024E7689EA21BB63185A14741295EA5CA57FF" },
    { "2026_11_16_60_world_local_quest_and_spawn_repairs.sql", "F14C9DC98523043282F570ABEA8EB0BEB9A0EA8F" },
    { "2026_11_16_61_world_local_banner_focus_and_grunt.sql", "5EDEEE055BB08FB5484467B0AA81E7370E19C303" },
    { "2026_11_16_62_world_local_lakeshire_poster.sql", "DE7DD03471E2904918123CF115C6618D0F290316" },
    { "2026_11_16_63_world_local_lakeshire_poster_height.sql", "0D16CE39BD5A8E3C58074EB88062C5BA74E7DE47" },
    { "2026_11_16_64_world_local_warpwood_crusher_scale.sql", "B4B52BB3BE6BF4E8771237462917C74E71C335BD" },
    { "2026_11_16_65_world_local_darnassus_guild_vault.sql", "3781F4FE5177B0C23CF508F0E3AA8CC657512CB5" },
    { "2026_11_16_66_world_local_respawn_three_zones.sql", "093DA61D84CAEA0F3569E854EF6193654575604E" },
    { "2026_11_16_67_world_local_respawn_open_world.sql", "4A43D501BD7C77BE68ED989B8E3F37C34C973CB6" },
    { "2026_11_16_68_world_local_quest_and_spawn_repairs_held.sql", "1CA94CF6D776145A8EEBAE3891AB1060EF97CEAE" },
    { "2026_11_16_69_world_local_daggerfang_pool.sql", "8045D78037701E4D9B9E3EDA8EF8A85DC6D685D6" },
    { "2026_11_16_70_world_local_whispering_forest_longtooth_horror.sql", "7A9852F76CAF0C333B402EBF62AFDD393B9A46F3" },
    { "2026_11_16_71_world_local_lynessa_spawn.sql", "EEF3560C3B2DB77129EFC4B8476EA41BAACEFF38" },
    { "2026_11_16_72_world_local_rethban_objective.sql", "448B8D7E08167016D09893BF6687460BCDE19477" },
    { "2026_11_16_73_world_local_banner_of_the_fallen_objective.sql", "FABB685102FB2ADBE28A2ACEB99785D59FF7BA09" },
    // 0.1.44: a first name taken out of the comments; these hashes are the copies dev databases applied before that.
    { "2026_12_13_50_hotfixes_forever_live_ruru_texts_1212.sql", "041B1BE062AB6B30C48F6B929A4EC3D03D519908" },
    { "2026_12_13_51_hotfixes_forever_live_pushes_114969_115019.sql", "3979189AAEE616000D8F7BA14720183258DFA5CE" },
    { "2026_12_11_59_world_forever_antonio_bolero_menu.sql", "5AD28093F9E710F3BFFF9AA429763045137938F8" },
    { "2026_12_13_44_world_forever_mokvar_tier05_unlocks.sql", "F89F0CD39562FB9317C53F8A894389E34C095556" },
    { "2026_12_13_89_world_forever_raid_melee_live.sql", "E875984B2A68534F63C478EE67D279C00FF91056" },
    { "2026_12_15_70_world_forever_live_sniff_fixes_1215.sql", "8BE59742233EE3D9F8EFECD8A46EFB4E29B0E4F5" },
    { "2026_12_14_89_world_forever_raid_loot_best_guess_orphans.sql", "79C21C25A80875AD1673068E74DD28FA2085E7C3" },
    { "2026_12_16_80_world_forever_barrow_best_guess_fights.sql", "8F7ED25ABAB646C650F2849D6007EA4FF5F9D0AB" },
    { "2026_12_16_81_world_forever_barrow_best_guess_south_trash.sql", "52155289D03BF467E76BB650DCF94EADBA9C5AA6" },
    { "2026_12_16_82_world_forever_barrow_best_guess_umbrinoth.sql", "6A0D8B50CD3FC95A90267B7FE471999A406E6F1D" },
    { "2026_12_17_33_world_forever_open_world_elite_melee_level_band.sql", "07E7CCB9C4675888AF03FEF05B537BBC0DD411F4" },
    { "2026_12_17_80_world_forever_hyjal_summit_trash.sql", "AEC02C10A9255624EF54A9BC50C42D5C9498938E" },
    { "2026_12_17_81_world_forever_hyjal_summit_best_guess_fights.sql", "A51A29A921FE7AAAD636ED714871561B2623D435" },
    { "2026_12_17_83_world_forever_hyjal_summit_portal_between_torches.sql", "F5243DB024E65F10D494128DDB570A011416BA6E" },
    { "2026_12_19_40_world_classic_ruru_creature_names.sql", "913FA35221A5FF5F19167A36D77385ED02F177E1" },
    { "2026_12_19_81_world_forever_barrow_umbrinoth_slash_mark_fix.sql", "2B707624E1AB5129E746AFD40FE97396438A0569" },
};

bool IsCommentOnlyEdit(std::string const& fileName, std::string const& storedHash)
{
    for (CommentOnlyEdit const& edit : CommentOnlyEdits)
        if (fileName == edit.File && StringEqualI(storedHash, edit.ShippedHash))
            return true;
    return false;
}
}

UpdateResult UpdateFetcher::Update(bool const redundancyChecks,
                                   bool const allowRehash,
                                   bool const archivedRedundancy,
                                   int32 const cleanDeadReferencesMaxCount) const
{
    LocaleFileStorage const available = GetFileList();
    AppliedFileStorage applied = ReceiveAppliedFiles();

    size_t countRecentUpdates = 0;
    size_t countArchivedUpdates = 0;

    // Count updates
    for (auto const& [_, appliedFile] : applied)
        if (appliedFile.state == RELEASED)
            ++countRecentUpdates;
        else
            ++countArchivedUpdates;

    // Fill hash to name cache
    HashToFileNameStorage hashToName;
    for (auto const& [name, appliedFile] : applied)
        hashToName.try_emplace(appliedFile.hash, name);

    size_t importedUpdates = 0;

    // Classic 1.60 fork: our custom files build on each other (a later file changes rows an earlier one writes, e.g. the sniff
    // import and the fixes after it). Once a custom file is applied again because it changed, every later custom file is applied
    // again too, else the earlier file silently undoes their changes (2026-10-05: the skinning fix lost to a re-run sniff import).
    // All custom files are written to be safe to run again, except the world baselines: they are a dump of the world at their
    // place in the update order (plain VALUES lists that only fit the table layouts of that moment), so they are never applied
    // again; a change to the rows they hold belongs in a new custom file.
    auto isCustomFile = [](Path const& path) { return path.generic_string().find("/custom/") != std::string::npos; };
    auto isBaselineFile = [&](Path const& path) { return isCustomFile(path) && path.filename().string().find("_baseline_") != std::string::npos; };
    bool reapplyLaterCustomFiles = false;

    for (auto const& availableQuery : available)
    {
        std::string availableQueryFilename = availableQuery.first.filename().string();

        TC_LOG_DEBUG("sql.updates", "Checking update \"{}\"...", availableQueryFilename);

        AppliedFileStorage::const_iterator iter = applied.find(availableQueryFilename);
        if (iter != applied.end())
        {
            // If redundancy is disabled, skip it, because the update is already applied.
            if (!redundancyChecks)
            {
                TC_LOG_DEBUG("sql.updates", ">> Update is already applied, skipping redundancy checks.");
                applied.erase(iter);
                continue;
            }

            // If the update is in an archived directory and is marked as archived in our database, skip redundancy checks (archived updates never change).
            if (!archivedRedundancy && (iter->second.state == ARCHIVED) && (availableQuery.second == ARCHIVED))
            {
                TC_LOG_DEBUG("sql.updates", ">> Update is archived and marked as archived in database, skipping redundancy checks.");
                applied.erase(iter);
                continue;
            }
        }

        // Calculate a Sha1 hash based on query content.
        SqlFileHashes const hashes = HashSqlFile(ReadSQLUpdate(availableQuery.first));
        std::string const& hash = hashes.Normalized;

        UpdateMode mode = MODE_APPLY;

        // Update is not in our applied list
        if (iter == applied.end())
        {
            // Catch renames (different filename, but same hash)
            HashToFileNameStorage::const_iterator hashIter = hashToName.find(hashes.Normalized);
            if (hashIter == hashToName.end())
                hashIter = hashToName.find(hashes.Raw);
            if (hashIter != hashToName.end())
            {
                // Check if the original file was removed. If not, we've got a problem.
                LocaleFileStorage::const_iterator localeIter = available.find(hashIter->second);

                // Conflict!
                if (localeIter != available.end())
                {
                    TC_LOG_WARN("sql.updates", ">> It seems like the update \"{}\" \'{}\' was renamed, but the old file is still there! "
                        "Treating it as a new file! (It is probably an unmodified copy of the file \"{}\")",
                            availableQueryFilename, hash.substr(0, 7),
                                localeIter->first.filename().string());
                }
                // It is safe to treat the file as renamed here
                else
                {
                    TC_LOG_INFO("sql.updates", ">> Renaming update \"{}\" to \"{}\" \'{}\'.",
                        hashIter->second, availableQueryFilename, hash.substr(0, 7));

                    RenameEntry(hashIter->second, availableQueryFilename);
                    applied.erase(hashIter->second);
                    continue;
                }
            }
            // Apply the update if it was never seen before.
            else
            {
                TC_LOG_INFO("sql.updates", ">> Applying update \"{}\" \'{}\'...",
                    availableQueryFilename, hash.substr(0, 7));
            }
        }
        // Rehash the update entry if it exists in our database with an empty hash.
        else if (allowRehash && iter->second.hash.empty())
        {
            mode = MODE_REHASH;

            TC_LOG_INFO("sql.updates", ">> Re-hashing update \"{}\" \'{}\'...", availableQueryFilename,
                hash.substr(0, 7));
        }
        else
        {
            bool const sameFile = hashes.Matches(iter->second.hash);

            // A changed baseline is not run again (see isBaselineFile); only its hash is updated.
            if (!sameFile && isBaselineFile(availableQuery.first))
            {
                mode = MODE_REHASH;

                TC_LOG_ERROR("sql.updates", ">> Baseline \"{}\" changed \'{}\' -> \'{}\'. Baselines are never applied again (not safe to "
                    "re-run on a finished database), only re-hashed. Rows it should change belong in a new sql/custom file.",
                    availableQueryFilename, iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            // Only comment lines changed since it shipped (see CommentOnlyEdits): store the new hash, do not run it.
            else if (!sameFile && IsCommentOnlyEdit(availableQueryFilename, iter->second.hash))
            {
                mode = MODE_REHASH;

                TC_LOG_INFO("sql.updates", ">> Re-hashing update \"{}\" \'{}\' -> \'{}\' (only comment lines changed)...",
                    availableQueryFilename, iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            // If the hash of the files differs from the one stored in our database, reapply the update (because it changed).
            else if (!sameFile)
            {
                TC_LOG_INFO("sql.updates", ">> Reapplying update \"{}\" \'{}\' -> \'{}\' (it changed)...", availableQueryFilename,
                    iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            else if (reapplyLaterCustomFiles && isCustomFile(availableQuery.first) && !isBaselineFile(availableQuery.first))
            {
                TC_LOG_INFO("sql.updates", ">> Reapplying update \"{}\" \'{}\' (an earlier custom file was applied again)...",
                    availableQueryFilename, hash.substr(0, 7));
            }
            // Same file, stored with the raw hash of an older Linux build: store the line-ending independent hash, do not run it.
            else if (iter->second.hash != hash)
            {
                mode = MODE_REHASH;

                TC_LOG_INFO("sql.updates", ">> Re-hashing update \"{}\" \'{}\' -> \'{}\' (same file, line-ending independent hash)...",
                    availableQueryFilename, iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            else
            {
                // If the file wasn't changed and just moved, update its state (if necessary).
                if (iter->second.state != availableQuery.second)
                {
                    TC_LOG_DEBUG("sql.updates", ">> Updating the state of \"{}\" to \'{}\'...",
                        availableQueryFilename, AppliedFileEntry::StateConvert(availableQuery.second));

                    UpdateState(availableQueryFilename, availableQuery.second);
                }

                TC_LOG_DEBUG("sql.updates", ">> Update is already applied and matches the hash \'{}\'.", hash.substr(0, 7));

                applied.erase(iter);
                continue;
            }
        }

        uint32 speed = 0;
        AppliedFileEntry const file = { availableQueryFilename, hash, availableQuery.second, 0 };

        switch (mode)
        {
            case MODE_APPLY:
                speed = Apply(availableQuery.first);
                if (iter != applied.end() && isCustomFile(availableQuery.first))
                    reapplyLaterCustomFiles = true;
                [[fallthrough]];
            case MODE_REHASH:
                UpdateEntry(file, speed);
                break;
        }

        if (iter != applied.end())
            applied.erase(iter);

        if (mode == MODE_APPLY)
            ++importedUpdates;
    }

    // Cleanup up orphaned entries (if enabled)
    if (!applied.empty())
    {
        bool const doCleanup = (cleanDeadReferencesMaxCount < 0) || (applied.size() <= static_cast<size_t>(cleanDeadReferencesMaxCount));

        for (auto const& entry : applied)
        {
            TC_LOG_WARN("sql.updates", ">> The file \'{}\' was applied to the database, but is missing in" \
                " your update directory now!", entry.first);

            if (doCleanup)
                TC_LOG_INFO("sql.updates", "Deleting orphaned entry \'{}\'...", entry.first);
        }

        if (doCleanup)
            CleanUp(applied);
        else
        {
            TC_LOG_ERROR("sql.updates", "Cleanup is disabled! There were {} dirty files applied to your database, " \
                "but they are now missing in your source directory!", applied.size());
        }
    }

    return UpdateResult(importedUpdates, countRecentUpdates, countArchivedUpdates);
}

uint32 UpdateFetcher::Apply(Path const& path) const
{
    using Time = std::chrono::high_resolution_clock;

    // Benchmark query speed
    auto const begin = Time::now();

    // Update database
    _applyFile(path);

    // Return the time it took the query to apply
    return uint32(std::chrono::duration_cast<std::chrono::milliseconds>(Time::now() - begin).count());
}

void UpdateFetcher::UpdateEntry(AppliedFileEntry const& entry, uint32 const speed) const
{
    std::string const update = Trinity::StringFormat(R"(REPLACE INTO `updates` (`name`, `hash`, `state`, `speed`) VALUES ("{}", "{}", '{}', {}))",
        entry.name, entry.hash, entry.GetStateAsString(), speed);

    // Update database
    _apply(update);
}

void UpdateFetcher::RenameEntry(std::string const& from, std::string const& to) const
{
    // Delete the target if it exists
    {
        std::string const update = "DELETE FROM `updates` WHERE `name`=\"" + to + "\"";

        // Update database
        _apply(update);
    }

    // Rename
    {
        std::string const update = "UPDATE `updates` SET `name`=\"" + to + "\" WHERE `name`=\"" + from + "\"";

        // Update database
        _apply(update);
    }
}

void UpdateFetcher::CleanUp(AppliedFileStorage const& storage) const
{
    if (storage.empty())
        return;

    std::stringstream update;
    size_t remaining = storage.size();

    update << "DELETE FROM `updates` WHERE `name` IN(";

    for (auto const& entry : storage)
    {
        update << "\"" << entry.first << "\"";
        if ((--remaining) > 0)
            update << ", ";
    }

    update << ")";

    // Update database
    _apply(update.str());
}

void UpdateFetcher::UpdateState(std::string const& name, State const state) const
{
    std::string const update = Trinity::StringFormat(R"(UPDATE `updates` SET `state`='{}' WHERE `name`="{}")", AppliedFileEntry::StateConvert(state), name);

    // Update database
    _apply(update);
}

std::string UpdateFetcher::PathCompare::MakeComparisonObject(LocaleFileEntry const& arg)
{
    return arg.first.filename().string();
}
