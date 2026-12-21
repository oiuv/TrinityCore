-- Two levelling quests that could not be finished.
--
-- 3912 Meet at the Grave (Tanaris): live gives the objective "Videre Elixir Used" (477491, credit 271897 x1, client quest data of
-- builds 70888-71427; EG Link saw the credit at -7210 -3935, the graveyard by Gadgetzan). Ours had no objective and no credit
-- template, so the elixir (spell 417627: effect 0 dummy, effect 1 kill credit 271897, needs the graveyard spell focus) did nothing.
-- Gaeriyan, who takes the quest, wears ghost auras (9036): only a dead player sees him, and the quest text says to drink the
-- elixir and go on "in your other form". The old elixir spell was Quest Suicide 14050; the live spell's dummy effect is not in the
-- client data, so drinking now also casts 14050 (INFERRED: same as the old elixir, matches the quest text).
--
-- 95198 The Return of the King? (Theramore): nothing gave the credit "Relieve Jaina's guard and eavesdrop" (260146). Live, from
-- players' reports on Wowhead (no live data captured): in the SI:7 disguise (aura 1284543) you talk to the guard who looks like
-- you, beside Archmage Tervosh on the top floor of the mage tower (our Theramore Guard 261485, same model 1858 as the disguise),
-- relieve him, stand there about 30 seconds and the credit comes. Several players also finished it by asking Sully about the
-- mission with the quest in the log. Both are built here; the option words and the 30 s are INFERRED, the menus use the plain
-- greeting text 68. Gossip menus 90261485 / 90260271, options 48198001 / 48198002, timed list 481980111.
-- Needs fixq7-1219 (world 2026_12_17_19) for Sully's first SmartAI row. Safe to run again.

-- 3912
DELETE FROM `quest_objectives` WHERE `ID` = 477491;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`,
    `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`) VALUES
(477491, 3912, 0, 0, 0, 271897, 1, 0, 0, 0, 0, 0, 1, 'Videre Elixir Used', 71427);

DELETE FROM `creature_template` WHERE `entry` = 271897;
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID` = 0 AND `Entry` = 271897;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 271897;
DELETE FROM `creature_classic_level` WHERE `entry` = 271897;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(271897,0,0,'[DNT] Kill Credit: Videre Elixir Used',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(271897,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(271897,0,11686,1.0,1.0,-1);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (271897,60,60);

DELETE FROM `spell_linked_spell` WHERE `spell_trigger` = 417627 AND `spell_effect` = 14050;
INSERT INTO `spell_linked_spell` (`spell_trigger`, `spell_effect`, `type`, `comment`) VALUES
(417627, 14050, 0, 'Videre Elixir - Quest Suicide (Meet at the Grave 3912: Gaeriyan is only seen by the dead)');

DELETE FROM `quest_poi` WHERE `QuestID` = 3912 AND `Idx1` = 1;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`,
    `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(3912, 0, 1, 0, 477491, 271897, 1, 1446, 0, 1, 0, 0, 0, 0, 0, 0);
DELETE FROM `quest_poi_points` WHERE `QuestID` = 3912 AND `Idx1` = 1;
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(3912, 1, 0, -7210, -3935, 9, 0);

-- 95198: the guard beside Tervosh
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `AIName` = 'SmartAI' WHERE `entry` = 261485;
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 260271;
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (261485, 260271);
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES (261485, 90261485, 0), (260271, 90260271, 0);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (90261485, 90260271);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (90261485, 68, 0), (90260271, 68, 0);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (90261485, 90260271);
INSERT INTO `gossip_menu_option` (`MenuID`, `GossipOptionID`, `OptionID`, `OptionNpc`, `OptionText`, `OptionBroadcastTextID`, `Language`, `Flags`,
    `ActionMenuID`, `ActionPoiID`, `GossipNpcOptionID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `SpellID`, `OverrideIconID`, `VerifiedBuild`) VALUES
(90261485, 48198001, 0, 0, 'You are relieved. I will take the watch from here.', 0, 0, 0, 0, 0, NULL, 0, 0, NULL, 0, NULL, NULL, 0),
(90260271, 48198002, 0, 0, 'Tell me about the mission again.', 0, 0, 0, 0, 0, NULL, 0, 0, NULL, 0, NULL, NULL, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (90261485, 90260271);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,90261485,0,0,0,47,0,95198,8,0,0,0,0,'','Theramore Guard: relieve option while The Return of the King? 95198 is incomplete'),
(15,90261485,0,0,0,1,0,1284543,0,0,0,0,0,'','Theramore Guard: relieve option only in the SI:7 disguise'),
(15,90260271,0,0,0,47,0,95198,8,0,0,0,0,'','Sully McCleary: mission option while The Return of the King? 95198 is incomplete');

DELETE FROM `smart_scripts` WHERE `entryorguid` = 261485 AND `source_type` = 0;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 260271 AND `source_type` = 0 AND `id` IN (1, 2);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 481980111 AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,
    `action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(261485,0,0,0,62,0,100,0,90261485,0,72,0,0,7,'Theramore Guard - relieved (95198) - close gossip'),
(261485,0,1,0,62,0,100,0,90261485,0,80,481980111,2,1,'Theramore Guard - relieved (95198) - start the 30 s watch'),
(481980111,9,0,0,0,0,100,0,0,0,66,0,0,7,'Theramore Guard - face the relief (95198, INFERRED)'),
(481980111,9,1,0,0,0,100,0,30000,0,33,260146,0,7,'Theramore Guard - The Return of the King? 95198 credit after 30 s (INFERRED)'),
(260271,0,1,0,62,0,100,0,90260271,0,72,0,0,7,'Sully McCleary - mission (95198) - close gossip'),
(260271,0,2,0,62,0,100,0,90260271,0,33,260146,0,7,'Sully McCleary - mission - The Return of the King? 95198 credit (players report this works on live)');
