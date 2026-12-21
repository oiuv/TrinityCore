-- Three player reports of quests that could not be finished (18 Dec).

-- GitHub #63, Crown of the Earth (Teldrassil): Corithras Moonrage 3515 offered quest 934 as well as 7383. 934 is the old
-- version of the Oracle Glade step (no objective, no phial, no prerequisite), so it completed the moment it was taken, from
-- level 1 on. Live (EG Link, every 1.60 build) has Corithras offer and take only 929, 933, 7383 and 935. 934 stays in the
-- data (same exclusive group as 7383, so a player who already did it still goes on to 935).
DELETE FROM `creature_queststarter` WHERE `id` = 3515 AND `quest` = 934;
DELETE FROM `creature_questender` WHERE `id` = 3515 AND `quest` = 934;

-- The Torch of Retribution 3453/3454 (Searing Gorge, Velarok Windblade 8479): 3454 is handed in at the Torch of Retribution
-- (GO 149047, guid 30016762), which is spawned only for a short time by the 3453 start script. Our copy of the VMaNGOS script
-- lost its two "respawn gameobject" steps (the converter had no SmartAI action for them), so the torch never appeared and 3454
-- could not be handed in. Back as in VMaNGOS (migration 20211203033829): at 19 s the torch for 21 s, at 21 s the Light of
-- Retribution (149410, guid 30024166) for 19 s; the later steps keep their times (22 s kneel and text, 27 s flags, text,
-- complete).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 950000201 AND `source_type` = 9 AND `id` BETWEEN 5 AND 11;
INSERT INTO `smart_scripts` (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags, event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string, action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string, target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment) VALUES
(950000201, 9, 5, 0, '', 0, 0, 100, 0, 3000, 3000, 0, 0, 0, '', 70, 21, 0, 0, 0, 0, 0, 0, '', 14, 30016762, 149047, 0, 0, '', 0, 0, 0, 0, 'Velarok Windblade - quest 3453 start - Torch of Retribution for 21 s'),
(950000201, 9, 6, 0, '', 0, 0, 100, 0, 2000, 2000, 0, 0, 0, '', 70, 19, 0, 0, 0, 0, 0, 0, '', 14, 30024166, 149410, 0, 0, '', 0, 0, 0, 0, 'Velarok Windblade - quest 3453 start - Light of Retribution for 19 s'),
(950000201, 9, 7, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 5, 16, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'VMaNGOS quest_start_scripts 3453'),
(950000201, 9, 8, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 3, 0, 1, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'VMaNGOS quest_start_scripts 3453'),
(950000201, 9, 9, 0, '', 0, 0, 100, 0, 5000, 5000, 0, 0, 0, '', 82, 2, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'VMaNGOS quest_start_scripts 3453'),
(950000201, 9, 10, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 4, 0, 1, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'VMaNGOS quest_start_scripts 3453'),
(950000201, 9, 11, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 152, 3453, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'VMaNGOS quest_start_scripts 3453');
-- The torch is gone 13 s after 3453 completes; a player who takes 3454 later had no torch left and no way to get one. Taking
-- 3454 now brings the torch back for 60 s (INFERRED: not in VMaNGOS, no live data on how live handles a late player).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 8479 AND `source_type` = 0 AND `id` = 6;
INSERT INTO `smart_scripts` (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags, event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string, action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string, target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment) VALUES
(8479, 0, 6, 0, '', 19, 0, 100, 0, 3454, 0, 0, 0, 0, '', 70, 60, 0, 0, 0, 0, 0, 0, '', 14, 30016762, 149047, 0, 0, '', 0, 0, 0, 0, 'Velarok Windblade - quest 3454 taken - Torch of Retribution for 60 s');

-- More Valuable Than Gold 96337 (Moonbrook, Westfall): it is handed in at Connery's Trunk 611086, which the Everlake import put
-- at z 61.71, 11 yd above the Loose Floorboard (653847, z 50.36, the upper floor of the house), so players found no box. Live
-- players stand at the floorboard and the trunk at the same spot (EG Link positions -10982..-10985, 1497). Now on the upper
-- floor by the floorboard (z INFERRED = the floorboard's).
UPDATE `gameobject` SET `position_z` = 50.36 WHERE `guid` = 920013007 AND `id` = 611086;
