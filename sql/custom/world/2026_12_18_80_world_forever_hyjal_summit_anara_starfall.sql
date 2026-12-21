-- Hyjal Summit: Anara Chillwind's Starfall 1286114 in her lunar half (DBM-Vanilla 8703ecdb3: 5.5 s cast, every 18.2-19.5 s;
-- method.gg: no Starfall in the shadow half). The stars are a script (classic_spell_hyjal_anara_starfall, same commit).
-- INFERRED: first cast 12-14 s after the pull; three stars per cast, 1.5 s after the cast, 3 yd (see RAID-GUESSES-1216.md).
-- Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_hyjal_anara_starfall','classic_spell_hyjal_anara_starfall_star');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1286114,'classic_spell_hyjal_anara_starfall'),
(1294728,'classic_spell_hyjal_anara_starfall_star');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 28;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249787,0,28,0,'',0,1,100,0,12000,14000,18200,19500,0,'',11,1286114,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Starfall, lunar half (DBM 12-18 repeat; first INFERRED)');
