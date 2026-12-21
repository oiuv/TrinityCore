-- WoW Forever: Escaping Ban'ethil (99053, Teldrassil, public issue #64) completed the moment it was taken. Live the quest is
-- "complete by event" (quest flag 0x2, live flags 36700162; ours 36700160) with the log line "Escort Lynessa Duskblossom out
-- of Ban'ethil", and it has no counted objective. Without the flag a quest with no objective is complete at once, and Sentinel
-- Lynessa Duskblossom 275744 had no escort script, so nothing would have completed it anyway.
-- Now taking the quest starts Lynessa walking from her spot on the den floor (2026_11_12_25) up the barrow's ramps and out of
-- the entrance to the clearing north-east of it. Reaching the end completes the quest for the escorting player (and group
-- members nearby); she despawns 10 s later and comes back on her normal respawn. If she dies, or the player falls more than
-- 60 yd behind, the quest fails (escort rules of the core) and can be taken again from her.
-- She stays out of fights while held prisoner (immune to NPCs, 2026_11_12_25); once the escort starts that is lifted so the
-- Gnarlpine on the way can attack her and she fights back. INFERRED: lifting it (no live record), the route through the den
-- (nodes are Gnarlpine spawn spots along the ramps from the floor at 1257 up to the entrance at 1329; the server paths
-- between nodes), and the end spot: Questie's Forever data marks the completion at Teldrassil 43.08, 51.65 (10078, 1621);
-- the last node is the nearest known ground there (Webwood spawn 20047481, 25 yd away). No talk lines (none recorded live).
-- Ids: path 481980030. Safe to run again.

UPDATE `quest_template` SET `Flags` = `Flags` | 2, `AreaDescription` = 'Escort Lynessa Duskblossom out of Ban''ethil' WHERE `ID` = 99053;

DELETE FROM `waypoint_path` WHERE `PathId`=481980030;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(481980030,0,0,NULL,'Sentinel Lynessa Duskblossom, Escaping Ban''ethil 99053 escort out of Ban''ethil Barrow Den (route INFERRED)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=481980030;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980030,1,9836.1,1507.6,1263.0,NULL,0),
(481980030,2,9839.9,1511.8,1264.6,NULL,0),
(481980030,3,9860.8,1504.8,1270.5,NULL,0),
(481980030,4,9870.0,1511.6,1272.8,NULL,0),
(481980030,5,9885.6,1529.5,1275.6,NULL,0),
(481980030,6,9892.8,1551.3,1278.8,NULL,0),
(481980030,7,9894.9,1570.2,1283.5,NULL,0),
(481980030,8,9884.3,1580.4,1285.3,NULL,0),
(481980030,9,9873.6,1580.8,1285.5,NULL,0),
(481980030,10,9863.1,1580.7,1287.5,NULL,0),
(481980030,11,9844.4,1555.7,1291.0,NULL,0),
(481980030,12,9815.9,1565.2,1295.0,NULL,0),
(481980030,13,9785.4,1564.3,1299.8,NULL,0),
(481980030,14,9795.6,1594.4,1300.4,NULL,0),
(481980030,15,9807.7,1619.0,1301.8,NULL,0),
(481980030,16,9826.5,1625.2,1304.2,NULL,0),
(481980030,17,9836.7,1608.2,1306.4,NULL,0),
(481980030,18,9844.9,1590.0,1310.9,NULL,0),
(481980030,19,9846.5,1560.5,1319.2,NULL,0),
(481980030,20,9854.8,1563.6,1329.7,NULL,0),
(481980030,21,9870.52,1557.7,1329.29,NULL,0),
(481980030,22,9880.6,1547.8,1328.7,NULL,0),
(481980030,23,9901.1,1537.7,1324.9,NULL,0),
(481980030,24,9926.0,1535.2,1318.3,NULL,0),
(481980030,25,9984.9,1585.9,1321.2,NULL,0),
(481980030,26,10008.8,1620.07,1326.42,NULL,0),
(481980030,27,10047.6,1636.69,1324.98,NULL,0),
(481980030,28,10063.7,1642.1,1324.52,NULL,0);

DELETE FROM `smart_scripts` WHERE `entryorguid`=275744 AND `source_type`=0 AND `id` IN (10,11,12);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(275744,0,10,11,19,0,100,0,99053,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - On quest 99053 accepted - No quest-giver flag while escorting'),
(275744,0,11,12,61,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - No longer immune to NPCs (the Gnarlpine can fight her)'),
(275744,0,12,0,61,0,100,0,0,0,0,0,0,53,0,481980030,0,99053,10000,0,7,0,0,0,0,0,0,0,'Sentinel Lynessa Duskblossom - Linked - Start the escort out of Ban''ethil Barrow Den (Escaping Ban''ethil)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=275744 AND `ScriptName`='';
