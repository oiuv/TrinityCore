-- Data Hoarders 95041 (Dun Morogh): the map highlighted the wrong spots for the Gnomeregan Archival Data cards (Discord 12-17,
-- Mansen). Its two objective areas (a thin sliver and an odd five-sided patch) came from an old dev database, not from live,
-- and left out much of the snowdrift field. The cards come from Snowdrift 629596; its 17 spawns are live (sniffed). The
-- objective now gets one area on the Dun Morogh map (UiMap 1426) round all 17 snowdrifts, 15 yards out (map about 24-28,
-- 36-45). The turn-in mark (Idx1 0, Jemma Quikswitch in Ironforge) stays. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID`=95041 AND `Idx1` IN (1,2);
DELETE FROM `quest_poi_points` WHERE `QuestID`=95041 AND `Idx1` IN (1,2);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(95041,0,1,0,9400279,267413,0,1426,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(95041,1,0,-5340,604,391,0),
(95041,1,1,-5330,512,391,0),
(95041,1,2,-5298,436,391,0),
(95041,1,3,-5072,422,391,0),
(95041,1,4,-5047,486,391,0),
(95041,1,5,-5170,589,391,0);
