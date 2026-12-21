-- Hyjal Summit: data from the 17 Dec online sweep (ONLINE-DATA-SWEEP-1217.md: Wowhead's WoW Forever NPC pages, method.gg and
-- mobalytics guides of the live fights). Goes with the scripts in classic_instance_forever_raids.cpp (same commit).
-- 1. The Wild King's live creature is 250079 Valdrus Blackthorne (Wowhead: every Wild King spell on its page, display 136172).
--    Stand-in 8387015 is renumbered to it (spawn 48181015, loot list, level, stats and script come along). Health unchanged.
-- 2. Live displays from the same pages: Wild Spirit 256654 = 125159, the council's Treant 275929 = 864.
-- The phase changes (Wild King 85/65/45%, Sylvestris 80/60%), 6 Treants, 20 yd council auras, Barkskin and Baelin's stun are
-- in the script. INFERRED: the name shown (the live name, no title), scales 1.0. Safe to run again.
DELETE FROM `creature_template` WHERE `entry` = 250079 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387015) AS `s`);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 250079 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387015) AS `s`);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 250079 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387015) AS `s`);
DELETE FROM `creature_classic_level` WHERE `entry` = 250079 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387015) AS `s`);
DELETE FROM `creature_classic_stats` WHERE `entry` = 250079 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387015) AS `s`);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (250079,8387015);
UPDATE `creature_template` SET `entry` = 250079 WHERE `entry` = 8387015;
UPDATE `creature_template_difficulty` SET `Entry` = 250079 WHERE `Entry` = 8387015;
UPDATE `creature_template_model` SET `CreatureID` = 250079 WHERE `CreatureID` = 8387015;
UPDATE `creature_classic_level` SET `entry` = 250079 WHERE `entry` = 8387015;
UPDATE `creature_classic_stats` SET `entry` = 250079 WHERE `entry` = 8387015;
UPDATE `creature` SET `id` = 250079 WHERE `id` = 8387015 AND `guid` = 48181015;
-- the loot rows keep their list id 8387015 (LootID); only the creature changes
UPDATE `creature_template` SET `name` = 'Valdrus Blackthorne', `subname` = NULL, `AIName` = '', `ScriptName` = 'classic_boss_hyjal_wild_king' WHERE `entry` = 250079;
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136172, `DisplayScale` = 1.0 WHERE `CreatureID` = 250079 AND `Idx` = 0;
UPDATE `creature_template_model` SET `CreatureDisplayID` = 125159, `DisplayScale` = 1.0 WHERE `CreatureID` = 256654 AND `Idx` = 0;
UPDATE `creature_template_model` SET `CreatureDisplayID` = 864, `DisplayScale` = 1.0 WHERE `CreatureID` = 275929 AND `Idx` = 0;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136172,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060,2061,2062,2063,2064,2065,2066,2067,2192,2241,2242,2243,2244,2245,2246,2247,2248,2249,2250,2251,2252,2253,2254,2255,2256,2257,2258,2259,2260,2261,2262);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 125159,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1824,1825,6148,6197,8175,10045,12432,12769,126244,138338,140473,145653,146538);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 864,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1923,1988,2033,2077,2078,2079,2168,2451,5848,5849,6350,6351,8824,9590,9591,9592,9593,10621,13098,13173,14354,27211,118592,119336,123593,130229,131966,131978,138335,142451,144015,148424,148425,148426);
