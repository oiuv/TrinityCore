-- Hyjal Summit: live fight shapes from the 17 Dec online sweep (method.gg and mobalytics guides of the live fights, Wowhead's
-- WoW Forever NPC pages for ids, displays and spell lists). Goes with the scripts in classic_instance_forever_raids.cpp
-- (same commit). Every guess is in RAID-GUESSES-1216.md.
-- 1. Time-Lost Battalion: three bosses handing over by health (Vaelorian 250081, Basaltus 250080, Astraea 261790). Our
--    single creature 263564 becomes Vaelorian (spawn 48181002, loot list 263564 kept: Wowhead lists that loot on Vaelorian);
--    Basaltus and Astraea are copies of it (no loot of their own), spawned beside him (guids 48182204-48182205).
--    INFERRED: each has a third of the old health, so the whole fight keeps the old total; spots 6 yd to his sides.
-- 2. Gharalis the Abyssal 250075 moves to a script (his spells and timers are unchanged); Kathris's spirit 254472 (display
--    136184) rises when he falls. INFERRED: her health is 15% of his.
-- 3. Bandalar wears Thorns Aura 1250462 from the pull (the hit is 1330887, by script).
-- 4. Old Gloomlurker: Revolting Strike 1271844 (+10% physical damage taken, Icy Veins) on the tank; a Mist-Forgotten Horror
--    within 15 yd of him has Renewing Fog 1289927 (heals 10% a second), gone when it is pulled away (live). Timer INFERRED.
-- 5. Anara Chillwind turns from lunar to shadow at 50% health (live), not after 60 s, and casts Lunar Cascade then, once.
-- Left out (no data or no client support yet): Singularity (its area triggers 42814/42815 have no rows), Boulder Toss
-- (summon data), Battalion add waves, the Pearls of Elune opening of Gharalis, Unnerving Mist. Safe to run again.

-- 1. Time-Lost Battalion
UPDATE `creature_classic_stats` SET `health_multiplier` = `health_multiplier` / 3 WHERE `entry` = 263564;
DELETE FROM `creature_template` WHERE `entry` = 250081 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 263564) AS `s`);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 250081 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 263564) AS `s`);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 250081 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 263564) AS `s`);
DELETE FROM `creature_classic_level` WHERE `entry` = 250081 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 263564) AS `s`);
DELETE FROM `creature_classic_stats` WHERE `entry` = 250081 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 263564) AS `s`);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (263564,250081,250080,261790);
UPDATE `creature_template` SET `entry` = 250081 WHERE `entry` = 263564;
UPDATE `creature_template_difficulty` SET `Entry` = 250081 WHERE `Entry` = 263564;
UPDATE `creature_template_model` SET `CreatureID` = 250081 WHERE `CreatureID` = 263564;
UPDATE `creature_classic_level` SET `entry` = 250081 WHERE `entry` = 263564;
UPDATE `creature_classic_stats` SET `entry` = 250081 WHERE `entry` = 263564;
UPDATE `creature` SET `id` = 250081 WHERE `id` = 263564 AND `guid` = 48181002;
UPDATE `creature_template` SET `name` = 'Vaelorian', `subname` = NULL, `AIName` = '', `ScriptName` = 'classic_boss_hyjal_time_lost_battalion' WHERE `entry` = 250081;
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136165, `DisplayScale` = 1.0 WHERE `CreatureID` = 250081 AND `Idx` = 0;

DELETE FROM `creature_template` WHERE `entry` IN (250080,261790,254472);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (250080,261790,254472);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (250080,261790,254472);
DELETE FROM `creature_classic_level` WHERE `entry` IN (250080,261790,254472);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (250080,261790,254472);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (250075,254472);

-- copies: Vaelorian 250081 -> Basaltus 250080 and Astraea 261790, Gharalis 250075 -> Kathris's spirit 254472
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template` WHERE `entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `entry` = 250080;
INSERT INTO `creature_template` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `Entry` = 250080;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template_model` WHERE `CreatureID` = 250081 AND `Idx` = 0;
UPDATE `tmp_hyjal_copy` SET `CreatureID` = 250080;
INSERT INTO `creature_template_model` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_classic_level` WHERE `entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `entry` = 250080;
INSERT INTO `creature_classic_level` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_classic_stats` WHERE `entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `entry` = 250080;
INSERT INTO `creature_classic_stats` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template` WHERE `entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `entry` = 261790;
INSERT INTO `creature_template` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `Entry` = 261790;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template_model` WHERE `CreatureID` = 250081 AND `Idx` = 0;
UPDATE `tmp_hyjal_copy` SET `CreatureID` = 261790;
INSERT INTO `creature_template_model` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_classic_level` WHERE `entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `entry` = 261790;
INSERT INTO `creature_classic_level` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_classic_stats` WHERE `entry` = 250081;
UPDATE `tmp_hyjal_copy` SET `entry` = 261790;
INSERT INTO `creature_classic_stats` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template` WHERE `entry` = 250075;
UPDATE `tmp_hyjal_copy` SET `entry` = 254472;
INSERT INTO `creature_template` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 250075;
UPDATE `tmp_hyjal_copy` SET `Entry` = 254472;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_template_model` WHERE `CreatureID` = 250075 AND `Idx` = 0;
UPDATE `tmp_hyjal_copy` SET `CreatureID` = 254472;
INSERT INTO `creature_template_model` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_classic_level` WHERE `entry` = 250075;
UPDATE `tmp_hyjal_copy` SET `entry` = 254472;
INSERT INTO `creature_classic_level` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
CREATE TEMPORARY TABLE `tmp_hyjal_copy` AS SELECT * FROM `creature_classic_stats` WHERE `entry` = 250075;
UPDATE `tmp_hyjal_copy` SET `entry` = 254472;
INSERT INTO `creature_classic_stats` SELECT * FROM `tmp_hyjal_copy`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_copy`;
UPDATE `creature_template` SET `name` = 'Basaltus' WHERE `entry` = 250080;
UPDATE `creature_template` SET `name` = 'Astraea' WHERE `entry` = 261790;
UPDATE `creature_template` SET `name` = 'Kathris', `subname` = NULL, `AIName` = '', `ScriptName` = 'classic_npc_hyjal_kathris_spirit' WHERE `entry` = 254472;
UPDATE `creature_template_difficulty` SET `LootID` = 0, `SkinLootID` = 0, `PickPocketLootID` = 0, `GoldMin` = 0, `GoldMax` = 0 WHERE `Entry` IN (250080,261790,254472);
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136166, `DisplayScale` = 1.0 WHERE `CreatureID` = 250080 AND `Idx` = 0;
UPDATE `creature_template_model` SET `CreatureDisplayID` = 142976, `DisplayScale` = 1.0 WHERE `CreatureID` = 261790 AND `Idx` = 0;
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136184, `DisplayScale` = 1.0 WHERE `CreatureID` = 254472 AND `Idx` = 0;
UPDATE `creature_classic_stats` SET `health_multiplier` = `health_multiplier` * 0.15 WHERE `entry` = 254472;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136165,IFNULL(MAX(`BoundingRadius`),1.0),IFNULL(MAX(`CombatReach`),3.0),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060,2061,2062,2063,2064,2065,2066,2067,2192,2241,2242,2243,2244,2245,2246,2247,2248,2249,2250,2251,2252,2253,2254,2255,2256,2257,2258,2259,2260,2261,2262);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136166,IFNULL(MAX(`BoundingRadius`),1.0),IFNULL(MAX(`CombatReach`),3.0),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1918,3166,3216,5229,6028,6209,6910,6912,8269,9210,9490,10037,10040,10041,10042,10044,10317,11986,12162,12232,12233,12293,12309,12813,12814,12815,12816,14633,14674,14675,142608);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 142976,IFNULL(MAX(`BoundingRadius`),1.0),IFNULL(MAX(`CombatReach`),3.0),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1267,2158,6294,8471,9345,15991,148997);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136184,IFNULL(MAX(`BoundingRadius`),1.0),IFNULL(MAX(`CombatReach`),3.0),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (139628);
DELETE FROM `creature` WHERE `guid` IN (48182204,48182205);
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_spawn`;
CREATE TEMPORARY TABLE `tmp_hyjal_spawn` AS SELECT * FROM `creature` WHERE `guid` = 48181002;
UPDATE `tmp_hyjal_spawn` SET `guid` = 48182204, `id` = 250080, `position_x` = `position_x` + 6 * COS(`orientation` + PI() / 2), `position_y` = `position_y` + 6 * SIN(`orientation` + PI() / 2), `curHealthPct` = NULL;
INSERT INTO `creature` SELECT * FROM `tmp_hyjal_spawn`;
UPDATE `tmp_hyjal_spawn` SET `guid` = 48182205, `id` = 261790, `position_x` = `position_x` - 12 * COS(`orientation` + PI() / 2), `position_y` = `position_y` - 12 * SIN(`orientation` + PI() / 2);
INSERT INTO `creature` SELECT * FROM `tmp_hyjal_spawn`;
DROP TEMPORARY TABLE IF EXISTS `tmp_hyjal_spawn`;

-- 2. Gharalis
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_hyjal_gharalis' WHERE `entry` = 250075;

-- 3./4. Bandalar, Old Gloomlurker, Mist-Forgotten Horror
DELETE FROM `spell_script_names` WHERE `spell_id` = 1250462 AND `ScriptName` = 'classic_aura_hyjal_bandalar_thorns';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1250462,'classic_aura_hyjal_bandalar_thorns');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 249790 AND `id` = 31) OR (`entryorguid` = 250070 AND `id` = 31) OR (`entryorguid` = 257495 AND `id` IN (1,2)));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249790,0,31,0,'',4,0,100,0,0,0,0,0,0,'',11,1250462,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bandalar - Thorns Aura on himself at the pull (live spell list)'),
(250070,0,31,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1271844,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Old Gloomlurker - Revolting Strike on victim (Icy Veins; timer INFERRED)'),
(257495,0,1,0,'',0,0,100,0,1000,1000,2000,2000,0,'',11,1289927,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mist-Forgotten Horror - Renewing Fog while within 15 yd of Old Gloomlurker (live)'),
(257495,0,2,0,'',0,0,100,0,1000,1000,2000,2000,0,'',28,1289927,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mist-Forgotten Horror - Renewing Fog gone when pulled away from Old Gloomlurker');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceEntry` = 257495 AND `SourceGroup` IN (2,3);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,2,257495,0,0,29,1,250070,15,0,0,0,0,'','Mist-Forgotten Horror - Renewing Fog only within 15 yd of Old Gloomlurker'),
(22,3,257495,0,0,29,1,250070,15,0,1,0,0,'','Mist-Forgotten Horror - drop Renewing Fog when more than 15 yd from Old Gloomlurker');

-- 5. Anara Chillwind: shadow half at 50% health with one Lunar Cascade (rows of world 2026_12_13_81)
UPDATE `smart_scripts` SET `event_type` = 2, `event_flags` = 1, `event_param1` = 0, `event_param2` = 50, `event_param3` = 0, `event_param4` = 0, `link` = 27, `comment` = 'Anara Chillwind - shadow half at 50% health (live, method.gg)' WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 21;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` IN (26,27);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249787,0,27,0,'',61,0,100,0,0,0,0,0,0,'',11,1288388,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Cascade once, at the turn to shadow (live)');
