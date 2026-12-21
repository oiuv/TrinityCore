-- Blackrock Depths: the hidden "Ever After" ledge (udesinjo, 12-17: "Ever After event creatures missing, back door missing").
-- Live (WoW Forever): on a ledge below the bridge east of the Ring of Law, the Rugged Traveler (222530) and the Ragged Traveler
-- (222531) wait; the Rugged Traveler gives and takes Ever After (82062, "Speak with the Rugged Traveler."), and a Door (441893,
-- spell 449013 -> teleport 449012) on the ledge is the one-way way out, to Lord Incendius. Anvilrage Patrols (222525) look for
-- them in the city. None of it was in our world data (only a stray creature_queststarter row for 82062).
-- Sources: EG Link (Efficient Games, CC BY 4.0, https://efficient.games), builds 71139/71309: creature_details (models, classes,
-- hp x3, creature difficulty ids), combat logs (spots, level 48, casts, Anvilrage Patrol hits 220-299), quests.enUS / texts.enUS /
-- turn_ins (82062 texts, level 56 min 48, rewards 221316, 3x 216619, 221315, 85 silver, rep 300 with 68/72/47/76),
-- object_details (441893 type 10, spell 449013, display 1189). Icy Veins WoW Forever news (route, door to Incendius).
-- INFERRED: heights (dev floor probe 12-17), the door's spot on the ledge, the teleport point (Incendius' platform), the patrols
-- standing still, factions (travelers 35, patrols 54 as the Anvilrage), the 5-minute despawn of live is not copied.
-- Spawn guids 48186005-48186010, object guid 48186011. Safe to run again.

-- creature templates (copies of Anvilrage Guardsman 8891, changed where live differs)
DELETE FROM `creature_template` WHERE `entry` IN (222525,222530,222531);
DROP TEMPORARY TABLE IF EXISTS `tmp_ct`;
CREATE TEMPORARY TABLE `tmp_ct` AS SELECT * FROM `creature_template` WHERE `entry` = 8891;
UPDATE `tmp_ct` SET `entry` = 222525, `name` = 'Anvilrage Patrol', `unit_class` = 2, `AIName` = 'SmartAI', `MovementType` = 0, `VerifiedBuild` = 71139;
INSERT INTO `creature_template` SELECT * FROM `tmp_ct`;
UPDATE `tmp_ct` SET `entry` = 222530, `name` = 'Rugged Traveler', `unit_class` = 1, `faction` = 35, `npcflag` = 3, `AIName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_ct`;
UPDATE `tmp_ct` SET `entry` = 222531, `name` = 'Ragged Traveler', `unit_class` = 8, `faction` = 35, `npcflag` = 0;
INSERT INTO `creature_template` SELECT * FROM `tmp_ct`;
DROP TEMPORARY TABLE `tmp_ct`;

DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (222525,222530,222531);
DROP TEMPORARY TABLE IF EXISTS `tmp_ctd`;
CREATE TEMPORARY TABLE `tmp_ctd` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 8891 AND `DifficultyID` = 0;
UPDATE `tmp_ctd` SET `Entry` = 222525, `CreatureDifficultyID` = 272574, `LootID` = 0, `PickPocketLootID` = 0, `HealthModifier` = 3, `ManaModifier` = 2;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_ctd`;
UPDATE `tmp_ctd` SET `Entry` = 222530, `CreatureDifficultyID` = 272581, `GoldMin` = 0, `GoldMax` = 0;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_ctd`;
UPDATE `tmp_ctd` SET `Entry` = 222531, `CreatureDifficultyID` = 272584;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_ctd`;
DROP TEMPORARY TABLE `tmp_ctd`;

DELETE FROM `creature_template_model` WHERE `CreatureID` IN (222525,222530,222531);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(222525,0,119500,1,1,71139),(222525,1,119501,1,1,71139),(222530,0,119499,1,1,71139),(222531,0,119498,1,1,71139);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(119498,0.347,1.5,0,0),(119499,0.347,1.5,0,0),(119500,0.347,1.5,0,0),(119501,0.347,1.5,0,0);

DELETE FROM `creature_classic_level` WHERE `entry` IN (222525,222530,222531);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (222525,48,48),(222530,48,48),(222531,48,48);
-- live hits 220-299 at level 48, before armor (EG Link); mid / 1.083 / 1.10 (high-level dungeon +10 %), as 2026_12_19_70
DELETE FROM `creature_classic_melee` WHERE `entry` = 222525;
INSERT INTO `creature_classic_melee` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES (222525,185.70,250.00,2000,2000);

-- Anvilrage Patrol: live casts Strike 15580 and Hammer of Justice 13005 (timers INFERRED)
DELETE FROM `smart_scripts` WHERE `entryorguid` = 222525 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(222525,0,0,0,'',0,0,100,0,3000,6000,6000,9000,0,'',11,15580,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anvilrage Patrol - In Combat - Cast Strike'),
(222525,0,1,0,'',0,0,100,0,8000,12000,15000,20000,0,'',11,13005,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Anvilrage Patrol - In Combat - Cast Hammer of Justice');

-- spawns (live spots; heights from the dev probe)
DELETE FROM `creature` WHERE `guid` BETWEEN 48186005 AND 48186010;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48186005,222530,230,0,0,'1',0,0,0,-1,0,0,753.67,-236.66,-92.44,3.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48186006,222531,230,0,0,'1',0,0,0,-1,0,0,752.23,-239.18,-92.44,3.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48186007,222525,230,0,0,'1',0,0,0,-1,0,0,369.56,-208.82,-71.87,0,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48186008,222525,230,0,0,'1',0,0,0,-1,0,0,384.93,-204.23,-68.67,3.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48186009,222525,230,0,0,'1',0,0,0,-1,0,0,384.05,-74.44,-63.49,0,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48186010,222525,230,0,0,'1',0,0,0,-1,0,0,398.82,-71.77,-62.29,3.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);

-- Ever After 82062 (copy of the BRD quest 3907 for the column layout, then live's values)
DELETE FROM `quest_template` WHERE `ID` = 82062;
DROP TEMPORARY TABLE IF EXISTS `tmp_qt`;
CREATE TEMPORARY TABLE `tmp_qt` AS SELECT * FROM `quest_template` WHERE `ID` = 3907;
UPDATE `tmp_qt` SET `ID` = 82062, `QuestType` = 2, `QuestInfoID` = 0, `QuestSortID` = 1584, `RewardNextQuest` = 0, `RewardXPDifficulty` = 6,
  `RewardXPMultiplier` = 1.15, `RewardMoneyDifficulty` = 0, `RewardBonusMoney` = 0, `RewardSpell` = 0, `StartItem` = 0, `Flags` = 34603008, `FlagsEx` = 0, `FlagsEx2` = 0,
  `RewardItem1` = 221316, `RewardAmount1` = 1, `RewardItem2` = 216619, `RewardAmount2` = 3, `RewardItem3` = 221315, `RewardAmount3` = 1, `RewardItem4` = 0, `RewardAmount4` = 0,
  `ItemDrop1` = 0, `ItemDropQuantity1` = 0, `ItemDrop2` = 0, `ItemDropQuantity2` = 0,
  `RewardChoiceItemID1` = 0, `RewardChoiceItemQuantity1` = 0, `RewardChoiceItemID2` = 0, `RewardChoiceItemQuantity2` = 0, `RewardChoiceItemID3` = 0, `RewardChoiceItemQuantity3` = 0,
  `RewardChoiceItemID4` = 0, `RewardChoiceItemQuantity4` = 0, `RewardChoiceItemID5` = 0, `RewardChoiceItemQuantity5` = 0, `RewardChoiceItemID6` = 0, `RewardChoiceItemQuantity6` = 0,
  `RewardFactionID1` = 68, `RewardFactionValue1` = 0, `RewardFactionOverride1` = 30000, `RewardFactionCapIn1` = 0,
  `RewardFactionID2` = 72, `RewardFactionValue2` = 0, `RewardFactionOverride2` = 30000, `RewardFactionCapIn2` = 0,
  `RewardFactionID3` = 47, `RewardFactionValue3` = 0, `RewardFactionOverride3` = 30000, `RewardFactionCapIn3` = 0,
  `RewardFactionID4` = 76, `RewardFactionValue4` = 0, `RewardFactionOverride4` = 30000, `RewardFactionCapIn4` = 0,
  `RewardFactionID5` = 0, `RewardFactionValue5` = 0, `RewardFactionOverride5` = 0, `RewardFactionCapIn5` = 0, `RewardFactionFlags` = 0,
  `AllowableRaces` = 18446744073709551615, `TimeAllowed` = 0, `AreaGroupID` = 0,
  `LogTitle` = 'Ever After', `LogDescription` = 'Speak with the Rugged Traveler.', `QuestDescription` = 'Had to be sure we could trust you. These kind of friends are hard to come by. $B$BThere''s a malignancy growing, a sinister faction within Azeroth. Both the Horde and Alliance are unwittingly working towards their own ends. Slowing their advances and forming information networks are all we have resources for.$B$BTake this, raise your spirits, and harken back to better days. There will be a time soon where we need our bolstered numbers for a show of force.',
  `AreaDescription` = '', `QuestCompletionLog` = '', `VerifiedBuild` = 71139;
INSERT INTO `quest_template` SELECT * FROM `tmp_qt`;
DROP TEMPORARY TABLE `tmp_qt`;
DELETE FROM `quest_classic_level` WHERE `ID` = 82062;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (82062,56,48,0);
DELETE FROM `quest_classic_money` WHERE `ID` = 82062;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (82062,8500,0);
DELETE FROM `quest_objectives` WHERE `QuestID` = 82062;
DELETE FROM `quest_template_addon` WHERE `ID` = 82062;
DELETE FROM `quest_offer_reward` WHERE `ID` = 82062;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(82062,0,0,0,0,0,0,0,0,'<You''re handed a small parcel with a shirt neatly folded over it.>',71139);
DELETE FROM `creature_queststarter` WHERE `quest` = 82062;
DELETE FROM `creature_questender` WHERE `quest` = 82062;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (222530,82062,71139);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (222530,82062,71139);

-- the Door: type 10, Data10 = spell 449013 (live's data row), one-way to Lord Incendius
DELETE FROM `gameobject_template` WHERE `entry` = 441893;
DROP TEMPORARY TABLE IF EXISTS `tmp_gt`;
CREATE TEMPORARY TABLE `tmp_gt` AS SELECT * FROM `gameobject_template` WHERE `entry` = 1721;
UPDATE `tmp_gt` SET `entry` = 441893, `type` = 10, `displayId` = 1189, `name` = 'Door', `size` = 1, `Data0` = 0, `Data1` = 0, `Data2` = 0, `Data3` = 3000,
  `Data10` = 449013, `Data22` = 122709, `Data23` = 1, `Data26` = 1, `Data32` = 1, `VerifiedBuild` = 71139;
INSERT INTO `gameobject_template` SELECT * FROM `tmp_gt`;
DROP TEMPORARY TABLE `tmp_gt`;
DELETE FROM `gameobject` WHERE `guid` = 48186011;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48186011,441893,230,0,0,'1',0,0,0,-1,757.0,-238.5,-92.43,0,0,0,0,1,7200,255,1,'',NULL,0);
-- 449013's periodic trigger 449012 teleports to its target position: Lord Incendius' platform (INFERRED spot, by his Fireguards)
DELETE FROM `spell_target_position` WHERE `ID` = 449012;
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(449012,0,0,230,866.0,-245.0,-71.7,5.9,0);
