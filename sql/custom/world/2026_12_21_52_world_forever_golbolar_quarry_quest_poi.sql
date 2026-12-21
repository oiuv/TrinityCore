-- Gol'Bolar Quarry quests had no map marks (Discord 12-21, lostintherealm): Never Saddle on Quality 95212 (Elder Snow Leopards
-- south of the quarry, ends at Veron Amberstill), Stolen Blasting Powder 95213 (starts from the dropped powder, ends at
-- Quarrymaster Thesten) and Stolen Blasting Powder 95214 (Rockjaw Ambushers and Backbreakers in the quarry, ends at Thesten).
-- Same layout as live quest blobs (ender -1 / objective area Flags 2 / turn-in 32). Each area is the hull of the dropping
-- creatures' spawns; it covers every spot where live players got credit (EG Link objectives, build 71139).
DELETE FROM `quest_poi` WHERE `QuestID` IN (95212,95213,95214);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (95212,95213,95214);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(95212,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(95212,0,1,0,470156,267414,0,1426,0,2,0,0,0,0,0,0),
(95212,0,2,32,0,0,0,1426,0,0,0,0,0,0,0,0),
(95213,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(95213,0,1,32,0,0,0,1426,0,0,0,0,0,0,0,0),
(95214,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(95214,0,1,0,470162,267415,0,1426,0,2,0,0,0,0,0,0),
(95214,0,2,32,0,0,0,1426,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(95212,0,0,-5537,-1324,399,0),
(95212,1,0,-5922,-1702,405,0),
(95212,1,1,-5920,-1896,405,0),
(95212,1,2,-5915,-2034,405,0),
(95212,1,3,-5765,-2192,405,0),
(95212,1,4,-5702,-2232,405,0),
(95212,1,5,-5681,-2242,405,0),
(95212,1,6,-5653,-2241,405,0),
(95212,1,7,-5520,-1833,405,0),
(95212,1,8,-5521,-1803,405,0),
(95212,1,9,-5633,-1681,405,0),
(95212,2,0,-5537,-1324,399,0),
(95213,0,0,-5676,-1604,383,0),
(95213,1,0,-5676,-1604,383,0),
(95214,0,0,-5676,-1604,383,0),
(95214,1,0,-5853,-2010,401,0),
(95214,1,1,-5756,-2177,401,0),
(95214,1,2,-5662,-2135,401,0),
(95214,1,3,-5652,-2122,401,0),
(95214,1,4,-5556,-1831,401,0),
(95214,1,5,-5550,-1803,401,0),
(95214,1,6,-5590,-1649,401,0),
(95214,1,7,-5658,-1696,401,0),
(95214,1,8,-5714,-1759,401,0),
(95214,1,9,-5821,-1931,401,0),
(95214,2,0,-5676,-1604,383,0);
