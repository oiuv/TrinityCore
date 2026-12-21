-- Quest turn-in markers (the map/minimap marker for "turn in here") pointed at the wrong place for 19 classic quests.
-- 2026_10_09_01_world_classic_quest_poi_wotlk.sql brought in the Wrath-era quest POIs; these enders moved after Classic
-- (e.g. Illiyana and Sentinel Melyria at the Shrine of Aessina were moved to east Ashenvale in TBC), or the Wrath data had
-- the two faction copies swapped (Membership Card Renewal 3645/3647). Each quest's single ender stands where QuestieDB
-- Forever (GPL-3) puts it on live, so the turn-in marker now points at that NPC's spawn.
-- Discord (RU, nimlos): Satyr Slaying! 1032 marker pointed to Doran Dreambough instead of Illiyana at the Shrine.
-- Only the completion marker (ObjectiveIndex -1) is changed. Safe to run twice.
-- 28 Trial of the Lake: ender 11799 Tajarri (was 3 point(s) at 7719,-2642)
-- 1022 The Howling Vale: ender 3880 Sentinel Melyria Frostshadow (was 1 point(s) at 2977,-3261)
-- 1031 The Branch of Cenarius: ender 3901 Illiyana (was 1 point(s) at 3001,-3323)
-- 1032 Satyr Slaying!: ender 3901 Illiyana (was 1 point(s) at 3001,-3323)
-- 1132 Fiora Longears: ender 4456 Fiora Longears (was 1 point(s) at 6483,730)
-- 1135 Highperch Venom: ender 4456 Fiora Longears (was 1 point(s) at 6483,730)
-- 3121 A Strange Request: ender 3216 Neeru Fireblade (was 1 point(s) at -4096,89)
-- 3645 Membership Card Renewal: ender 7944 Tinkmaster Overspark (was 1 point(s) at -14417,411)
-- 3647 Membership Card Renewal: ender 7406 Oglethorpe Obnoticus (was 1 point(s) at -4835,-1263)
-- 5805 Welcome!: ender 11940 Merissa Stilwell (was 1 point(s) at -9479,53)
-- 5841 Welcome!: ender 11941 Yori Crackhelm (was 1 point(s) at -5581,-541)
-- 5842 Welcome!: ender 11942 Orenthil Whisperwind (was 1 point(s) at 9840,946)
-- 5843 Welcome!: ender 11943 Magga (was 1 point(s) at 350,-4676)
-- 5844 Welcome!: ender 11944 Vorn Skyseer (was 1 point(s) at -2328,-382)
-- 5847 Welcome!: ender 11945 Claire Willower (was 1 point(s) at 2286,248)
-- 7321 Soothing Turtle Bisque: ender 2393 Christoph Jeffcoat (was 1 point(s) at -852,-594)
-- 8236 The Azure Key: ender 6768 Lord Jorach Ravenholdt (was 1 point(s) at -1459,-4671)
-- 8507 Field Duty: ender 15540 Windcaller Kaldon (was 1 point(s) at -7162,1380)
-- 8672 Stonespire the Elder: ender 15574 Elder Stonespire (was 1 point(s) at -9580,-2724)
DELETE FROM `quest_poi_points` WHERE (`QuestID`,`Idx1`) IN ((28,1),(1022,1),(1031,1),(1032,2),(1132,0),(1135,0),(3121,0),(3645,0),(3647,0),(5805,0),(5841,0),(5842,0),(5843,0),(5844,0),(5847,0),(7321,4),(8236,0),(8507,0),(8672,0));
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(28,1,0,7874,-2224,469,0),
(1022,1,0,2636,418,74,0),
(1031,1,0,2622,447,74,0),
(1032,2,0,2622,447,74,0),
(1132,0,0,-3613,-4464,14,0),
(1135,0,0,-3613,-4464,14,0),
(3121,0,0,1801,-4375,-17,0),
(3645,0,0,-4835,-1263,502,0),
(3647,0,0,-14417,411,23,0),
(5805,0,0,-8908,-109,82,0),
(5841,0,0,-6230,320,383,0),
(5842,0,0,10324,820,1327,0),
(5843,0,0,-638,-4238,38,0),
(5844,0,0,-2910,-232,54,0),
(5847,0,0,1834,1581,95,0),
(7321,4,0,-6,-927,57,0),
(8236,0,0,28,-1625,204,0),
(8507,0,0,-6803,796,51,0),
(8672,0,0,6746,-4679,726,0);
-- the marker is drawn on the zone map of the ender (UiMap ids from UiMapAssignment)
UPDATE `quest_poi` SET `UiMapID`=1445 WHERE `QuestID` IN (1132,1135) AND `Idx1`=0 AND `ObjectiveIndex`=-1; -- Dustwallow Marsh
UPDATE `quest_poi` SET `UiMapID`=1454 WHERE `QuestID`=3121 AND `Idx1`=0 AND `ObjectiveIndex`=-1; -- Orgrimmar
UPDATE `quest_poi` SET `UiMapID`=1426 WHERE `QuestID`=3645 AND `Idx1`=0 AND `ObjectiveIndex`=-1; -- Dun Morogh (Ironforge)
UPDATE `quest_poi` SET `UiMapID`=1434 WHERE `QuestID`=3647 AND `Idx1`=0 AND `ObjectiveIndex`=-1; -- Stranglethorn Vale (Booty Bay)
UPDATE `quest_poi` SET `UiMapID`=1416 WHERE `QuestID`=8236 AND `Idx1`=0 AND `ObjectiveIndex`=-1; -- Alterac Mountains (Ravenholdt)
UPDATE `quest_poi` SET `UiMapID`=1452 WHERE `QuestID`=8672 AND `Idx1`=0 AND `ObjectiveIndex`=-1; -- Winterspring (Everlook)
