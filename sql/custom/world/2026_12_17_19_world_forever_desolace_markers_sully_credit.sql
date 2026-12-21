-- Quest reports from Discord, 19 December.
-- 94873 Buying Friendship: Gelkis is offered by Gurda Wildmane only. The Felgur Twocuts row came from a Questie trace (the two
-- stand side by side); every EG Link capture of Felgur (builds 70888, 70959, 71037) lists only 1365/1366, and Gurda offers 94873.
-- Map markers for 93225 Carved Centaur Totems, 94872/94873 Buying Friendship and 96222 Khan Hratha, which had none. Turn-in
-- markers sit on the turn-in NPC. The 93225 area is the outline of the spawns of every centaur that drops the totem (the quest
-- says any clan throughout Desolace); the 96222 objective marker is the peak where the war horn calls Khan Hratha (event 1033).
-- Shapes are ours (INFERRED), live markers are not captured.
-- 95196 Watch Yer Back: nothing gave the "Speak with Sully" credit (260146), so the quest could never be finished. Speaking with
-- Sully McCleary behind the graveyard (260271, where the quest is handed in) now gives it (INFERRED: live gossip not captured).
-- Safe to run again.

DELETE FROM `creature_queststarter` WHERE `id`=5395 AND `quest`=94873;

DELETE FROM `quest_poi` WHERE `QuestID` IN (93225,94872,94873,96222);
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`,
    `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(93225, 0, 0, -1, 0, 0, 1, 1443, 0, 1, 0, 0, 0, 0, 0, 0),
(93225, 0, 1, 0, 9322500, 254432, 1, 1443, 0, 1, 0, 0, 0, 0, 0, 0),
(94872, 0, 0, -1, 0, 0, 1, 1443, 0, 1, 0, 0, 0, 0, 0, 0),
(94873, 0, 0, -1, 0, 0, 1, 1443, 0, 1, 0, 0, 0, 0, 0, 0),
(96222, 0, 0, -1, 0, 0, 1, 1443, 0, 1, 0, 0, 0, 0, 0, 0),
(96222, 0, 1, 0, 472537, 6077, 1, 1443, 0, 1, 0, 0, 0, 0, 0, 0);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (93225,94872,94873,96222);
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(93225, 0, 0, -1337, 1703, 90, 0),
(93225, 1, 0, -3119, 1252, 91, 0),
(93225, 1, 1, -3118, 1213, 91, 0),
(93225, 1, 2, -3099, 1158, 91, 0),
(93225, 1, 3, -3075, 1128, 91, 0),
(93225, 1, 4, -2843, 1060, 91, 0),
(93225, 1, 5, -1823, 819, 91, 0),
(93225, 1, 6, -1748, 806, 91, 0),
(93225, 1, 7, -1010, 875, 91, 0),
(93225, 1, 8, -950, 882, 91, 0),
(93225, 1, 9, -931, 888, 91, 0),
(93225, 1, 10, -840, 919, 91, 0),
(93225, 1, 11, -756, 955, 91, 0),
(93225, 1, 12, -727, 1083, 91, 0),
(93225, 1, 13, -712, 1155, 91, 0),
(93225, 1, 14, -1064, 2916, 91, 0),
(93225, 1, 15, -1067, 2927, 91, 0),
(93225, 1, 16, -1372, 2940, 91, 0),
(93225, 1, 17, -1614, 2884, 91, 0),
(93225, 1, 18, -2258, 2678, 91, 0),
(93225, 1, 19, -2279, 2669, 91, 0),
(93225, 1, 20, -2454, 2522, 91, 0),
(93225, 1, 21, -3103, 1308, 91, 0),
(94872, 0, 0, -1928, 1257, 92, 0),
(94873, 0, 0, -2306, 2633, 60, 0),
(96222, 0, 0, -1904, 2282, 60, 0),
(96222, 1, 0, -1130, 2896, 196, 0);

-- 95196: speaking with Sully behind the graveyard gives the credit while the quest is in the log and not yet complete
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=260271;
DELETE FROM `smart_scripts` WHERE `entryorguid`=260271 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,
    `action_type`,`action_param1`,`target_type`,`comment`) VALUES
(260271,0,0,0,64,0,100,0,0,33,260146,7,'Sully McCleary - gossip hello - Watch Yer Back 95196 credit Speak with Sully (INFERRED)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=260271 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,260271,0,0,47,0,95196,8,0,0,0,0,'','Sully McCleary: Watch Yer Back 95196 credit only while the quest is incomplete');
