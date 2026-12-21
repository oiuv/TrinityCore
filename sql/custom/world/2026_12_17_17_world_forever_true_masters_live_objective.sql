-- The True Masters (4185, Bolvar -> Lady Prestor -> Bolvar): as on live (client quest data, builds 70790-71427) the quest has
-- the objective "Advice from Lady Prestor" (476332, monster 269760 x1) and quest flags 8. Ours was a completion-event quest
-- (flags 10) with no objective, so the log and the map showed nothing to do.
-- Lady Prestor's talk (gossip 60402 option 0, timed list 950000293) now gives that credit instead of completing the quest
-- outright. 269760 is the live credit id; it had no template on the realm (name from the objective, same layout as the
-- other [DNT] credit templates).

UPDATE `quest_template` SET `Flags` = 8 WHERE `ID` = 4185;
UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` & ~2 WHERE `ID` = 4185;

DELETE FROM `quest_objectives` WHERE `ID` = 476332;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`,
    `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`) VALUES
(476332, 4185, 0, 0, 0, 269760, 1, 0, 0, 0, 0, 0, 1, 'Advice from Lady Prestor', 71427);

DELETE FROM `creature_template` WHERE `entry` = 269760;
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID` = 0 AND `Entry` = 269760;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 269760;
DELETE FROM `creature_classic_level` WHERE `entry` = 269760;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(269760,0,0,'[DNT] Kill Credit: Advice from Lady Prestor',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(269760,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(269760,0,11686,1.0,1.0,-1);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (269760,60,60);

-- Lady Prestor's talk: kill credit 269760 for the player (was 152 COMPLETE_QUEST 4185)
UPDATE `smart_scripts` SET `action_type` = 33, `action_param1` = 269760, `action_param2` = 0, `action_param3` = 0,
    `comment` = 'Lady Katrana Prestor - talk - The True Masters credit 269760 (VMaNGOS gossip_scripts 60402)'
WHERE `entryorguid` = 950000293 AND `source_type` = 9 AND `id` = 0;

-- Map: objective at Lady Prestor (the hand-in point at Bolvar stays)
DELETE FROM `quest_poi` WHERE `QuestID` = 4185 AND `Idx1` = 2;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`,
    `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(4185, 0, 2, 0, 476332, 269760, 0, 1429, 0, 1, 0, 0, 0, 0, 0, 0);
DELETE FROM `quest_poi_points` WHERE `QuestID` = 4185 AND `Idx1` = 2;
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(4185, 2, 0, -8438, 331, 123, 0);
