-- Ward Restocking 92519 (Arathi Highlands, Horde): no map marks at all (Discord 12-16, barselon). The quest came from EG Link
-- (2026_11_22_80) with no quest_poi rows. The case of Packaged Tonics (278462) is looted from the Packaged Tonics object 667686,
-- spawned once in Jorell's lab at Go'shek Farm (920001133, -1554.5 -3033.2); the objective gets an area on the Arathi map
-- (UiMap 1417) around it, 40 yards a side, and the turn-in gets a point on Doctor Gregory Victor (12920) in Hammerfall,
-- as 2026_12_10_53 does for turn-ins. INFERRED shapes: no live quest_poi for this quest. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID`=92519;
DELETE FROM `quest_poi_points` WHERE `QuestID`=92519;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(92519,0,0,0,464921,278462,0,1417,0,2,0,0,0,0,0,0),
(92519,0,1,-1,0,0,0,1417,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(92519,0,0,-1574,-3053,14,0),
(92519,0,1,-1534,-3053,14,0),
(92519,0,2,-1534,-3013,14,0),
(92519,0,3,-1574,-3013,14,0),
(92519,1,0,-1019,-3509,63,0);
