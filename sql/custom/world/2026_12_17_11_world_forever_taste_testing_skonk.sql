-- WoW Forever: Taste Testing (79678, Skonk 217300, Arathi Highlands) could not be finished: it has no objective and is
-- completed by an event (Flags 2, as live), but nothing gave that event, so it stayed incomplete in the log forever.
-- Live players see it complete right where Skonk stands (three completions, -1916..-1924, -2936..-2942) and hand it in to him
-- ("Let Skonk know when you ready for tasting"); Skonk has no talk menu on live (quest giver only).
-- Now accepting the quest from Skonk completes it, so it can be handed straight back to him.
-- INFERRED: that accepting is the trigger (live records no talk choice and no item use for this quest).
-- Where players finished the quest: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf objectives (completed), npcs.
-- Safe to run again.

DELETE FROM `smart_scripts` WHERE `entryorguid`=217300 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(217300,0,0,0,19,0,100,0,79678,0,0,0,0,152,79678,0,0,0,0,0,7,0,0,0,0,0,0,0,'Skonk - On quest 79678 accepted - Complete Taste Testing for the player');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=217300 AND `ScriptName`='';
