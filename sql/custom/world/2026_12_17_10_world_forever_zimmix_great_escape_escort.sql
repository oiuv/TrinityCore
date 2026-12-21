-- WoW Forever: Zimmix's Great Escape (97331, Stranglethorn Vale) could not be finished: the quest is an escort (complete by
-- event, no counted objective) and Zimmix Sputterspark 268992 had no script, so taking it did nothing. Live players finish it
-- just south of the Ruins of Zul'Kunda (four completions at -11650..-11656, 478..522) and hand it in to Wharfmaster Lozgil.
-- Now taking the quest starts Zimmix walking from his spot at Zul'Kunda south past the Bloodscalp camps to that spot; reaching
-- it completes the quest for the escorting player (and group members nearby), as Jom-jom's Escape 94556 does. He despawns
-- 10 s later and comes back on his normal respawn. If he dies on the way the quest fails (escort rule of the core).
-- INFERRED: the route between start and end (live gives only the end), no talk lines (none recorded live), and no troll
-- ambush (the Bloodscalps on the way attack anyway). Path heights from the nearest spawns; the server paths between nodes.
-- Where players finished the quest: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf objectives (completed).
-- Ids: path 481980010. Safe to run again.

DELETE FROM `waypoint_path` WHERE `PathId`=481980010;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(481980010,0,0,NULL,'Zimmix Sputterspark, Zimmix''s Great Escape 97331 escort out of Zul''Kunda (route INFERRED, end = live completions)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=481980010;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980010,1,-11706.0,690.0,50.0,NULL,0),
(481980010,2,-11698.0,640.0,49.6,NULL,0),
(481980010,3,-11690.0,590.0,50.3,NULL,0),
(481980010,4,-11672.0,550.0,49.0,NULL,0),
(481980010,5,-11658.0,525.0,45.6,NULL,0),
(481980010,6,-11653.5,508.0,44.0,NULL,0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=268992 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(268992,0,0,0,19,0,100,0,97331,0,0,0,0,53,0,481980010,0,97331,10000,0,7,0,0,0,0,0,0,0,'Zimmix Sputterspark - On quest 97331 accepted - Start the escort out of Zul''Kunda (Zimmix''s Great Escape)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=268992 AND `ScriptName`='';
