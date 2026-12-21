-- Tauren Cultivation twins, second pass (bug thread 4, row 854). 2026_10_14_00 made a twin for 45 herbs as entry 9700000 + herb
-- (Stunted Silverleaf 9556161). Two problems:
-- 1. Those entries are above 8388607 (2^23 - 1). An object GUID holds only 23 bits of entry, so a twin shown to the client carried
--    a cut-down entry (9701617 Silverleaf twin -> GameObject-1313009-..., an entry with no template: no name).
-- 2. The live Classic twins are in the world DB now (657380 Silverleaf, 657383 Earthroot, ... 657460 Briarthorn, VerifiedBuild
--    70124-71037), with the same model and loot as our copies, so the script picked one of two twins at random.
-- So: the old made-up twins go; a herb with a live twin (same model, loot, lock 4522) uses that one; the others get a made-up twin
-- at 7900000 + herb (all below 2^23). Plain INSERT on purpose: if an entry in that range were taken by something else this fails
-- loudly instead of overwriting it. Safe to run again (the delete below only takes our twins: type 3 chests with lock 4522).
DELETE FROM `gameobject_template` WHERE `entry` IN (9701617,9701619,9701620,9701621,9701622,9701623,9701628,9702041,9702042,9702043,9702044,9702045,9702046,9702866,9703724,9703725,9703726,9703727,9703729,9703730,9842140,9842141,9842142,9842143,9842144,9842145,9876583,9876584,9876586,9876587,9876588,9876589,9876636,9876637,9876638,9876639,9876640,9876641,9876642,9880164,9880165,9880166,9880167,9880168,9556161);
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (9701617,9701619,9701620,9701621,9701622,9701623,9701628,9702041,9702042,9702043,9702044,9702045,9702046,9702866,9703724,9703725,9703726,9703727,9703729,9703730,9842140,9842141,9842142,9842143,9842144,9842145,9876583,9876584,9876586,9876587,9876588,9876589,9876636,9876637,9876638,9876639,9876640,9876641,9876642,9880164,9880165,9880166,9880167,9880168,9556161);

DROP TEMPORARY TABLE IF EXISTS `cultivation_herbs_tmp`;
CREATE TEMPORARY TABLE `cultivation_herbs_tmp` (`herb` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `cultivation_herbs_tmp` (`herb`) VALUES (1617),(1619),(1620),(1621),(1622),(1623),(1628),(2041),(2042),(2043),(2044),(2045),(2046),(2866),(3724),(3725),(3726),(3727),(3729),(3730),(142140),(142141),(142142),(142143),(142144),(142145),(176583),(176584),(176586),(176587),(176588),(176589),(176636),(176637),(176638),(176639),(176640),(176641),(176642),(180164),(180165),(180166),(180167),(180168),(656161);
-- herbs that already have a live twin keep it
DELETE FROM `cultivation_herbs_tmp` WHERE `herb` IN (
    SELECT h.`entry` FROM `gameobject_template` h
    JOIN `gameobject_template` t ON t.`type` = 3 AND t.`Data0` = 4522 AND t.`displayId` = h.`displayId` AND t.`Data1` = h.`Data1` AND t.`entry` < 7900000
    WHERE h.`entry` IN (1617,1619,1620,1621,1622,1623,1628,2041,2042,2043,2044,2045,2046,2866,3724,3725,3726,3727,3729,3730,142140,142141,142142,142143,142144,142145,176583,176584,176586,176587,176588,176589,176636,176637,176638,176639,176640,176641,176642,180164,180165,180166,180167,180168,656161));
DELETE FROM `cultivation_herbs_tmp` WHERE `herb` + 7900000 > 8388607;

DELETE t FROM `gameobject_template` t JOIN `cultivation_herbs_tmp` c ON t.`entry` = 7900000 + c.`herb` WHERE t.`type` = 3 AND t.`Data0` = 4522;
DELETE a FROM `gameobject_template_addon` a JOIN `cultivation_herbs_tmp` c ON a.`entry` = 7900000 + c.`herb`
    WHERE NOT EXISTS (SELECT 1 FROM `gameobject_template` t WHERE t.`entry` = a.`entry`);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 7900000 + h.`entry`, h.`type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, 4522, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, 158458, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, '', '', '', 0 FROM `gameobject_template` h JOIN `cultivation_herbs_tmp` c ON c.`herb` = h.`entry`;
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`,`mingold`,`maxgold`,`artkit0`,`artkit1`,`artkit2`,`artkit3`,`artkit4`,`WorldEffectID`,`AIAnimKitID`)
SELECT 7900000 + h.`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID` FROM `gameobject_template_addon` h JOIN `cultivation_herbs_tmp` c ON c.`herb` = h.`entry`;
DROP TEMPORARY TABLE `cultivation_herbs_tmp`;
