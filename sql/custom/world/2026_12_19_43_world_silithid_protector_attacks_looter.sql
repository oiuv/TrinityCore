-- Egg Hunt (868): opening a Silithid Mound casts 5166, which summons Silithid Protector 3503 ("digs its way out of the sand to protect
-- its eggs"). The Protectors only noticed the player after the creature aggro grace period (about 5 s), so they stood beside the mound
-- and a player who walked off was never attacked. In vanilla they come out to defend the eggs: attack the one who opened the mound.
DELETE FROM `smart_scripts` WHERE `entryorguid`=3503 AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3503,0,1,0,54,0,100,0,0,0,0,0,0,49,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Silithid Protector - On Just Summoned - Attack Summoner');
