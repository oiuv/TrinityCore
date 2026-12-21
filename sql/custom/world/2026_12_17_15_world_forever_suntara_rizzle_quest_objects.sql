-- Two vanilla quests handed in at an object that only a script brings out. The VMaNGOS scripts were ported to SmartAI without
-- their "respawn gameobject" steps (command 9) and without "start another creature's waypoints" (command 60), so the object never
-- appeared and the quest could not be handed in. Found by a sweep of despawned-by-default quest objects (18 Dec); the others of
-- that sweep are fine (Spectral Lockbox, Thunder Ale Barrel, Termite Barrel by SmartAI; Belnistrasz's Brazier, Spectral Chalice,
-- Idol of Hakkar by their instance scripts).

-- Suntara Stones 3367 (Searing Gorge): at the end of the escort (waypoint 74 script 828474) Dorius Stonetender dies and the
-- Singed Letter 175704 (guid 30010106, ends 3367, starts 3368) appears for 300 s (VMaNGOS migration 20211217113644).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 950001100 AND `source_type` = 9 AND `id` = 9;
INSERT INTO `smart_scripts` (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags, event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string, action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string, target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment) VALUES
(950001100, 9, 9, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 70, 300, 0, 0, 0, 0, 0, 0, '', 14, 30010106, 175704, 0, 0, '', 0, 0, 0, 0, 'Dorius Stonetender - escort end - Singed Letter for 300 s');

-- Keeping Pace 1190 (Shimmering Flats): after Zamek's Distraction 1191, Zamek 4709 walks to Rizzle's camp and Rizzle
-- Brassbolts 4720 runs off on his own path; at its first point Rizzle's Unguarded Plans 20805 (guid 30013621, ends 1190, starts
-- 1194) show for 42 s and the Guarded Plans 179888 (guid 30017087) go for 41 s (VMaNGOS migration 20210129141529, scripts
-- 470901 and 472001). Ours made Rizzle run and talk but never started his path, and never swapped the plans.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 950001084 AND `source_type` = 9 AND `id` = 3;
INSERT INTO `smart_scripts` (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags, event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string, action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string, target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment) VALUES
(950001084, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 45, 1, 1, 0, 0, 0, 0, 0, '', 10, 20021577, 4720, 0, 0, '', 0, 0, 0, 0, 'Zamek - waypoint 4 - Rizzle Brassbolts starts his path');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 4720 AND `source_type` = 0 AND `id` IN (2, 3, 4);
INSERT INTO `smart_scripts` (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags, event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string, action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string, target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment) VALUES
(4720, 0, 2, 0, '', 38, 0, 100, 0, 1, 1, 0, 0, 0, '', 53, 1, 810047200, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Rizzle Brassbolts - Data 1 1 (from Zamek) - Start path 810047200'),
(4720, 0, 3, 4, '', 40, 0, 100, 0, 1, 810047200, 0, 0, 0, '', 70, 42, 0, 0, 0, 0, 0, 0, '', 14, 30013621, 20805, 0, 0, '', 0, 0, 0, 0, 'Rizzle Brassbolts - waypoint 1 - Rizzle''s Unguarded Plans for 42 s'),
(4720, 0, 4, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 41, 0, 41, 0, 0, 0, 0, 0, '', 14, 30017087, 179888, 0, 0, '', 0, 0, 0, 0, 'Rizzle Brassbolts - waypoint 1 - Rizzle''s Guarded Plans gone for 41 s');
