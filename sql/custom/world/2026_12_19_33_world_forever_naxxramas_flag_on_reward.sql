-- The Dread Citadel - Naxxramas (9121/9122/9123) sets the hidden flag quest 9378 that the Naxxramas entrance checks. In 1.12 the
-- reward spell 28006 Arcane Cloaking does it with a dummy effect on the player, but here that effect has no target, so the spell
-- reaches nobody (endq2 spell script never saw the player on dev). Archmage Angela Dosantos, the only giver and ender of the
-- three, now has the player cast Naxxramas Entry Flag (29294, quest complete 9378 on the caster) when one is handed in.
DELETE FROM `spell_script_names` WHERE `spell_id`=28006 AND `ScriptName`='classic_spell_quest_arcane_cloaking';
DELETE FROM `smart_scripts` WHERE `entryorguid`=16116 AND `source_type`=0 AND `id` IN (4,5,6);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16116,0,4,0,20,0,100,0,9121,0,0,0,0,134,29294,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Archmage Angela Dosantos - On quest 9121 rewarded - Invoker casts Naxxramas Entry Flag (sets 9378)'),
(16116,0,5,0,20,0,100,0,9122,0,0,0,0,134,29294,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Archmage Angela Dosantos - On quest 9122 rewarded - Invoker casts Naxxramas Entry Flag (sets 9378)'),
(16116,0,6,0,20,0,100,0,9123,0,0,0,0,134,29294,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Archmage Angela Dosantos - On quest 9123 rewarded - Invoker casts Naxxramas Entry Flag (sets 9378)');
