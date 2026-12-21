-- Cult of the Damned 96897 / Remnants of War 96898 (Tirisfal Glades, Hadric Harlson 267009; Discord barselon 12-19).
-- 1) Neither quest had any map marks. Each gets the turn-in mark at Hadric and one area per objective, drawn round the spots
--    where live players got their kills and their Remnants of War 275851 (EG Link objective positions, builds 70425-71427).
-- 2) The 2026_11_02_29 AnoCore restore put a Dark Neophyte 267006 and a Dark Enforcer 275437 on exactly the same spot seven
--    times (e.g. 1825.15, -21.342), so two cultists stood inside each other. Each of those spots is now a pool of the two that
--    spawns one of them at a time (as a spot that can be either cultist). The other AnoCore and sniff spawns are left as they are.
-- Safe to run again.

DELETE FROM `quest_poi` WHERE `QuestID` IN (96897, 96898);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (96897, 96898);
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`,
    `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(96897,0,0,-1,0,0,0,1420,0,0,0,0,0,0,0,0),
(96897,0,1,0,474506,267006,0,1420,0,0,0,0,0,0,0,0),
(96897,0,2,1,474507,275437,0,1420,0,0,0,0,0,0,0,0),
(96898,0,0,-1,0,0,0,1420,0,0,0,0,0,0,0,0),
(96898,0,1,0,474508,275851,0,1420,0,0,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(96897,0,0,1996,54,35,0),
(96897,1,0,1843,-34,35,0),
(96897,1,1,1860,-177,35,0),
(96897,1,2,1932,-91,35,0),
(96897,1,3,1953,-65,35,0),
(96897,1,4,1943,7,35,0),
(96897,1,5,1930,37,35,0),
(96897,1,6,1866,24,35,0),
(96897,2,0,1824,-33,35,0),
(96897,2,1,1845,-115,35,0),
(96897,2,2,1969,-99,35,0),
(96897,2,3,1997,-73,35,0),
(96897,2,4,2026,30,35,0),
(96897,2,5,1971,38,35,0),
(96897,2,6,1919,35,35,0),
(96897,2,7,1902,27,35,0),
(96898,0,0,1996,54,35,0),
(96898,1,0,1824,-33,35,0),
(96898,1,1,1854,-152,35,0),
(96898,1,2,1995,-77,35,0),
(96898,1,3,1977,34,35,0),
(96898,1,4,1937,32,35,0),
(96898,1,5,1920,26,35,0),
(96898,1,6,1897,13,35,0);

DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` IN (9200929, 9200930, 9200931, 9200932, 9200933, 9200934, 9200938,
    9201320, 9201321, 9201322, 9201323, 9201325, 9201326, 9201331);
DELETE FROM `pool_template` WHERE `entry` BETWEEN 48198000 AND 48198006;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(48198000, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1927.57 41.92'),
(48198001, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1867.32 23.85'),
(48198002, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1927.57 5.77'),
(48198003, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1897.45 -3.27'),
(48198004, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1825.15 -21.34'),
(48198005, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1843.22 -30.38'),
(48198006, 1, 'Tirisfal Glades - Dark Neophyte or Dark Enforcer, 1861.30 -84.60');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`) VALUES
(0, 9200929, 48198000, 0, 'Dark Neophyte'), (0, 9201320, 48198000, 0, 'Dark Enforcer'),
(0, 9200930, 48198001, 0, 'Dark Neophyte'), (0, 9201321, 48198001, 0, 'Dark Enforcer'),
(0, 9200931, 48198002, 0, 'Dark Neophyte'), (0, 9201322, 48198002, 0, 'Dark Enforcer'),
(0, 9200932, 48198003, 0, 'Dark Neophyte'), (0, 9201323, 48198003, 0, 'Dark Enforcer'),
(0, 9200933, 48198004, 0, 'Dark Neophyte'), (0, 9201325, 48198004, 0, 'Dark Enforcer'),
(0, 9200934, 48198005, 0, 'Dark Neophyte'), (0, 9201326, 48198005, 0, 'Dark Enforcer'),
(0, 9200938, 48198006, 0, 'Dark Neophyte'), (0, 9201331, 48198006, 0, 'Dark Enforcer');
