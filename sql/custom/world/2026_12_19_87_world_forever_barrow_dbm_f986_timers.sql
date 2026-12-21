-- Barrow Deeps: Torment of the Sayaad, Del'lynar Songwood and Sonya Darkhallow matched to DBM-Raids-Forever
-- (DBM-Vanilla f986c0eca, facts only: spell ids and timers). Rows the mods don't cover keep their old comments.
-- Rerun safe: only the rows below are deleted and inserted again.

-- Out With a Bang: the mark runs out and the blast lands on the player's spot (script)
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1292397,1292407) AND `ScriptName`='classic_aura_barrow_sayaad_out_with_a_bang';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1292397,'classic_aura_barrow_sayaad_out_with_a_bang'),
(1292407,'classic_aura_barrow_sayaad_out_with_a_bang');

-- Torment of the Sayaad: one Out With a Bang every 30.33 s from 15.75 s (DBM). Which of the two casts each one is a guess:
-- they take turns, Ravus first.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (259905,259906) AND `id`=35;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259905,0,35,0,0,0,100,0,15750,15750,60660,60660,0,11,1292397,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - Out With a Bang on one player (DBM: 15.75 s, then every 30.33 s shared with Darlissa; turns BEST GUESS)'),
(259906,0,35,0,0,0,100,0,46080,46080,60660,60660,0,11,1292407,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Out With a Bang on one player (DBM: 30.33 s after Ravus''s; turns BEST GUESS)');

-- Del'lynar Songwood: DBM cycle of about 60.5 s. First Orb 19.6-20.5 s, second Orb 20.7-23.0 s later, Runic Tempest
-- 6.0-8.5 s after the first Orb, Inexorable Advance 6.1 s after the second Orb, next first Orb 31.3-33.9 s after the Advance.
-- Live Arcane Orb 1295752 and Runic Tempest 1296873 work through area triggers and images we have no data for, so their
-- damage spells stay as stand-ins (1295764, 1295659). Overflowing Mana 1297905 stands in for the Advance. Arcane Cascade is
-- channelled by his images (not spawned), so it is left out.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=259911 AND `id` IN (30,31,32,33,34,35);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259911,0,30,0,0,0,100,0,19600,20500,60500,60500,0,11,1295764,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - first Arcane Orb of a pair on a random player (DBM timer)'),
(259911,0,35,0,0,0,100,0,41800,41800,60500,60500,0,11,1295764,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - second Arcane Orb of a pair on a random player (DBM timer)'),
(259911,0,32,0,0,0,100,0,26100,26100,60500,60500,0,11,1295659,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - Runic Tempest at a random player (DBM timer)'),
(259911,0,31,0,0,0,100,0,47900,47900,60500,60500,0,11,1297905,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - Overflowing Mana on a random player at the Inexorable Advance time (DBM timer, stand-in)'),
(259911,0,33,0,0,0,100,0,35000,35000,60500,60500,0,11,1297966,0,0,0,0,0,1,0,0,0,0,0,0,0,'Del''lynar Songwood - Time Stop once a cycle (live spell, timer BEST GUESS)');

-- Sonya Darkhallow. Phase 1 (pull): Forceful Kick 15.7 s then every 15.75 s, Shadow Strike right after each Kick, Fan of
-- Knives 21 s, then 25.5 s later, then every 30.25 s (DBM). Enveloping Shadows: DBM has no trigger for it (a yell), so it
-- comes at 66% and 33% health (BEST GUESS). It starts phase 2: Shadow Barrage at +7.25, +13.3 and +19.35 s, and at +25.65 s
-- the fight goes on with Kick at +40.65 s (then every 21.2 s) and Fan at +46.05 s (then every 30.25 s) (DBM).
-- Shadow Barrage is no longer cast outside Enveloping Shadows.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=259912 AND `id` IN (29,30,31,32,33) OR (`source_type`=0 AND `entryorguid`=259912 AND `id` BETWEEN 35 AND 60);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259912,0,29,0,4,0,100,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - on aggro, phase 1'),
(259912,0,30,0,0,1,100,0,15700,15700,15750,15750,0,11,1292753,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 1: Forceful Kick on victim (DBM timer)'),
(259912,0,31,0,0,1,100,0,16600,16600,15750,15750,0,11,1292387,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 1: Shadow Strike on victim right after the Kick (DBM)'),
(259912,0,32,0,0,1,100,1,21000,21000,0,0,0,11,1292396,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 1: first Fan of Knives (DBM timer)'),
(259912,0,33,0,0,1,100,0,46550,46550,30250,30250,0,11,1292396,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 1: Fan of Knives 25.5 s later, then every 30.25 s (DBM timer)'),
(259912,0,35,36,2,0,100,1,34,66,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - 66% health: Enveloping Shadows (trigger BEST GUESS), phase 2'),
(259912,0,36,37,61,0,100,0,0,0,0,0,0,11,1292989,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - cast Enveloping Shadows'),
(259912,0,37,38,61,0,100,0,0,0,0,0,0,67,11,7250,7250,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage 1 at +7.25 s'),
(259912,0,38,39,61,0,100,0,0,0,0,0,0,67,12,13300,13300,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage 2 at +13.3 s'),
(259912,0,39,40,61,0,100,0,0,0,0,0,0,67,13,19350,19350,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage 3 at +19.35 s'),
(259912,0,40,0,61,0,100,0,0,0,0,0,0,67,14,25650,25650,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Enveloping Shadows over at +25.65 s'),
(259912,0,41,42,2,0,100,1,0,33,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - 33% health: Enveloping Shadows (trigger BEST GUESS), phase 2'),
(259912,0,42,43,61,0,100,0,0,0,0,0,0,11,1292989,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - cast Enveloping Shadows'),
(259912,0,43,44,61,0,100,0,0,0,0,0,0,67,21,7250,7250,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage 1 at +7.25 s'),
(259912,0,44,45,61,0,100,0,0,0,0,0,0,67,22,13300,13300,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage 2 at +13.3 s'),
(259912,0,45,46,61,0,100,0,0,0,0,0,0,67,23,19350,19350,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage 3 at +19.35 s'),
(259912,0,46,0,61,0,100,0,0,0,0,0,0,67,24,25650,25650,0,0,100,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Enveloping Shadows over at +25.65 s'),
(259912,0,47,0,59,0,100,0,11,0,0,0,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,48,0,59,0,100,0,12,0,0,0,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,49,0,59,0,100,0,13,0,0,0,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,50,0,59,0,100,0,21,0,0,0,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,51,0,59,0,100,0,22,0,0,0,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,52,0,59,0,100,0,23,0,0,0,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage (DBM)'),
(259912,0,53,0,59,0,100,0,14,0,0,0,0,22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - after the first Enveloping Shadows, phase 3'),
(259912,0,54,0,59,0,100,0,24,0,0,0,0,22,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - after the second Enveloping Shadows, phase 5'),
(259912,0,55,0,0,4,100,0,15000,15000,21200,21200,0,11,1292753,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 3: Forceful Kick on victim (DBM timer)'),
(259912,0,56,0,0,4,100,0,15900,15900,21200,21200,0,11,1292387,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 3: Shadow Strike right after the Kick (DBM)'),
(259912,0,57,0,0,4,100,0,20400,20400,30250,30250,0,11,1292396,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 3: Fan of Knives (DBM timer)'),
(259912,0,58,0,0,16,100,0,15000,15000,21200,21200,0,11,1292753,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 5: Forceful Kick on victim (DBM timer)'),
(259912,0,59,0,0,16,100,0,15900,15900,21200,21200,0,11,1292387,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 5: Shadow Strike right after the Kick (DBM)'),
(259912,0,60,0,0,16,100,0,20400,20400,30250,30250,0,11,1292396,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - phase 5: Fan of Knives (DBM timer)');
