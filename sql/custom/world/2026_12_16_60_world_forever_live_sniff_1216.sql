-- WoW Forever: live objects, one NPC and one innkeeper greeting our world lacked, from Karrz's live capture of 16 December 2026
-- (client 1.60.1.71427, ruRU, Azshara and Ashenvale). Object templates (type, model, size, data fields) and spawn points/rotations
-- are as live sends them; NPC model, type, class, health modifier and difficulty id too.
-- English names and the shrine page: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf object_details.enUS,
-- creature_details.enUS, npcs.json and texts.enUS (builds 1.60.1.70959-71427). Changed: converted to our tables.
-- Ziv'al 257425: level 61 quest giver, friendly to Alliance (EG). INFERRED: faction 35 and no ContentTuning; her writ
-- 94343 is not in our world yet, so she offers nothing for now.
-- Berdun Cliffbrew 240482 (innkeeper): live menu 38540 greets with text 285285 (hotfixes 2026_12_16_60) and has one
-- bind option (live option id 132781). INFERRED: the option's English words (ours, 'Make this inn my home.'; live's are only
-- known in Russian).
-- Highborne Tablet 524260 (guid 47500109, from Wowhead pins) moves onto live's tablet stand spot.
-- Not here: Bundle of Wood 631194 (loot item 268872, quest unknown), WaterHut01/02 (no spawn seen), the script-helper NPCs
-- (Stalkers 237615/247751, Focus Crystals 247443, Cauldron Imps 237614), Cerulius 221651 (no English name or level), and
-- 239831's live menu 44334 (its text 322212 is in no source).
-- Guids 48196000-48196099. Safe to run again.
-- Ziv'al
DELETE FROM `creature_template` WHERE `entry`=257425;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(257425,0,0,'Ziv''al','',NULL,NULL,NULL,0,0,35,2,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,3,0,'',0,1,0,0,0,0,1,0,0,'',NULL,71427);
DELETE FROM `creature_template_locale` WHERE `entry`=257425 AND `locale`='ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES (257425,'ruRU','Зив''ал','','',NULL,71427);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=257425;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES (257425,0,0,0,0,0,1,1,1,1,340493,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427);
DELETE FROM `creature_template_model` WHERE `CreatureID`=257425;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (257425,0,2011,1,1,71427);
DELETE FROM `creature_classic_level` WHERE `entry`=257425;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (257425,61,61);
DELETE FROM `creature` WHERE `guid`=48196000;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (48196000,257425,1,0,0,'0',0,0,0,-1,0,0,4596.111,-5941.010,142.425,1.8830,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427);
-- Berdun Cliffbrew 240482: live greeting menu 38540
DELETE FROM `npc_text` WHERE `ID`=90240482;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90240482,1,285285,71427);
DELETE FROM `gossip_menu` WHERE `MenuID`=38540;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (38540,90240482,71427);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=38540;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (38540,132781,0,5,'Make this inn my home.',2822,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71427);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=240482;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (240482,38540,71427);
-- Highborne Tablet 524260 onto live's stand (live spot, facing and rotation)
UPDATE `gameobject` SET `position_x`=3664.439,`position_y`=-5770.290,`position_z`=12.647,`orientation`=1.5433,`rotation0`=0,`rotation1`=0,`rotation2`=0.697324,`rotation3`=0.716756 WHERE `guid`=47500109 AND `id`=524260;
-- Objects
DELETE FROM `gameobject_template` WHERE `entry` IN (441947,507825,507826,507840,524277,524280,527173,527174,527175);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(441947,9,2048,'Shrine of the Beast','','','',0.4,9259,0,2,0,121544,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(507825,10,293,'Sacrificial Bone Pile','','','',1.5,0,86814,0,0,0,0,0,0,0,0,1326235,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(507826,5,5812,'Rune','','','',1.0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(507840,10,1787,'Cage','','','',1.5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(524277,5,1268,'[DNT] Highborne Tablet Aura','','','',0.75,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(524280,5,86535,'[DNT] Highborne Tablet Stand','','','',0.75,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(527173,5,103649,'Axe','','','',1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(527174,5,103650,'Blood Stain','','','',1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427),
(527175,5,103651,'Blood Stain','','','',1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71427);
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (441947,507825,507826,507840,524277,524280,527173,527174,527175) AND `locale`='ruRU';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`castBarCaption`,`unk1`,`VerifiedBuild`) VALUES
(441947,'ruRU','Святилище зверя','','',71427),
(507825,'ruRU','Груда жертвенных костей','','',71427),
(507826,'ruRU','Руна','','',71427),
(507840,'ruRU','Клетка','','',71427),
(527173,'ruRU','Топор','','',71427),
(527174,'ruRU','Пятно крови','','',71427),
(527175,'ruRU','Пятно крови','','',71427);
-- Shrine of the Beast page (live text).
DELETE FROM `page_text` WHERE `ID`=9259;
INSERT INTO `page_text` (`ID`,`Text`,`NextPageID`,`PlayerConditionID`,`Flags`,`VerifiedBuild`) VALUES (9259,'Hunt the white stag with tooth and claw.',0,0,0,71427);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 48196010 AND 48196029;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`) VALUES
(48196010,441947,1,0,0,'0',0,0,0,-1,3682.798,-5036.450,137.123,0.7624,0.000000,0.000000,0.372055,0.928211,120,255,1,'',71427),
(48196011,527175,1,0,0,'0',0,0,0,-1,4098.346,-5465.349,108.655,0.5789,0.113906,-0.004959,0.287453,0.950985,120,255,1,'',71427),
(48196012,507826,1,0,0,'0',0,0,0,-1,4705.761,-6661.795,119.561,6.2626,0.010394,0.046093,-0.010728,0.998825,120,255,1,'',71427),
(48196013,507825,1,0,0,'0',0,0,0,-1,4705.738,-6661.802,119.357,0.0000,0.000000,0.000000,0.000000,1.000000,120,255,1,'',71427),
(48196014,507840,1,0,0,'0',0,0,0,-1,4851.408,-6655.287,93.412,1.1243,0.000000,0.000000,0.533024,0.846100,120,255,1,'',71427),
(48196015,527173,1,0,0,'0',0,0,0,-1,4107.655,-5532.191,103.747,0.9097,0.731589,0.432803,0.126622,0.511298,120,255,1,'',71427),
(48196016,527174,1,0,0,'0',0,0,0,-1,4107.884,-5531.278,102.483,1.3035,0.056499,-0.066762,0.604575,0.791732,120,255,1,'',71427),
(48196017,527175,1,0,0,'0',0,0,0,-1,4111.512,-5510.903,103.154,4.3111,0.054428,-0.034685,-0.832955,0.549563,120,255,1,'',71427),
(48196018,524277,1,0,0,'0',0,0,0,-1,3664.439,-5770.412,12.647,1.5433,0.000000,0.000000,0.697324,0.716756,120,255,1,'',71427),
(48196019,524280,1,0,0,'0',0,0,0,-1,3664.460,-5770.469,11.887,1.5433,0.000000,0.000000,0.697324,0.716756,120,255,1,'',71427);
