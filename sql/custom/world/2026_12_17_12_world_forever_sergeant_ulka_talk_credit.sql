-- WoW Forever: Right Place, Wrong Time (95285, Alcaz Isle, Horde) could not be finished: its objective "Speak with Sergeant
-- Ulka" (kill credit 260383) had no way to be given, because Sergeant Ulka 260383 had no talk menu at all.
-- Live: Ulka offers Gossip + quests, greets with "What... do you want, $c?" (broadcast text 314643) and has four options;
-- players' quest moved right after "What do you need from me, Sergeant?" (live option 139720).
-- Now Ulka has the live greeting and options with their live answers (texts 314645/314647/314649/314651 in hotfixes
-- 2026_12_17_10): What happened to you? (139723) -> <Keep Listening.> (139722) -> Where's the commander now? (139721) ->
-- What do you need from me, Sergeant? (139720), which gives the credit and shows his answer. The options show only while
-- the objective is still open.
-- INFERRED: which answer belongs to which option, and that they follow one after another (live gives the four option names and
-- the five texts, each seen the same number of times, but not the menu links).
-- Talk texts, option names, Ulka's interactions and which choice moved the quest: Data from Efficient Games
-- (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source:
-- github.com/JIVESCORP/eg-link-output-wowf npcs, texts.enUS, broadcast_text.enUS, objectives (gossip). Changed: converted.
-- Ids: gossip menus and npc_text 90260383-90260387. Safe to run again.

UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `AIName`='SmartAI' WHERE `entry`=260383;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=260383;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (260383,90260383,0);
DELETE FROM `npc_text` WHERE `ID` BETWEEN 90260383 AND 90260387;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES
(90260383,1,314643,71139),
(90260384,1,314645,71139),
(90260385,1,314647,71139),
(90260386,1,314649,71139),
(90260387,1,314651,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` BETWEEN 90260383 AND 90260387;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(90260383,90260383,71139),
(90260384,90260384,71139),
(90260385,90260385,71139),
(90260386,90260386,71139),
(90260387,90260387,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID` BETWEEN 90260383 AND 90260387;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90260383,139723,0,0,'What happened to you?',0,0,0,90260384,0,NULL,0,0,'',0,NULL,NULL,71139),
(90260384,139722,0,0,'<Keep Listening.>',0,0,0,90260385,0,NULL,0,0,'',0,NULL,NULL,71139),
(90260385,139721,0,0,'Where''s the commander now?',0,0,0,90260386,0,NULL,0,0,'',0,NULL,NULL,71139),
(90260386,139720,0,0,'What do you need from me, Sergeant?',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139);
-- the first option shows only while "Speak with Sergeant Ulka" (objective 472859) is still open
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=90260383;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,90260383,0,0,0,48,0,472859,0,0,0,0,0,'','Sergeant Ulka - talk option while 95285 objective Speak with Sergeant Ulka is 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=260383 AND `source_type`=0 AND `id` IN (10,11);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260383,0,10,11,62,0,100,0,90260386,0,0,0,0,33,260383,0,0,0,0,0,7,0,0,0,0,0,0,0,'Sergeant Ulka - On gossip option What do you need from me selected - Quest credit Speak with Sergeant Ulka (95285)'),
(260383,0,11,0,61,0,100,0,0,0,0,0,0,98,90260387,90260387,0,0,0,0,7,0,0,0,0,0,0,0,'Sergeant Ulka - On link - Show his answer');
