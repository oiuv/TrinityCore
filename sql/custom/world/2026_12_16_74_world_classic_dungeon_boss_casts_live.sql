-- Classic dungeon bosses on SmartAI: spells as live casts them (EG Link live combat logs, CC BY 4.0, every build 70205..71427;
-- casts per kill = max(starts, successes) / deaths). The C++ bosses are in the same commit. Timers INFERRED from the per-kill
-- counts. Safe to run again.
-- Shade of Eranikus 5709 (5 kills): Thrash 7.4, Acid Breath 4.0, Deep Slumber 3.0, War Stomp 2.6 a kill; ours had no Acid
-- Breath and War Stomp only once.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 5709 AND `source_type` = 0 AND `id` IN (2,100,101);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(5709,0,100,0,0,0,100,0,8000,12000,20000,25000,11,11876,0,1,'EG live: Shade of Eranikus - War Stomp (2.6 a kill, INFERRED timer)'),
(5709,0,101,0,0,0,100,0,6000,9000,12000,16000,11,12891,0,2,'EG live: Shade of Eranikus - Acid Breath (4.0 a kill, INFERRED timer)');
-- Jammal'an the Prophet 5710 (5 kills): live Hex of Jammal'an is 12480 (ours 12479, never seen live).
UPDATE `smart_scripts` SET `action_param1` = 12480 WHERE `entryorguid` = 5710 AND `source_type` = 0 AND `id` = 4 AND `action_param1` IN (12479,12480);
-- Shadowpriest Sezz'ziz 7275 (4 kills): live Shadow Bolt is 15537 (2.2 a kill; ours 12739, never seen live).
UPDATE `smart_scripts` SET `action_param1` = 15537 WHERE `entryorguid` = 7275 AND `source_type` = 0 AND `id` = 0 AND `action_param1` IN (12739,15537);
-- Houndmaster Grebmar 9319 (7 kills): live only Bloodlust 1.7 and Demoralizing Shout 1.3 a kill (Pummel 0.1); the VMaNGOS spell list
-- (13745, 15063, 15288, 12466, 15043, 13748) is never cast on live.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 9319 AND `source_type` = 0 AND `id` IN (1,2,3,4,5,6,100,101);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(9319,0,100,0,0,0,100,0,2000,5000,30000,40000,11,21049,0,1,'EG live: Houndmaster Grebmar - Bloodlust (1.7 a kill, INFERRED timer)'),
(9319,0,101,0,0,0,100,0,1000,3000,30000,40000,11,13730,0,1,'EG live: Houndmaster Grebmar - Demoralizing Shout (1.3 a kill, INFERRED timer)');
-- Ribbly Screwspigot 9543 (5 kills): live also casts 12540 (0.6 a kill) beside 9080.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 9543 AND `source_type` = 0 AND `id` = 100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(9543,0,100,0,0,0,100,0,6000,10000,18000,24000,11,12540,0,2,'EG live: Ribbly Screwspigot - 12540 (0.6 a kill, INFERRED timer)');
