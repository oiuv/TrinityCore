-- WoW Forever: 97267 Unsullied Owl Statuette and the Watcher who takes it, Thera Duskwhisper 268606 (Winterspring, beside
-- Nelanna Keeneye at the Barrow Deeps camp). The owl 275985 drops from Barrow Deeps trash on live; the drop itself is the
-- raid thread's loot side (their Barrow trash kit left it out because this quest was not on the server).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf: quests.enUS 71427 (title,
-- details and objective text, level 60 / min 60, flags, objective id 475680 on item 275985, money 4500, Watchers 2819 override
-- 150000), npcs 71346 (Thera takes 97267, position Winterspring 6621.2,-4074.6, level 63), creatures/creature_details 71427
-- (elite, humanoid, display 145525 scale 1.08, health x10, type flags 0x8000000, friendly). Changed: converted to our tables.
-- INFERRED: Thera's height (Nelanna's checked spot 2 yards away), facing, faction (Nelanna's), model size (display 145525 shares
-- no model with a sized display; Nelanna's values), the request/reward texts (live's are not known). Thera's greeting (live text
-- known, its text id is not) is left out: she answers with her quest list.
-- Ids: creature guid 48188002 (this thread's block). Safe to run again.

-- Thera Duskwhisper (copy of Nelanna Keeneye's template with live's own values)
DELETE FROM `creature_template` WHERE `entry`=268606;
DELETE FROM `creature_template_difficulty` WHERE `Entry`=268606;
DELETE FROM `creature_template_model` WHERE `CreatureID`=268606;
DELETE FROM `creature_classic_level` WHERE `entry`=268606;
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template` WHERE `entry`=266861;
UPDATE `tmp_c` SET `entry`=268606, `name`='Thera Duskwhisper', `subname`=NULL, `npcflag`=2, `Classification`=1, `type`=7, `unit_class`=1, `VerifiedBuild`=71427;
INSERT INTO `creature_template` SELECT * FROM `tmp_c`;
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry`=266861 AND `DifficultyID`=0;
UPDATE `tmp_c` SET `Entry`=268606, `HealthModifier`=10, `CreatureDifficultyID`=352255, `TypeFlags`=134217728, `VerifiedBuild`=71427;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_c`;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (268606,0,145525,1.08,1,71427);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (268606,63,63);
DELETE FROM `creature_model_info` WHERE `DisplayID`=145525;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (145525,0.306,1.5,0,0);
DELETE FROM `creature` WHERE `guid`=48188002;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48188002,268606,1,0,0,'0',0,0,0,-1,0,0,6621.2,-4074.6,662.5,3.14,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);

-- 97267 Unsullied Owl Statuette (started by the owl, taken by Thera)
DELETE FROM `quest_template` WHERE `ID`=97267;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=95926;
UPDATE `tmp_q` SET `ID`=97267, `QuestType`=2, `QuestSortID`=16871, `QuestInfoID`=0, `RewardXPDifficulty`=0, `RewardXPMultiplier`=1, `RewardNextQuest`=0,
    `Flags`=3145728, `FlagsEx`=0, `FlagsEx2`=0, `StartItem`=275985, `AllowableRaces`=18446744073709551615,
    `RewardChoiceItemID1`=0, `RewardChoiceItemQuantity1`=0, `RewardChoiceItemID2`=0, `RewardChoiceItemQuantity2`=0, `RewardChoiceItemID3`=0, `RewardChoiceItemQuantity3`=0,
    `RewardFactionID1`=2819, `RewardFactionValue1`=0, `RewardFactionOverride1`=150000, `RewardFactionID2`=0, `RewardFactionValue2`=0,
    `LogTitle`='Unsullied Owl Statuette', `LogDescription`='Bring the Unsullied Owl Statuette to someone interested.',
    `QuestDescription`='<You discovered an intriguing owl figurine while exploring the Barrow Deeps. It is carved out of an unusual and durable stone, with two sapphires socketed into its eyes. A small hum of magic accompanies a subtle, dying glow from the two gemstones.$B$BThe Watchers standing vigil outside of the tunnels would likely be interested in this discovery.>',
    `VerifiedBuild`=71427;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=97267;
DELETE FROM `quest_classic_level` WHERE `ID`=97267;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97267,60,60,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97267;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97267,4500,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=97267;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475680,97267,1,0,0,275985,1,0,0,0,0,0,1,'',71427);
DELETE FROM `quest_request_items` WHERE `ID`=97267;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (97267,'What have you found down there?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=97267;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (97267,'This was carved by our own. The Watchers thank you for returning it, $n.',0);
DELETE FROM `creature_questender` WHERE `quest`=97267;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (268606,97267);
