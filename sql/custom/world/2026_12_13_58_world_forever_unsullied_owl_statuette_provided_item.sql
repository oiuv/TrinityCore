-- Unsullied Owl Statuette 97267 (kit mq13-1217, world 2026_12_13_55): the quest starts from the owl (StartItem 275985) but had
-- no quest_template_addon row, so ProvidedItemCount was 0 and the server logged "StartItem = 275985 but ProvidedItemCount = 0,
-- set to 1" at every start (dev run 12-18). The row now says 1, the value the server used anyway. Safe to run twice.
DELETE FROM `quest_template_addon` WHERE `ID`=97267;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,`RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,`RequiredMinRepValue`,`RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`,`ScriptName`) VALUES
(97267,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,'');
