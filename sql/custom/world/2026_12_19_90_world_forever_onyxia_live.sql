-- Onyxia's Lair as live WoW Forever has it, from EG Link combat logs and creature data of clients 1.60.1.71346, 71427 and 71542
-- (Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0), DBM-Vanilla timers (facts only) and live loot.
--
-- Health: live health is the Forever creature curve (creature_classic_classlevelstats.health_forever) times the health modifier the
-- live realm sends for the creature: Onyxia 1269 x 4763 = 6044247, Onyxian Warder 70 x 4365/4496/4629/4763 at 60-63, Onyxian Whelp
-- 8.8 x 3755/3909 at 56-57 (71346 and 71427 logs, 4 pulls). Client 71542 data has the latest live modifiers: Onyxia 837.54 (66% of
-- before, 3989203 health), whelp 6.16, Lair Guard 73.5, warder still 70. New column health_multiplier_forever holds them (the core
-- uses it in raids too while Classic.ForeverCreatureHealth = 1); health_multiplier stays the VMaNGOS value for the VMaNGOS curve.
-- Melee: live hits (mitigated) Onyxia 5517-7280, warder about 1021-1778, whelp 388-684 over 1,700 hits; per-hit damage = live middle
-- hit / 0.574 (elite and boss) or / 1.116 (normal) per point of the level's melee base, the raid calibration of 2026_12_13_89
-- (INFERRED). No melee logs in 71542 yet: the melee is the 71346/71427 one.
--
-- Onyxian Lair Guard 267197 (live only, not in vanilla): level 61 elite dragonkin, display 12891, modifier 73.5 (71542; 105 before:
-- 472079 health at 61), casts Blast Nova 1298428 (5 s cast) and Ignite Weapon 1298437; summoned by Onyxia in phase 2 (script).
-- Its timers come from the live cast counts per guard (8 guards: Blast Nova 2.5-3.2, Ignite Weapon 6 each; INFERRED).
--
-- Onyxian Warder timers from the live casts per warder (12 warders: Fire Nova 6.3, Flame Lash 8.3, Cleave 3.3, Pierce Armor 1.9):
-- Flame Lash now about every 9 s (was 20 s at 90%), Cleave about every 24 s (was 9-11 s at 80%); Fire Nova and Pierce Armor kept.
--
-- Loot (live kills of 71346 and 71427): 4 Corrupted Helm tokens a kill (279031/279032/279033, each rolled on its own: kill one
-- 279031, 279032, 279033 x2; kill two 279032 x4), not one; Prestor's Stride 278553 (dropped live, item rows in hotfixes
-- 2026_12_13_84) joins the Forever list 48181818. Reference 48199000 = the helm tokens. Safe to run again.

-- creature_classic_stats.health_multiplier_forever
SET @sql := IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'creature_classic_stats' AND COLUMN_NAME = 'health_multiplier_forever') = 0, 'ALTER TABLE `creature_classic_stats` ADD COLUMN `health_multiplier_forever` float NOT NULL DEFAULT 0 COMMENT ''live Forever health modifier on the health_forever curve (raids too), 0 = none'' AFTER `damage_variance`', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 837.54, `damage_multiplier` = 87.2 WHERE `entry` = 10184; -- Onyxia
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 70, `damage_multiplier` = 19.8 WHERE `entry` = 12129;    -- Onyxian Warder
UPDATE `creature_classic_stats` SET `health_multiplier_forever` = 6.16, `damage_multiplier` = 4.25 WHERE `entry` = 11262;  -- Onyxian Whelp

-- Onyxian Lair Guard
DELETE FROM `creature_template` WHERE `entry` = 267197;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(267197,0,0,'Onyxian Lair Guard',NULL,NULL,NULL,NULL,0,0,103,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,2,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71542);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 267197;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(267197,0,0,0,0,0,73.5,1.0,1,25.6,350822,0,128,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71542);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 267197;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(267197,0,12891,1.0,1.0,71542);
DELETE FROM `creature_classic_level` WHERE `entry` = 267197;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(267197,61,61);

-- Lair Guard: Ignite Weapon 3-5 s in, again every 10-14 s (10 s aura); Blast Nova 10-15 s in, again every 18-25 s
DELETE FROM `smart_scripts` WHERE `entryorguid` = 267197 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(267197,0,0,0,'',0,0,100,0,3000,5000,10000,14000,0,'',11,1298437,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Onyxian Lair Guard - In Combat - Cast Ignite Weapon (live count per guard, timer INFERRED)'),
(267197,0,1,0,'',0,0,100,0,10000,15000,18000,25000,0,'',11,1298428,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Onyxian Lair Guard - In Combat - Cast Blast Nova (live count per guard, timer INFERRED)');

-- Onyxian Warder: Flame Lash and Cleave to the live rate
UPDATE `smart_scripts` SET `event_chance` = 100, `event_param3` = 8000, `event_param4` = 10000,
    `comment` = 'Onyxian Warder - In Combat - Cast Flame Lash (live rate, EG Link 71346/71427)' WHERE `entryorguid` = 12129 AND `source_type` = 0 AND `id` = 1;
UPDATE `smart_scripts` SET `event_chance` = 100, `event_param1` = 7000, `event_param2` = 12000, `event_param3` = 20000, `event_param4` = 28000,
    `comment` = 'Onyxian Warder - In Combat - Cast Cleave (live rate, EG Link 71346/71427)' WHERE `entryorguid` = 12129 AND `source_type` = 0 AND `id` = 2;

-- Onyxia loot: 4 helm tokens a kill, Prestor's Stride on the Forever list
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `ItemType` = 0 AND `Item` IN (279031,279032,279033);
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `ItemType` = 1 AND `Item` = 48199000;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(10184,1,48199000,100,0,1,0,1,4,'Onyxia: 4 Corrupted Helm tokens each kill (live kills)');
DELETE FROM `reference_loot_template` WHERE `Entry` = 48199000;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48199000,0,279031,0,0,1,1,1,1,'Onyxia: Corrupted Helm of the Warden (equal chance INFERRED)'),
(48199000,0,279032,0,0,1,1,1,1,'Onyxia: Corrupted Helm of the Sentinel (equal chance INFERRED)'),
(48199000,0,279033,0,0,1,1,1,1,'Onyxia: Corrupted Helm of the Harbinger (equal chance INFERRED)');
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181818 AND `Item` = 278553;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181818,0,278553,0,0,1,1,1,1,'Onyxia: Prestor''s Stride (live drop 71346)');
