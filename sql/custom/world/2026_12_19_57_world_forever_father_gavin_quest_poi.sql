-- Father Gavin (1253, Dun Morogh) quests had no map marks at all (Discord 12-20): Finding Warmth 99159, Rime's Wrath 99160 and
-- 99161, Treacherous Cold 99162 had no quest_poi row, so the quest log and the map showed nothing, not even the turn-in.
-- Each quest now gets what live's Forever quests carry (sniffed rows such as 95314/96435): a turn-in point on the ender
-- (ObjectiveIndex -1), one area per objective (Flags 2) and the closing point (ObjectiveIndex 32), all on the Dun Morogh map
-- (UiMap 1426). The areas are drawn around where the objective really is in our world:
--   99159 firewood 286339  : the 38 Fallen Log 694934 spawns, two groups, so two areas (BlobIndex 0 and 1)
--   99160 10x Minor Ice Elemental 276003 : its 42 spawns
--   99161 Avala's core 286325 : Avala 276009's spawn
--   99162 the three rifles 286360/286359/286358 : Stoneanvil's 695277, Sunhammer's 695223 and Coalbeard's 695222 Rifle
-- Areas are the convex hull of the spawns, 15 yards wider; single spawns get a 40-yard square.
-- INFERRED: live's points for these quests are not sniffed and not in the EG Link data; ours follow live's layout.
-- Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` IN (99159,99160,99161,99162);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (99159,99160,99161,99162);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(99159,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(99159,0,1,0,479520,286339,0,1426,0,2,0,0,0,0,0,0),
(99159,1,2,0,479520,286339,0,1426,0,2,0,0,0,0,0,0),
(99159,0,3,32,0,0,0,1426,0,0,0,0,0,0,0,0),
(99160,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(99160,0,1,0,479482,276003,0,1426,0,2,0,0,0,0,0,0),
(99160,0,2,32,0,0,0,1426,0,0,0,0,0,0,0,0),
(99161,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(99161,0,1,0,479481,286325,0,1426,0,2,0,0,0,0,0,0),
(99161,0,2,32,0,0,0,1426,0,0,0,0,0,0,0,0),
(99162,0,0,-1,0,0,0,1426,0,0,0,0,0,0,0,0),
(99162,0,1,0,479527,286360,0,1426,0,2,0,0,0,0,0,0),
(99162,0,2,1,479528,286359,0,1426,0,2,0,0,0,0,0,0),
(99162,0,3,2,479529,286358,0,1426,0,2,0,0,0,0,0,0),
(99162,0,4,32,0,0,0,1426,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(99159,0,0,-5351,-1041,395,0),
(99159,1,0,-5814,-1151,394,0),
(99159,1,1,-5620,-1173,394,0),
(99159,1,2,-5385,-1031,394,0),
(99159,1,3,-5352,-859,394,0),
(99159,1,4,-5403,-847,394,0),
(99159,1,5,-5713,-971,394,0),
(99159,1,6,-5815,-1078,394,0),
(99159,2,0,-5602,-731,409,0),
(99159,2,1,-5529,-799,409,0),
(99159,2,2,-5502,-695,409,0),
(99159,2,3,-5503,-689,409,0),
(99159,2,4,-5580,-634,409,0),
(99159,3,0,-5351,-1041,395,0),
(99160,0,0,-5351,-1041,395,0),
(99160,1,0,-5550,-1045,393,0),
(99160,1,1,-5356,-1099,393,0),
(99160,1,2,-5257,-1059,393,0),
(99160,1,3,-5255,-726,393,0),
(99160,1,4,-5270,-696,393,0),
(99160,1,5,-5356,-616,393,0),
(99160,2,0,-5351,-1041,395,0),
(99161,0,0,-5351,-1041,395,0),
(99161,1,0,-5329,-1035,388,0),
(99161,1,1,-5289,-1035,388,0),
(99161,1,2,-5289,-995,388,0),
(99161,1,3,-5329,-995,388,0),
(99161,2,0,-5351,-1041,395,0),
(99162,0,0,-5351,-1041,395,0),
(99162,1,0,-5824,-838,398,0),
(99162,1,1,-5784,-838,398,0),
(99162,1,2,-5784,-798,398,0),
(99162,1,3,-5824,-798,398,0),
(99162,2,0,-5542,-1168,398,0),
(99162,2,1,-5502,-1168,398,0),
(99162,2,2,-5502,-1128,398,0),
(99162,2,3,-5542,-1128,398,0),
(99162,3,0,-5342,-784,388,0),
(99162,3,1,-5302,-784,388,0),
(99162,3,2,-5302,-744,388,0),
(99162,3,3,-5342,-744,388,0),
(99162,4,0,-5351,-1041,395,0);
