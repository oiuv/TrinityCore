-- Blackmaw Hold (map 2974): Flesh Maggots as live (capture of 27 November 2026 + EG Link live logs). Withermaw's Writhing Mass
-- (1302783, every 2.5 s, now in classic_instance_blackmaw_hold.cpp) drops a maggot near him; each maggot puts Dying Throes
-- (1302787, 15% of its health a second) on itself about 0.7 s after it lands, so it dies within seconds, and leaves Maggot Slime
-- (1302838) as it dies. Live: about 500 maggots a run, about 240 deaths. Replaces the "at 25% health" Dying Throes row (id 200)
-- of 2026_12_16_70. Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 268878 AND `source_type` = 0 AND `id` IN (200,201);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(268878,0,201,0,'',60,0,100,1,500,1000,0,0,0,'',11,1302787,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Flesh Maggot - Dying Throes on itself 0.5-1 s after it lands (live: ~0.7 s, every maggot)');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 268878;
