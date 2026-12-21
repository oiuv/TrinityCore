-- Quest scripts that the vanilla SmartAI port (2026_09_28_15) wired to the wrong timed action list. Where a VMaNGOS quest script
-- did not come over, its quest's accept/reward row was given the list of a DIFFERENT quest, so the wrong script ran:
--   401 Wait for Sirra to Finish: accepting it made Sirra Von'Indi cast Ghoul Form and then Death Touch on herself (the Fields of
--       Grief 407 zealot script), so she died before the quest could be handed in. Its reward ran the 409 accept script.
--   670 Sunken Treasure: Shakes O'Breen walked off on the 689 route. 985/986/993/994/995 (Terenthis, Auberdine): the Forsaken
--       Diseases 1011, 1020, 1027 and 1033 scripts (Venom's Bane, Drink Disease Bottle on the player, Relara's lines).
--   1784/1787 The Tome of Divinity: Narm/Henze Faulk ran the 1921/1940 Create Mage's Robe scripts.
--   7784 The Lord of Blackrock (Horde): Saurfang said a Thrall line and never walked to the head, yelled or cast Rallying Cry
--       of the Dragonslayer; his two waypoint scripts were Grand Mason Marblesten's work emotes.
-- This ports the right VMaNGOS scripts (texts by their broadcast text ids) into new lists 481980100-481980110 and repoints the
-- rows. 401 has no reward script in VMaNGOS, so that row goes. The Alliance 7782 list gets back the respawn of the Severed Head
-- of Nefarian (VMaNGOS generic_scripts 7782 at 14 s, dropped by the port like other GO respawns). Saurfang's head likewise.
-- The Horde Rallying Cry Generator summons are left out, as for the Alliance list: the capitals world buff script spreads the
-- announcer's cast. Safe to run again.

DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` BETWEEN 481980100 AND 481980110;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(481980100,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980100,9,1,0,'',0,0,100,0,1000,0,0,0,0,'',1,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980100,9,2,0,'',0,0,100,0,0,0,0,0,0,'',17,69,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980100,9,3,0,'',0,0,100,0,7000,0,0,0,0,'',17,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980100,9,4,0,'',0,0,100,0,1000,0,0,0,0,'',1,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980100,9,5,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980100,9,6,0,'',0,0,100,0,1000,0,0,0,0,'',82,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sirra Von''Indi - Wait for Sirra to Finish 401 accept (VMaNGOS quest_start_scripts 401)'),
(481980101,9,0,0,'',0,0,100,0,1000,0,0,0,0,'',1,2,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Shakes O''Breen - Sunken Treasure 670 reward (VMaNGOS quest_end_scripts 670)'),
(481980102,9,0,0,'',0,0,100,0,0,0,0,0,0,'',12,3695,3,41000,0,0,0,0,'',8,0,0,0,0,'',6409.01,381.597,13.7997,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,1,0,'',0,0,100,0,1000,0,0,0,0,'',4,478,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,2,0,'',0,0,100,0,1000,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,8,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,4,0,'',0,0,100,0,8000,0,0,0,0,'',1,3,0,0,0,0,0,0,'',19,3695,60,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,5,0,'',0,0,100,0,2000,0,0,0,0,'',1,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,6,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,7,0,'',0,0,100,0,2000,0,0,0,0,'',1,4,0,0,0,0,0,0,'',19,3695,60,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,8,0,'',0,0,100,0,1000,0,0,0,0,'',5,34,0,0,0,0,0,0,'',19,3695,60,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,9,0,'',0,0,100,0,2000,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,10,0,'',0,0,100,0,0,0,0,0,0,'',1,6,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,11,0,'',0,0,100,0,3000,0,0,0,0,'',1,9,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,12,0,'',0,0,100,0,0,0,0,0,0,'',11,13236,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,13,0,'',0,0,100,0,3000,0,0,0,0,'',92,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,14,0,'',0,0,100,0,1000,0,0,0,0,'',1,5,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,15,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,16,0,'',0,0,100,0,3000,0,0,0,0,'',1,5,0,0,0,0,0,0,'',19,3695,60,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,17,0,'',0,0,100,0,3000,0,0,0,0,'',1,2,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,18,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,19,0,'',0,0,100,0,3000,0,0,0,0,'',1,6,0,0,0,0,0,0,'',19,3695,60,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,20,0,'',0,0,100,0,2000,0,0,0,0,'',1,10,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980102,9,21,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - How Big a Threat? 985 reward (VMaNGOS quest_end_scripts 985)'),
(481980103,9,0,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 986 reward (VMaNGOS quest_end_scripts 986)'),
(481980103,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,11,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 986 reward (VMaNGOS quest_end_scripts 986)'),
(481980103,9,2,0,'',0,0,100,0,3000,0,0,0,0,'',1,12,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 986 reward (VMaNGOS quest_end_scripts 986)'),
(481980103,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 986 reward (VMaNGOS quest_end_scripts 986)'),
(481980104,9,0,0,'',0,0,100,0,1000,0,0,0,0,'',1,13,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 993 accept (VMaNGOS quest_start_scripts 993)'),
(481980104,9,1,0,'',0,0,100,0,0,0,0,0,0,'',11,4093,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 993 accept (VMaNGOS quest_start_scripts 993)'),
(481980104,9,2,0,'',0,0,100,0,3000,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 993 accept (VMaNGOS quest_start_scripts 993)'),
(481980104,9,3,0,'',0,0,100,0,0,0,0,0,0,'',1,14,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - A Lost Master 993 accept (VMaNGOS quest_start_scripts 993)'),
(481980105,9,0,0,'',0,0,100,0,9000,0,0,0,0,'',1,0,0,0,0,0,0,0,'',19,3694,30,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,1,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',19,3694,30,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,2,0,'',0,0,100,0,5000,0,0,0,0,'',1,15,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,3,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,4,0,'',0,0,100,0,6000,0,0,0,0,'',1,1,0,0,0,0,0,0,'',19,3694,30,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,5,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',19,3694,30,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,6,0,'',0,0,100,0,5000,0,0,0,0,'',1,2,0,0,0,0,0,0,'',19,3694,30,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980105,9,7,0,'',0,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',19,3694,30,0,0,'',0,0,0,0,'Terenthis - Escape Through Force/Stealth 994/995 reward (VMaNGOS quest_end_scripts 994, talk only)'),
(481980106,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Narm Faulk - The Tome of Divinity 1784 accept (VMaNGOS quest_start_scripts 1784)'),
(481980107,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Henze Faulk - The Tome of Divinity 1787 accept (VMaNGOS quest_start_scripts 1787)'),
(481980108,9,0,0,'',0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 reward (VMaNGOS generic_scripts 7784)'),
(481980108,9,1,0,'',0,0,100,0,2000,0,0,0,0,'',53,0,810147200,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 reward (VMaNGOS generic_scripts 7784)'),
(481980109,9,0,0,'',0,0,100,0,1000,0,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002)'),
(481980109,9,1,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002)'),
(481980109,9,2,0,'',0,0,100,0,0,0,0,0,0,'',70,7200,0,0,0,0,0,0,'',14,30040150,179881,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002)'),
(481980109,9,3,0,'',0,0,100,0,10000,0,0,0,0,'',5,22,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002)'),
(481980109,9,4,0,'',0,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002)'),
(481980109,9,5,0,'',0,0,100,0,5000,0,0,0,0,'',11,22888,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 2 (VMaNGOS creature_movement_scripts 1472002)'),
(481980110,9,0,0,'',0,0,100,0,0,0,0,0,0,'',82,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'High Overlord Saurfang - The Lord of Blackrock 7784 waypoint 4 (VMaNGOS creature_movement_scripts 1472004)');

UPDATE `smart_scripts` SET `action_param1`=481980100 WHERE `source_type`=0 AND `entryorguid`=268 AND `event_type`=19 AND `event_param1`=401 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980101 WHERE `source_type`=0 AND `entryorguid`=2610 AND `event_type`=20 AND `event_param1`=670 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980102 WHERE `source_type`=0 AND `entryorguid`=3693 AND `event_type`=20 AND `event_param1`=985 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980103 WHERE `source_type`=0 AND `entryorguid`=3693 AND `event_type`=20 AND `event_param1`=986 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980104 WHERE `source_type`=0 AND `entryorguid`=3693 AND `event_type`=19 AND `event_param1`=993 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980105 WHERE `source_type`=0 AND `entryorguid`=3693 AND `event_type`=20 AND `event_param1`=994 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980105 WHERE `source_type`=0 AND `entryorguid`=3693 AND `event_type`=20 AND `event_param1`=995 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980106 WHERE `source_type`=0 AND `entryorguid`=6177 AND `event_type`=19 AND `event_param1`=1784 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980107 WHERE `source_type`=0 AND `entryorguid`=6172 AND `event_type`=19 AND `event_param1`=1787 AND `action_type`=80;
UPDATE `smart_scripts` SET `action_param1`=481980108 WHERE `source_type`=0 AND `entryorguid`=14720 AND `event_type`=20 AND `event_param1`=7784 AND `action_type`=80;
-- 401 has no reward script (VMaNGOS CompleteScript 0); the row ran the 409 accept script
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=268 AND `event_type`=20 AND `event_param1`=401 AND `action_type`=80;
-- Saurfang's waypoint 2 and 4 scripts
UPDATE `smart_scripts` SET `action_param1`=481980109 WHERE `source_type`=0 AND `entryorguid`=14720 AND `event_type`=40 AND `event_param1`=2 AND `event_param2`=810147200;
UPDATE `smart_scripts` SET `action_param1`=481980110 WHERE `source_type`=0 AND `entryorguid`=14720 AND `event_type`=40 AND `event_param1`=4 AND `event_param2`=810147200;

-- Grimclaw runs in on the 985 path when Terenthis summons him (VMaNGOS creature_movement_template 3695)
DELETE FROM `waypoint_path` WHERE `PathId`=481980020;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (481980020,1,0,NULL,'Grimclaw, How Big a Threat? 985 reward (VMaNGOS creature_movement_template 3695)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=481980020;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(481980020,1,6422.38,398.54,11.162,NULL,0),
(481980020,2,6429.16,395.69,11.604,NULL,0),
(481980020,3,6437.87,372.91,13.941,NULL,0),
(481980020,4,6437.66,363.42,13.941,NULL,500),
(481980020,5,6436.74,363.48,13.941,NULL,24000),
(481980020,6,6437.87,372.91,13.941,NULL,0),
(481980020,7,6429.16,395.69,11.604,NULL,0),
(481980020,8,6422.38,398.54,11.162,NULL,0),
(481980020,9,6409.01,381.59,13.799,NULL,30000);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=3695 AND `id`=10;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(3695,0,10,0,54,0,100,0,0,53,1,481980020,0,1,'Grimclaw - just summoned - run the How Big a Threat? 985 path');

-- Alliance 7782 list 950000270: Severed Head of Nefarian 30040151 back up at 14 s (ids 4-6 move up one)
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=950000270;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`comment`) VALUES
(950000270,9,0,0,0,0,100,0,0,83,3,0,0,1,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,1,0,0,0,100,0,3000,5,22,0,0,1,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,2,0,0,0,100,0,0,1,0,0,1,7,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,3,0,0,0,100,0,11000,1,1,0,1,7,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,4,0,0,0,100,0,0,70,7200,0,0,14,30040151,179882,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,5,0,0,0,100,0,0,5,22,0,0,1,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,6,0,0,0,100,0,6000,11,22888,2,0,1,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)'),
(950000270,9,7,0,0,0,100,0,5000,82,3,0,0,1,0,0,'VMaNGOS generic_scripts 7782 (Field Marshal Afrasiabi, The Lord of Blackrock)');

DELETE FROM `creature_text` WHERE (`CreatureID`,`GroupID`) IN ((268,0),(268,1),(2610,2),(3693,8),(3693,9),(3693,10),(3693,11),(3693,12),(3693,13),(3693,14),(3693,15),(3695,3),(3695,4),(3695,5),(3695,6),(3694,0),(3694,1),(3694,2),(6177,1),(6172,1),(14720,4),(14720,5));
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(268,0,0,'%s begins translating ...',16,0,100,0,0,0,0,563,0,'Sirra Von''Indi - Wait for Sirra to Finish 401'),
(268,1,0,'$n, the translation is finished!',12,7,100,0,0,0,0,564,0,'Sirra Von''Indi - Wait for Sirra to Finish 401'),
(2610,2,0,'Wait, $n!!! It looks like we''re going to need some help here...',12,0,100,0,0,0,0,857,0,'Shakes O''Breen - Sunken Treasure 670'),
(3693,8,0,'What was that noise? It sounded like a roar.',12,7,100,0,0,0,0,1245,0,'Terenthis - How Big a Threat? 985'),
(3693,9,0,'%s begins to cast a spell on Grimclaw.',16,0,100,0,0,0,0,1246,0,'Terenthis - How Big a Threat? 985'),
(3693,10,0,'If you have the time, Grimclaw and his master Volcor could use your help. If you''re interested, speak with me further...',12,7,100,0,0,0,0,1384,0,'Terenthis - How Big a Threat? 985'),
(3693,11,0,'I shall get started right away, $n.',12,7,100,0,0,0,0,1247,0,'Terenthis - A Lost Master 986'),
(3693,12,0,'Now... where was my thread and needle. Ah! There it is...',12,7,100,0,0,0,0,1248,0,'Terenthis - A Lost Master 986'),
(3693,13,0,'%s begins to cast a spell as you take the cloak from him.',16,0,100,0,0,0,0,1249,0,'Terenthis - A Lost Master 993'),
(3693,14,0,'Go now, $n. Find Volcor... and remember, the magics protecting you will fail if you interact with anyone, save for talking.',12,7,100,0,0,0,0,1289,0,'Terenthis - A Lost Master 993'),
(3693,15,0,'Hello, Selarin. I''m afraid I cannot help you at the moment, but perhaps some of the adventurers here in Auberdine can...',12,7,100,0,0,0,0,1305,0,'Terenthis - Escape Through Force/Stealth 994/995'),
(3695,3,0,'%s roars at Terenthis to get his attention.',16,0,100,0,0,0,0,1226,0,'Grimclaw - How Big a Threat? 985'),
(3695,4,0,'%s begins to moan and roar at Terenthis while stomping his paws on the ground.',16,0,100,0,0,0,0,1228,0,'Grimclaw - How Big a Threat? 985'),
(3695,5,0,'%s roars at Terenthis more, but this time the druid seems to understand the bear.',16,0,100,0,0,0,0,1231,0,'Grimclaw - How Big a Threat? 985'),
(3695,6,0,'%s roars in acknowledgement at Terenthis.',16,0,100,0,0,0,0,1233,0,'Grimclaw - How Big a Threat? 985'),
(3694,0,0,'Terenthis, Raene sent me to find you. The Sentinels are in need of help in Ashenvale.',12,7,100,0,0,0,0,1302,0,'Sentinel Selarin - Escape Through Force/Stealth 994/995'),
(3694,1,0,'Thank you, Terenthis. I shall remain here for as long as I can.',12,7,100,0,0,0,0,1303,0,'Sentinel Selarin - Escape Through Force/Stealth 994/995'),
(3694,2,0,'Hopefully I can send a worthy few to help Ashenvale and the Sentinels.',12,7,100,0,0,0,0,1304,0,'Sentinel Selarin - Escape Through Force/Stealth 994/995'),
(6177,1,0,'Good luck, $n. And remember, find Muiredon once you''ve accomplished the task.',12,6,100,0,0,0,0,2351,0,'Narm Faulk - The Tome of Divinity 1784'),
(6172,1,0,'Good luck to you, $n. And don''t forget... get that script before finding Gazin.',12,7,100,0,0,0,0,2353,0,'Henze Faulk - The Tome of Divinity 1787'),
(14720,4,0,'NEFARIAN BE SLAIN! People of Orgrimmar, bow down before da might of $n and $g his:her; allies for dey have laid a mighty blow against da Black Dragonflight !',14,0,100,0,0,0,0,9867,2,'High Overlord Saurfang - The Lord of Blackrock 7784'),
(14720,5,0,'Be lifted by $n''s accomplishment! Revel in $g his:her; rallying cry!',14,0,100,0,0,0,0,9868,2,'High Overlord Saurfang - The Lord of Blackrock 7784');
