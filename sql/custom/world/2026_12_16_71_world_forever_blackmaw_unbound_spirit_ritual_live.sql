-- Blackmaw Hold (map 2974): the Unbound Spirit ritual as live has it (capture of 27 November 2026, encounter 3336, and the live
-- logs of three more runs). Elder Bramblesnap's Purify lands on the Profane Totems one by one (live: three Purify a run, never
-- on the Spirit); each totem then drains and breaks; with the third gone the Spirit can be hurt. Bramblesnap's three yells are
-- from the same capture (no broadcast text known). The fight itself is in classic_instance_blackmaw_hold.cpp. Safe to run again.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_npc_blackmaw_profane_totem' WHERE `entry` = 248781;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1247252;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,3,1247252,0,0,31,0,3,248781,0,'',0,0,0,'','Elder Bramblesnap - Purify - Profane Totem (live)');

DELETE FROM `creature_text` WHERE `CreatureID` = 248765;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(248765,0,0,'With me, Pinguv! Let us begin the ritual!',14,0,100,0,0,0,0,0,'Elder Bramblesnap - the ritual starts (live 23:32:37, same tick as the encounter start)'),
(248765,1,0,'My magic is working, but there''s more to do.',14,0,100,0,0,0,0,0,'Elder Bramblesnap - first Profane Totem broken (live +47.8 s)'),
(248765,2,0,'Stay strong! We must disrupt the ritual!',14,0,100,0,0,0,0,0,'Elder Bramblesnap - second Profane Totem broken (live +99.8 s)');
