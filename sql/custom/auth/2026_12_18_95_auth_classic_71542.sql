-- WoW Forever client 1.60.1.71542 (Battle.net update seen 18 December 2026, live hotfixes rewritten for it at 01:11 UTC).
-- Public data for 71542 shows no table layout change against 71427 (the table definitions list 71542 on the same layout as 71427 for
-- every table). Data changes are small: 3 staff items (266151-266153) and some hotfix pushes, all delivered by the client and hotfixes.
-- So 71542 gets what 71427 gets.
-- Realm 70 stays on gamebuild 70707. A 71542 client sees and joins it when bnetserver.conf and worldserver.conf have 71542 in
-- Realm.AlsoAcceptBuilds (the repack's start script writes it from repack\client-builds.txt); this row lets bnetserver and worldserver
-- accept that client. 71542 clients get the 70790 numbering (Classic.Build70790.FirstBuild = 70790 covers every later build) until a
-- 71542 change is known.
-- No auth key is known for 71542: keep Network.SkipBuildAuthKeyCheck = 1 in worldserver.conf.
-- Every older build stays accepted. bnetserver and worldserver read build_info only at startup: restart both once after this update.
-- Safe to run again.
DELETE FROM `build_info` WHERE `build`=71542;
INSERT INTO `build_info` (`build`,`majorVersion`,`minorVersion`,`bugfixVersion`,`hotfixVersion`) VALUES
(71542,1,60,1,NULL);
