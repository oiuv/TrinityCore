-- Hyjal Summit r11 (best guesses where live data is missing; every guess is logged in RAID-GUESSES-1216.md).
-- 1. Time-Lost Battalion, Basaltus: Boulder Toss 1291080 (2 s cast, DBM-Vanilla 75c5a77 describes it) rolls a Boulder 263934
--    (live id, EG Link 71427 display 143912 x3; 78 boulders in 80 casts) from him through a player's spot. Script side:
--    classic_npc_hyjal_basaltus_boulder + classic_spell_hyjal_basaltus_boulder_toss. Timer 14-17 s, first 8-11 s (INFERRED).
-- 2. Blackthorne Ranger 265272: Rain of Arrows 1323240 at a random player. Its area trigger 45546 is not in our data, so a
--    server-side one (48181913) puts the live aura 1323243 (25 physical a second) on players inside: 8 yd (INFERRED). Lasts the
--    spell's 10 s. Timer 12-16 s, first 6-9 s (INFERRED; EG Link has 92 aura hits from 4 kills).
-- 3. Kathris 250077: Shadow Vent 1289431 at a random player. Area trigger 42303 is server-side too (48181914, live aura 1289433
--    15 shadow a second, 4 yd INFERRED). The vent's client duration is endless, so its script (classic_at_hyjal_fight_ground)
--    removes it once Kathris dies or leaves the fight. Timer 18-22 s, first 8-12 s (INFERRED; DBM only warns when standing in).
-- 4. Kathris: Soul Rip runs out -> Fractured Soul 1269557 (client text; script classic_aura_hyjal_kathris_soul_rip).
-- Safe to run again.

-- 1. Boulder
DELETE FROM `creature_template` WHERE `entry` = 263934;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(263934,0,0,'Boulder',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,2,2048,0,0,0,4,0,'',0,1.0,0,0,0,0,1,0,0,'classic_npc_hyjal_basaltus_boulder',NULL,71427);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 263934;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(263934,0,0,0,6773,0,1.0,1,1,1.0,347254,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 263934;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(263934,0,143912,3.0,1,71427);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 143912,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (16925);
DELETE FROM `creature_classic_level` WHERE `entry` = 263934;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (263934,63,63);
DELETE FROM `creature_classic_stats` WHERE `entry` = 263934;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 263934;

-- spell scripts
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1291080,1269555,1286298,1286299) AND `ScriptName` IN ('classic_spell_hyjal_basaltus_boulder_toss','classic_aura_hyjal_kathris_soul_rip');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1291080,'classic_spell_hyjal_basaltus_boulder_toss'),
(1269555,'classic_aura_hyjal_kathris_soul_rip'),
(1286298,'classic_aura_hyjal_kathris_soul_rip'),
(1286299,'classic_aura_hyjal_kathris_soul_rip');

-- 2./3. area triggers (ADDAURA on enemies inside, taken off when they leave)
DELETE FROM `areatrigger_template` WHERE `Id` IN (48181913,48181914) AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(48181913, 1, 0, 0, 0, 0),
(48181914, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_template_actions` WHERE `AreaTriggerId` IN (48181913,48181914) AND `IsCustom` = 1;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`, `IsCustom`, `ActionType`, `ActionParam`, `TargetType`) VALUES
(48181913, 1, 1, 1323243, 2),
(48181914, 1, 1, 1289433, 2);
DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (45546,42303) AND `IsCustom` = 0;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`,
`ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `PositionalSoundKitId`,
`TimeToTargetScale`, `Speed`, `SpeedIsTime`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`,
`ShapeData5`, `ShapeData6`, `ShapeData7`, `Roll`, `Pitch`, `Yaw`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`,
`VerifiedBuild`) VALUES
(45546, 0, 48181913, 1, 0, 0, 0, 0, 0, -1, -1, 0, NULL, 0, 0, 0, 0, 0, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_hyjal_fight_ground', 0) /* Rain of Arrows 1323240, 8 yd INFERRED */,
(42303, 0, 48181914, 1, 0, 0, 0, 0, 0, -1, -1, 0, NULL, 0, 0, 0, 0, 0, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_hyjal_fight_ground', 0) /* Shadow Vent 1289431, 4 yd INFERRED */;

-- smart rows
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 265272 AND `id` = 2) OR (`entryorguid` = 250077 AND `id` = 28));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(265272,0,2,0,'',0,0,100,0,6000,9000,12000,16000,0,'',11,1323240,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Blackthorne Ranger - Rain of Arrows at a random player (live spell, timer INFERRED)'),
(250077,0,28,0,'',0,0,100,0,8000,12000,18000,22000,0,'',11,1289431,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Shadow Vent at a random player (live spell, timer INFERRED)');
