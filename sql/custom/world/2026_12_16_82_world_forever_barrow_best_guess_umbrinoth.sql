-- BEST GUESS (Karrz 16 Dec: "Can you make the raids to your best guess?"). Umbrinoth, Barrow Deeps encounter 3488: in the
-- 71346 client (DungeonEncounter order 9000 = last boss of the raid, after The Fallen Warden) but not on live yet, so no
-- creature id, look, spot or log exists. Stand-in 8387027 (the instance script adds him as boss CBD_UMBRINOTH, a BUILD):
--  * look: a Legion lord (display 12449, the doomlord model), demon, level 63, health a little above Sonya (x420), melee x40.
--  * spot: the great hall east of Sonya's crypt (1330,-450,542.5), the end of the walking route (navmesh), facing the door.
--  * fight from his own client spells, plain damage or timed self-buffs only: Infernal Slash 1295687 on the tank (frontal,
--    live cut it on 15 Dec), Fel Blast 1296422 on a random player, Mark of Doom 1296053 on a random player (small area),
--    Hellfire 1295875 around him, Might of the Legion 1295981 (+15% haste) at 30%, Berserk 26662 at 8 min (as the Well).
--    Skipped: Rain of Chaos / Infernal Fault (endless), Infernal Call and Summon Infernal (summons we don't have), Mark of
--    Doom 1295704 (marks the whole raid), Inexorable Advance (area trigger).
--  * loot: list 48181822 (2026_12_14_89), 2 items per kill; gold as the other Barrow bosses.
--  * trash: one Legashi pack in the hall before him and a Fel Pollutant (guids 48181436-48181440).
-- Every row is a guess: listed in RAID-GUESSES-1216.md, replace with live data when it appears. Safe to run again.
DELETE FROM `creature_template` WHERE `entry`=8387027;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(8387027,0,0,'Umbrinoth',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=8387027;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(8387027,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387027,0,0,50000,80000,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_template_model` WHERE `CreatureID`=8387027;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(8387027,0,12449,1.0,1.0,0);
DELETE FROM `creature_classic_level` WHERE `entry`=8387027;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (8387027,63,63);
DELETE FROM `creature_classic_stats` WHERE `entry`=8387027;
INSERT INTO `creature_classic_stats` (`entry`,`health_multiplier`,`mana_multiplier`,`armor_multiplier`,`damage_multiplier`,`damage_variance`) VALUES
(8387027,420,1,1,40,0.14);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=8387027;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8387027,0,0,0,0,0,100,0,10000,12000,15000,20000,0,11,1295687,0,0,0,0,0,2,0,0,0,0,0,0,0,'Umbrinoth - Infernal Slash on victim (BEST GUESS)'),
(8387027,0,1,0,0,0,100,0,5000,8000,8000,12000,0,11,1296422,0,0,0,0,0,5,0,1,0,0,0,0,0,'Umbrinoth - Fel Blast on a random player (BEST GUESS)'),
(8387027,0,2,0,0,0,100,0,18000,22000,22000,28000,0,11,1296053,0,0,0,0,0,5,0,1,0,0,0,0,0,'Umbrinoth - Mark of Doom on a random player (BEST GUESS)'),
(8387027,0,3,0,0,0,100,0,25000,30000,28000,34000,0,11,1295875,0,0,0,0,0,1,0,0,0,0,0,0,0,'Umbrinoth - Hellfire around him (BEST GUESS)'),
(8387027,0,4,0,2,0,100,1,0,30,0,0,0,11,1295981,2,0,0,0,0,1,0,0,0,0,0,0,0,'Umbrinoth - Might of the Legion at 30% (BEST GUESS)'),
(8387027,0,5,0,0,0,100,1,480000,480000,0,0,0,11,26662,2,0,0,0,0,1,0,0,0,0,0,0,0,'Umbrinoth - Berserk at 8 min (BEST GUESS)');
DELETE FROM `creature_loot_template` WHERE `Entry`=8387027;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387027,1,48181822,100,0,1,0,2,2,'Umbrinoth: 2 item(s) from the list each kill (BEST GUESS)');
DELETE FROM `creature` WHERE `guid` IN (48181031,48181436,48181437,48181438,48181439,48181440);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(48181031,8387027,3052,0,0,'243,256',0,0,0,0,1330.00,-450.00,542.69,3.14,604800,0,0,NULL,0,0),
(48181436,271411,3052,0,0,'243,256',0,0,0,0,1118.00,-450.00,542.69,3.14,7200,0,0,NULL,0,71346),
(48181437,271412,3052,0,0,'243,256',0,0,0,0,1121.00,-450.00,542.69,3.14,7200,0,0,NULL,0,71346),
(48181438,271412,3052,0,0,'243,256',0,0,0,0,1118.00,-447.00,542.69,3.14,7200,0,0,NULL,0,71346),
(48181439,271405,3052,0,0,'243,256',0,0,0,0,1115.00,-450.00,542.69,3.14,7200,0,0,NULL,0,71346),
(48181440,271408,3052,0,0,'243,256',0,0,0,0,1210.00,-455.00,542.69,3.14,7200,0,0,NULL,0,71346);
