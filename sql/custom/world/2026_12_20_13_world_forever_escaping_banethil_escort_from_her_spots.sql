-- WoW Forever: Escaping Ban'ethil (99053) r2. The first escort (2026_12_20_11) started on the den floor, but Sentinel Lynessa
-- Duskblossom does not stand there any more: 2026_11_16_71 (a player's fix, taken on purpose) gives her a pool of three spots,
-- one in the entrance tunnel and two just outside. From those spots she headed for the den floor through the rock, lost the
-- player and the quest failed after 15 s (dev test 12-20).
-- Now each of her three spawns has its own short route from where it stands, out past the entrance to the clearing north-east
-- of it (the end of 2026_12_20_11, near Questie's Forever completion mark), so the escort always walks outward. A creature's own
-- (guid) script replaces its entry script, so each guid script also carries her three fight rows. The entry's escort rows go.
-- INFERRED as before: route nodes (Gnarlpine spawn spots by the entrance and known ground outside; the server paths between
-- them) and lifting her immunity to NPCs while escorted. The quest flag and log line of 2026_12_20_11 stay.
-- Ids: paths 481980030-481980032 (481980030 replaced). Safe to run again.

DELETE FROM `smart_scripts` WHERE `entryorguid`=275744 AND `source_type`=0 AND `id` IN (10,11,12);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-27574400,-27574401,-27574402) AND `source_type`=0;
DELETE FROM `waypoint_path` WHERE `PathId` BETWEEN 481980030 AND 481980032;
DELETE FROM `waypoint_path_node` WHERE `PathId` BETWEEN 481980030 AND 481980032;

-- Spawn 27574402 at 9870.5, 1557.7 (the entrance tunnel, the spot a player picked).
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(481980030,0,0,NULL,'Sentinel Lynessa Duskblossom spawn 27574402, Escaping Ban''ethil 99053 escort out of Ban''ethil (route INFERRED)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980030,1,9880.6,1547.8,1328.7,NULL,0),
(481980030,2,9901.1,1537.7,1324.9,NULL,0),
(481980030,3,9926.0,1535.2,1318.3,NULL,0),
(481980030,4,9984.9,1585.9,1321.2,NULL,0),
(481980030,5,10008.8,1620.07,1326.42,NULL,0),
(481980030,6,10047.6,1636.69,1324.98,NULL,0),
(481980030,7,10063.7,1642.1,1324.52,NULL,0);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-27574402,0,0,0,9,0,100,0,5,30,2500,5900,0,11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 6660 (as her entry script)'),
(-27574402,0,1,0,0,0,100,0,4100,9300,10200,17900,0,11,11976,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 11976 (as her entry script)'),
(-27574402,0,2,0,2,0,100,1,0,30,0,0,0,11,746,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 746 once below 30% HP (as her entry script)'),
(-27574402,0,10,11,19,0,100,0,99053,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - On quest 99053 accepted - No quest-giver flag while escorting'),
(-27574402,0,11,12,61,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - No longer immune to NPCs (the Gnarlpine can fight her)'),
(-27574402,0,12,0,61,0,100,0,0,0,0,0,0,53,0,481980030,0,99053,10000,0,7,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - Start the escort out of Ban''ethil (Escaping Ban''ethil)');

-- Spawn 27574401 at 9988.4, 1584.4 (outside the entrance).
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(481980031,0,0,NULL,'Sentinel Lynessa Duskblossom spawn 27574401, Escaping Ban''ethil 99053 escort out of Ban''ethil (route INFERRED)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980031,1,10008.8,1620.07,1326.42,NULL,0),
(481980031,2,10047.6,1636.69,1324.98,NULL,0),
(481980031,3,10063.7,1642.1,1324.52,NULL,0);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-27574401,0,0,0,9,0,100,0,5,30,2500,5900,0,11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 6660 (as her entry script)'),
(-27574401,0,1,0,0,0,100,0,4100,9300,10200,17900,0,11,11976,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 11976 (as her entry script)'),
(-27574401,0,2,0,2,0,100,1,0,30,0,0,0,11,746,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 746 once below 30% HP (as her entry script)'),
(-27574401,0,10,11,19,0,100,0,99053,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - On quest 99053 accepted - No quest-giver flag while escorting'),
(-27574401,0,11,12,61,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - No longer immune to NPCs (the Gnarlpine can fight her)'),
(-27574401,0,12,0,61,0,100,0,0,0,0,0,0,53,0,481980031,0,99053,10000,0,7,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - Start the escort out of Ban''ethil (Escaping Ban''ethil)');

-- Spawn 27574400 at 10008.8, 1620.1 (outside the entrance).
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(481980032,0,0,NULL,'Sentinel Lynessa Duskblossom spawn 27574400, Escaping Ban''ethil 99053 escort out of Ban''ethil (route INFERRED)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980032,1,10047.6,1636.69,1324.98,NULL,0),
(481980032,2,10063.7,1642.1,1324.52,NULL,0);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-27574400,0,0,0,9,0,100,0,5,30,2500,5900,0,11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 6660 (as her entry script)'),
(-27574400,0,1,0,0,0,100,0,4100,9300,10200,17900,0,11,11976,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 11976 (as her entry script)'),
(-27574400,0,2,0,2,0,100,1,0,30,0,0,0,11,746,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - cast 746 once below 30% HP (as her entry script)'),
(-27574400,0,10,11,19,0,100,0,99053,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - On quest 99053 accepted - No quest-giver flag while escorting'),
(-27574400,0,11,12,61,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - No longer immune to NPCs (the Gnarlpine can fight her)'),
(-27574400,0,12,0,61,0,100,0,0,0,0,0,0,53,0,481980032,0,99053,10000,0,7,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - Start the escort out of Ban''ethil (Escaping Ban''ethil)');
