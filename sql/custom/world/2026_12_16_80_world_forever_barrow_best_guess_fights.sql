-- BEST GUESS (Karrz 16 Dec: "Can you make the raids to your best guess?"). Fights for the Barrow Deeps bosses live has not
-- opened yet (no logs, no DBM, no guides): Torment of the Sayaad (Ravus 8387023 + Darlissa 8387024), Del'lynar Songwood
-- 8387025 and Sonya Darkhallow 8387026. Every spell is the boss's own spell from the 71346 client (by name and theme), only
-- plain damage / self-buff spells with a fixed duration (no endless auras, no summons, no area triggers). Damage values are
-- the client's own (Passion Nova and Out With a Bang were already cut by live on 10/11 Dec, so the client scale is live's).
-- Timers are guesses, kept slow (no harder than the nerfed live bosses). The borrowed vanilla Cleave / Shadow Bolt come out;
-- Darlissa keeps vanilla Seduction (her client Seduced 1295588 is an endless dummy). Listed in RAID-GUESSES-1216.md:
-- replace with live data when it appears. Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (8387023,8387024) AND `id` IN (0,30,31,32,33,34);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=8387025 AND `id` IN (30,31);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=8387026 AND `id` IN (1,30,31,32);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8387023,0,30,0,0,0,100,0,8000,10000,14000,18000,0,11,1292387,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ravus - Shadow Strike on victim (BEST GUESS)'),
(8387023,0,31,0,0,0,100,0,15000,20000,25000,30000,0,11,1292396,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - Fan of Knives around him (BEST GUESS)'),
(8387023,0,32,0,0,0,100,0,20000,25000,28000,34000,0,11,1293482,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ravus - Tough Love on victim (BEST GUESS)'),
(8387023,0,33,0,38,0,100,1,2,2,0,0,0,11,1293084,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - Love Overwhelming when Darlissa dies (BEST GUESS)'),
(8387023,0,34,0,6,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,19,8387024,100,0,0,0,0,0,'Ravus - on death, tell Darlissa (BEST GUESS)'),
(8387024,0,30,0,0,0,100,0,6000,9000,9000,13000,0,11,1292647,0,0,0,0,0,5,0,1,0,0,0,0,0,'Darlissa - Pierce Heart on a random player (BEST GUESS)'),
(8387024,0,31,0,0,0,100,0,16000,20000,22000,28000,0,11,1293180,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Passion Nova around her (BEST GUESS)'),
(8387024,0,32,0,0,0,100,0,25000,30000,30000,36000,0,11,1292465,0,0,0,0,0,2,0,0,0,0,0,0,0,'Darlissa - Ravish on victim (BEST GUESS)'),
(8387024,0,33,0,38,0,100,1,2,2,0,0,0,11,1293084,2,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Love Overwhelming when Ravus dies (BEST GUESS)'),
(8387024,0,34,0,6,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,19,8387023,100,0,0,0,0,0,'Darlissa - on death, tell Ravus (BEST GUESS)'),
(8387025,0,30,0,0,0,100,0,18000,22000,24000,30000,0,11,1295641,0,0,0,0,0,1,0,0,0,0,0,0,0,'Del''lynar Songwood - Arcane Cascade around him (BEST GUESS)'),
(8387025,0,31,0,0,0,100,0,6000,9000,10000,14000,0,11,1297905,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - Overflowing Mana on a random player (BEST GUESS)'),
(8387026,0,30,0,0,0,100,0,10000,14000,16000,20000,0,11,1293254,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - Stalking Shadows at victim (BEST GUESS)'),
(8387026,0,31,0,0,0,100,0,20000,24000,26000,32000,0,11,1295200,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Wave at victim (BEST GUESS)'),
(8387026,0,32,0,2,0,100,1,0,30,0,0,0,11,1309318,2,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Avatar of Vengeance at 30% (BEST GUESS)');
