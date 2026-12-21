-- Hidden Enemies (5727): as on live (client quest data, builds 70790-71427) the quest has the objective
-- "Gauge Neeru Fireblade's reaction" (480284, monster 3216 x1) and quest flags 0. Ours was a completion-event quest
-- with no objective, so the quest log and map showed nothing to do and no marker at Neeru.
-- Neeru's Burning Blade talk (gossip 3704 option 4, timed list 950000298) now gives that credit instead of completing
-- the quest outright, and the map shows Neeru for the objective and Thrall for the hand-in.

UPDATE `quest_template` SET `Flags` = 0 WHERE `ID` = 5727;
UPDATE `quest_template_addon` SET `SpecialFlags` = `SpecialFlags` & ~2 WHERE `ID` = 5727;

DELETE FROM `quest_objectives` WHERE `ID` = 480284;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`,
    `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`) VALUES
(480284, 5727, 0, 0, 0, 3216, 1, 0, 0, 0, 0, 0, 1, 'Gauge Neeru Fireblade\'s reaction', 71427);

-- Neeru's talk: kill credit 3216 for the player (was 152 COMPLETE_QUEST 5727)
UPDATE `smart_scripts` SET `action_type` = 33, `action_param1` = 3216, `action_param2` = 0, `action_param3` = 0,
    `comment` = 'Neeru Fireblade - Burning Blade talk - Hidden Enemies credit 3216 (VMaNGOS gossip_scripts 66)'
WHERE `entryorguid` = 950000298 AND `source_type` = 9 AND `id` = 0;

-- Map: objective at Neeru (Cleft of Shadow), hand-in at Thrall (the old single point sat at Neeru)
DELETE FROM `quest_poi` WHERE `QuestID` = 5727;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`,
    `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(5727, 0, 0, -1, 0, 0, 1, 1454, 0, 1, 0, 0, 0, 0, 0, 0),
(5727, 0, 1, 0, 480284, 3216, 1, 1454, 0, 1, 0, 0, 0, 0, 0, 0);
DELETE FROM `quest_poi_points` WHERE `QuestID` = 5727;
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(5727, 0, 0, 1920, -4126, 43, 0),
(5727, 1, 0, 1801, -4375, -17, 0);
