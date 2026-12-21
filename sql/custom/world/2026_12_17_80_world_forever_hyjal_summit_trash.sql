-- Hyjal Summit (raid 2981): trash. Live data: EG Link of client 1.60.1.71427 (collected to 16 Dec 2026; data from Efficient
-- Games, https://efficient.games, licensed under CC BY 4.0): name, title, level, classification, type, unit class, displays and
-- scales, flags, CreatureDifficultyID, health modifier (Forever path, like the portal guards that matched live health), casts
-- seen in combat logs, and the x/y where players fought them (54 spots in the north and middle of the raid).
-- BEST GUESS (Karrz 16 Dec "get the trash in where you think would be good to make it fun"): the south half has no live data
-- yet, so 18 packs (56 mobs) of the same live trash types are placed by theme on the roads to Anara, Minderel, the Council,
-- Stillwind, Kathris, Gharalis, Nythus and the Wild King. Every guess is listed in RAID-GUESSES-1216.md.
-- Melee: DamageModifier from the live hits in the same logs, with the calibration of world 2026_12_13_89 (our raw hit = live
-- mitigated mid hit / 0.574 for elites, / 1.116 for normal mobs, x 0.75 for live's 10 Dec raid melee cut, / our vanilla hit
-- per point at that level: 121.0 at 60, 123.2 at 61, 125.5 at 62).
-- INFERRED: spell timers and targets (casts are live, timers are not), no wander/waypoints, respawn 7200 s, faction 16,
-- ContentTuning 6773, that the logged hits are from before the 10 Dec cut, gold 400-1100 for humanoid/undead/demon trash (as Barrow Deeps), Runecloth 20% on
-- humanoids, z from the 2981 navmesh. Left out: boss adds (Treants, Battalion waves, Fungus, Horrors, Foglurkers, Arcane
-- Bloom), critters, Crypt Scarabs (summons), Druid of the Claw Bear Form (needs a creature row for its form), Blackthorne
-- Ranger Rain of Arrows (endless ground aura). Creature guids 48182000-48182199. Safe to run again.

DELETE FROM `creature_template` WHERE `entry` IN (253745,256478,263338,263407,263450,264192,264193,265016,265018,265265,265271,265272,276773,276781,276806);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(253745,0,0,'Steelbark Ancient',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(256478,0,0,'Druid of the Claw',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(263338,0,0,'Rotting Keeper',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(263407,0,0,'Spectral Mauler',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(263450,0,0,'Mistborn Ravager',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(264192,0,0,'Ghoul',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,6,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(264193,0,0,'Banshee',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,6,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(265016,0,0,'Seeping Wretch',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(265018,0,0,'Sunless Atrocity',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(265265,0,0,'Howling Matriarch',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(265271,0,0,'Blackthorne Sentinel',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(265272,0,0,'Blackthorne Ranger',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(276773,0,0,'Crypt Fiend',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,6,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(276781,0,0,'Abomination',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,6,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(276806,0,0,'Giant Infernal',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,3,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427);

DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (253745,256478,263338,263407,263450,264192,264193,265016,265018,265265,265271,265272,276773,276781,276806);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(253745,0,0,0,6773,0,21.25,1.0,1,26.84,334619,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427),
(256478,0,0,0,6773,0,23.8,1.0,1,22.08,339527,136314952,0,0,256478,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(263338,0,0,0,6773,0,19.55,1.0,1,22.38,346645,136314952,0,0,263338,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(263407,0,0,0,6773,0,14.45,1.0,1,20.17,346714,136314952,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427),
(263450,0,0,0,6773,0,20.4,1.0,1,19.39,346757,136314952,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427),
(264192,0,0,0,6773,0,8.5,1.0,1,4.72,347530,134217800,4096,0,0,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(264193,0,0,0,6773,0,12.75,1.0,1,11.44,347531,134217800,4096,0,0,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(265016,0,0,0,6773,0,17.0,1.0,1,19.22,348521,136314952,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427),
(265018,0,0,0,6773,0,17.0,1.0,1,24.22,348523,136314952,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427),
(265265,0,0,0,6773,0,21.25,1.0,1,23.45,348777,136314952,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427),
(265271,0,0,0,6773,0,22.1,1.0,1,18.33,348783,136314952,0,0,265271,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(265272,0,0,0,6773,0,20.4,1.0,1,32.3,348784,136314952,0,0,265272,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(276773,0,0,0,6773,0,8.5,1.0,1,6.89,360693,134217800,4096,0,0,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(276781,0,0,0,6773,0,21.25,1.0,1,24.96,360701,134217800,4096,0,0,0,0,400,1100,0,0,0,0,0,0,0,0,71427),
(276806,0,0,0,6773,0,15.3,1.0,1,14.68,360726,134217800,4096,0,0,0,0,400,1100,0,0,0,0,0,0,0,0,71427);

DELETE FROM `creature_template_model` WHERE `CreatureID` IN (253745,256478,263338,263407,263450,264192,264193,265016,265018,265265,265271,265272,276773,276781,276806);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(253745,0,137912,1.5,1,71427),
(256478,0,144434,1.6,1,71427),
(263338,0,143675,1.0,1,71427),
(263407,0,143704,1.0,1,71427),
(263450,0,4124,1.5,1,71427),
(264192,0,144026,1.5,1,71427),
(264193,0,144027,1.5,1,71427),
(265016,0,144350,1.0,1,71427),
(265018,0,144353,1.0,1,71427),
(265265,0,12683,0.8,1,71427),
(265271,0,139672,1.4,1,71427),
(265272,0,139674,1.6,1,71427),
(276773,0,148722,1.0,1,71427),
(276781,0,148724,1.5,1,71427),
(276806,0,148736,1.0,1,71427);

-- server model sizes for displays that have no row yet: copied from another display of the same client model (CreatureDisplayInfo
-- ModelID), else 0.5 / 1.5. INSERT IGNORE keeps any row that is already there.
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 4124,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (161,165,372,380,447,557,604,643,644,647,666,776,780,781,782,783,784,785,801,802,855,868,869,903,1100,1164,1207,1222,1950,3202,3203,7339,9278,9280,9287,9509,9511,9558,10274,11416,15878,138618,138624,138625,138626,138631,142952,143452,143457,143458,143460,143461,143932,143933,145568,148905,148909);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 12683,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (4269,6884,8015,9560,10807,10808,10809,10810,12682,140703,140704,140705,144968);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 137912,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1455,1460,12051,121733,131608,140058,143134,143135,143148);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 139672,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1543,1681,1682,1700,1702,1705,1707,1708,1710,1714,1716,1717,1719,1721,1723,1726,1727,1728,1730,1733,1750,1914,1915,1916,1932,1937,1957,1980,1982,2034,2035,2053,2054,2055,2056,2057,2058,2068,2182,2183,2191,2196,2197,2198,2199,2200,2201,2202,2203,2205,2206,2207,2208,2209,2210,2211,2212,2213,2214,2215);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 139674,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060,2061,2062,2063,2064,2065,2066,2067,2192,2241,2242,2243,2244,2245,2246,2247,2248,2249,2250,2251,2252,2253,2254,2255,2256,2257,2258,2259,2260,2261,2262);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 143675,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (150,2160,2432,2725,7618,11905,11906,12350,12369,13343,13713,13715,116302,116303,116304,118618);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 143704,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (706,707,719,762,806,820,822,865,902,913,982,1006,1007,1082,1083,1990,2378,3200,3201,5510,8837,8838,8840,8842,8843,9276,9277,9492,10618,11908,11909,14315,14316,113705,128330,131880,136876,140708,140709,140710,140711,142704,143705,143707,148858,148859,148903);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 144026,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (137,414,519,546,547,559,569,570,571,646,828,829,987,1065,3639,3669,3670,10487,10626,10627,10628,10630,11730,11731,14708,127437,127438,127439,127440);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 144027,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (915,984,985,8782,8783,9534,10690,10698,10702,10723,10728,10731,10733,10750,10751,10752,10994,11423,16178,126758);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 144350,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (140148,140156,148230);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 144353,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (16064);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 144434,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060,2061,2062,2063,2064,2065,2066,2067,2192,2241,2242,2243,2244,2245,2246,2247,2248,2249,2250,2251,2252,2253,2254,2255,2256,2257,2258,2259,2260,2261,2262);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 148722,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (3004,6838,6841,6842,7845,9758,9793,11174,11178,14698,14705,15941,15942,16181,144028);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 148724,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1061,1693,7858,7864,9760,10006,10612,10613,10699,12818,12819,14692,14693,14700,14701,15958,15961,15962,16159,16174,16188,144025,144188,148451);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 148736,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (169,1126,4200,7029,7950,10905,10906,12817,14520,127122,127128,128897,129116,131450,144030,144642,147738);

DELETE FROM `creature_classic_level` WHERE `entry` IN (253745,256478,263338,263407,263450,264192,264193,265016,265018,265265,265271,265272,276773,276781,276806);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(253745,62,62),
(256478,61,61),
(263338,62,62),
(263407,61,61),
(263450,61,61),
(264192,61,61),
(264193,61,61),
(265016,61,61),
(265018,61,61),
(265265,62,62),
(265271,61,61),
(265272,61,61),
(276773,61,61),
(276781,62,62),
(276806,61,61);

DELETE FROM `creature_loot_template` WHERE `Entry` IN (256478,263338,265271,265272);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(256478,0,14047,20,0,1,0,1,2,'Druid of the Claw: Runecloth (INFERRED; live seen on Druid of the Claw)'),
(263338,0,14047,20,0,1,0,1,2,'Rotting Keeper: Runecloth (INFERRED; live seen on Druid of the Claw)'),
(265271,0,14047,20,0,1,0,1,2,'Blackthorne Sentinel: Runecloth (INFERRED; live seen on Druid of the Claw)'),
(265272,0,14047,20,0,1,0,1,2,'Blackthorne Ranger: Runecloth (INFERRED; live seen on Druid of the Claw)');

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (253745,256478,263338,263407,263450,264192,264193,265016,265018,265265,265271,265272,276773,276781,276806);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(253745,0,0,0,'',0,0,100,0,6000,9000,10000,14000,0,'',11,1286702,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Steelbark Ancient - Smash, ground slam round it (live cast, timer INFERRED)'),
(256478,0,0,0,'',0,0,100,0,3000,5000,20000,25000,0,'',11,1289610,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Druid of the Claw - Roar, attack speed up (live cast, timer INFERRED)'),
(263338,0,0,0,'',0,0,100,0,1000,2000,4000,6000,0,'',11,1289530,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Rotting Keeper - Wrath on its target (live cast, timer INFERRED)'),
(263338,0,1,0,'',0,0,100,0,5000,8000,15000,20000,0,'',11,1289531,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Rotting Keeper - Blooming Rot on a random enemy (live cast, timer INFERRED)'),
(263407,0,0,0,'',0,0,100,0,8000,12000,20000,25000,0,'',11,8715,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Spectral Mauler - Terrifying Howl, nearby enemies flee (live cast, timer INFERRED)'),
(263450,0,0,0,'',0,0,100,0,3000,6000,8000,12000,0,'',11,1293928,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Mistborn Ravager - Mistrot on its target (live cast, timer INFERRED)'),
(264192,0,0,0,'',2,0,100,0,0,50,20000,25000,0,'',11,1321907,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ghoul - Frenzy under 50% health (live cast, timer INFERRED)'),
(264193,0,0,0,'',0,0,100,0,1000,2000,4000,6000,0,'',11,1321922,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Banshee - Banshee Wail on its target (live cast, timer INFERRED)'),
(264193,0,1,0,'',0,0,100,0,5000,8000,15000,20000,0,'',11,1321914,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Banshee - Banshee Curse on a random enemy (live cast, timer INFERRED)'),
(264193,0,2,0,'',2,0,100,0,0,50,60000,60000,0,'',11,1321919,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Banshee - Anti-Magic Shell under 50% health (live cast, timer INFERRED)'),
(265016,0,0,0,'',0,0,100,0,4000,7000,10000,14000,0,'',11,9081,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Seeping Wretch - Shadow Bolt Volley (live cast, timer INFERRED)'),
(265018,0,0,0,'',0,0,100,0,5000,8000,10000,15000,0,'',11,1293940,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Sunless Atrocity - Ferocious Rush, knocks its target back (live cast, timer INFERRED)'),
(265265,0,0,0,'',0,0,100,0,4000,7000,10000,14000,0,'',11,1294601,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Howling Matriarch - Corrosive Breath at its target (live cast, timer INFERRED)'),
(265272,0,0,0,'',0,0,100,0,0,1000,3000,4000,0,'',11,1323246,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackthorne Ranger - Shoot its target (live cast, timer INFERRED)'),
(265272,0,1,0,'',0,0,100,0,5000,8000,10000,14000,0,'',11,21390,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Blackthorne Ranger - Multi-Shot (live cast, timer INFERRED)'),
(276781,0,0,0,'',0,0,100,0,6000,9000,12000,15000,0,'',11,1321938,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Abomination - Knockdown on its target (live cast, timer INFERRED)');

DELETE FROM `creature` WHERE `guid` BETWEEN 48182000 AND 48182199;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48182000,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5138.03,4495.42,1128.53,2.31,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, live */,
(48182001,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5051.27,4538.37,1127.57,3.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, live */,
(48182002,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5051.10,4655.15,1109.65,4.93,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, live */,
(48182003,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-4990.30,4574.00,1245.14,6.24,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, live */,
(48182004,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5111.95,4482.27,1128.99,5.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182005,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5053.25,4532.42,1128.48,0.25,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182006,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5051.66,4608.79,1305.67,1.56,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182007,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5042.60,4531.08,1128.69,2.87,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182008,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5003.94,4589.10,1126.35,4.18,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182009,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-4998.54,4547.70,1127.75,5.49,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182010,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-4998.13,4591.56,1127.94,0.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182011,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-4996.69,4498.81,1128.30,1.83,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182012,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-4995.56,4540.04,1128.03,3.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182013,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-4963.86,4130.42,1146.05,4.45,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, live */,
(48182014,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5113.17,4480.05,1129.10,1.86,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182015,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5058.95,4609.19,1144.96,3.17,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182016,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5055.66,4529.81,1128.88,4.48,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182017,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5055.15,4660.21,1102.21,5.79,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182018,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5044.85,4654.36,1122.38,0.82,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182019,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5042.19,4613.09,1188.96,2.13,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182020,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5040.56,4530.47,1128.78,3.44,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182021,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5003.52,4587.35,1126.27,4.75,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182022,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-4995.42,4502.10,1127.19,6.06,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182023,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-4993.44,4545.77,1128.03,1.09,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182024,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-4992.25,4539.51,1128.03,2.40,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, live */,
(48182025,263407,2981,0,0,'242,255',0,0,0,-1,0,0,-4813.24,4798.83,1089.81,0.41,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Spectral Mauler, live */,
(48182026,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-4910.93,4876.42,1183.67,3.42,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, live */,
(48182027,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-4908.59,4869.49,1182.42,4.73,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, live */,
(48182028,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-4833.17,4891.74,1158.03,6.04,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, live */,
(48182029,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-4830.10,4895.93,1158.44,1.07,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, live */,
(48182030,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-4753.11,4862.77,1130.87,2.38,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, live */,
(48182031,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-4747.51,4858.81,1118.05,3.69,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, live */,
(48182032,264192,2981,0,0,'242,255',0,0,0,-1,0,0,-5050.29,4400.62,1133.29,5.12,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Ghoul, live */,
(48182033,264192,2981,0,0,'242,255',0,0,0,-1,0,0,-5042.64,4404.83,1131.78,0.15,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Ghoul, live */,
(48182034,264192,2981,0,0,'242,255',0,0,0,-1,0,0,-4998.69,4360.37,1131.33,1.46,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Ghoul, live */,
(48182035,264192,2981,0,0,'242,255',0,0,0,-1,0,0,-4994.25,4365.02,1131.44,2.77,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Ghoul, live */,
(48182036,264193,2981,0,0,'242,255',0,0,0,-1,0,0,-5008.79,4348.83,1132.26,5.19,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Banshee, live */,
(48182037,264193,2981,0,0,'242,255',0,0,0,-1,0,0,-4988.75,4372.39,1131.42,0.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Banshee, live */,
(48182038,265016,2981,0,0,'242,255',0,0,0,-1,0,0,-4833.97,4886.54,1156.86,0.00,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Seeping Wretch, live */,
(48182039,265016,2981,0,0,'242,255',0,0,0,-1,0,0,-4809.21,4757.31,1098.88,1.31,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Seeping Wretch, live */,
(48182040,265018,2981,0,0,'242,255',0,0,0,-1,0,0,-4893.32,4867.23,1175.66,0.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Sunless Atrocity, live */,
(48182041,265018,2981,0,0,'242,255',0,0,0,-1,0,0,-4817.79,4803.76,1089.72,1.45,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Sunless Atrocity, live */,
(48182042,265018,2981,0,0,'242,255',0,0,0,-1,0,0,-4744.17,4835.05,1127.56,2.76,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Sunless Atrocity, live */,
(48182043,265265,2981,0,0,'242,255',0,0,0,-1,0,0,-4933.61,4126.81,1146.41,4.87,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Howling Matriarch, live */,
(48182044,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-4962.75,4131.95,1145.92,5.29,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, live */,
(48182045,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-4945.82,4124.84,1148.26,0.32,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, live */,
(48182046,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-4961.73,4149.44,1136.35,5.36,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, live */,
(48182047,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-4922.29,4102.75,1150.48,0.39,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, live */,
(48182048,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-4921.47,4108.16,1148.89,1.70,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, live */,
(48182049,276773,2981,0,0,'242,255',0,0,0,-1,0,0,-5046.64,4401.35,1132.78,0.31,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Crypt Fiend, live */,
(48182050,276773,2981,0,0,'242,255',0,0,0,-1,0,0,-4995.58,4362.79,1131.41,1.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Crypt Fiend, live */,
(48182051,276781,2981,0,0,'242,255',0,0,0,-1,0,0,-5047.26,4402.73,1132.62,0.87,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Abomination, live */,
(48182052,276806,2981,0,0,'242,255',0,0,0,-1,0,0,-5013.31,4253.29,1130.06,2.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Giant Infernal, live */,
(48182053,276806,2981,0,0,'242,255',0,0,0,-1,0,0,-5001.54,4257.26,1129.22,3.93,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Giant Infernal, live */,
(48182054,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-4930.00,4385.00,1140.40,0.94,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, guess: Anara approach (moonwell shore) */,
(48182055,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-4926.00,4387.00,1132.96,2.24,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Anara approach (moonwell shore) */,
(48182056,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-4933.00,4389.00,1133.51,3.54,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Anara approach (moonwell shore) */,
(48182057,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-4850.00,4250.00,1163.94,1.74,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, guess: Anara, east bank */,
(48182058,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-4846.00,4252.00,1165.11,3.04,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, guess: Anara, east bank */,
(48182059,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-4853.00,4254.00,1164.77,4.34,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Anara, east bank */,
(48182060,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5232.00,4377.00,1141.23,4.20,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, guess: Minderel grove, west */,
(48182061,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5231.00,4376.00,1141.16,5.50,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Minderel grove, west */,
(48182062,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5232.00,4377.00,1141.23,0.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Minderel grove, west */,
(48182063,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5150.00,4240.00,1144.80,5.02,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Minderel grove, east */,
(48182064,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5146.00,4242.00,1144.37,0.04,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Minderel grove, east */,
(48182065,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5153.00,4244.00,1143.40,1.34,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Minderel grove, east */,
(48182066,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5047.00,4925.00,1071.94,6.05,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Bandalar to the Council, east end */,
(48182067,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5043.00,4927.00,1071.24,1.07,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Bandalar to the Council, east end */,
(48182068,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5050.00,4929.00,1070.40,2.37,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Bandalar to the Council, east end */,
(48182069,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5062.00,4975.00,1054.02,5.90,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Council antechamber */,
(48182070,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5058.00,4977.00,1054.68,0.92,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Council antechamber */,
(48182071,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5065.00,4979.00,1051.21,2.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Council antechamber */,
(48182072,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5060.00,4971.00,1056.45,3.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: Council antechamber */,
(48182073,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5200.00,4700.00,1188.35,4.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, guess: south road from the centre */,
(48182074,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5196.00,4702.00,1187.71,5.82,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: south road from the centre */,
(48182075,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5300.00,4760.00,1197.82,3.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: south road, middle */,
(48182076,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5296.00,4762.00,1200.35,4.82,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: south road, middle */,
(48182077,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5303.00,4764.00,1198.51,6.12,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: south road, middle */,
(48182078,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5380.00,4850.00,1239.20,2.72,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, guess: south road, Stillwind turn */,
(48182079,263338,2981,0,0,'242,255',0,0,0,-1,0,0,-5376.00,4852.00,1233.69,4.02,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Rotting Keeper, guess: south road, Stillwind turn */,
(48182080,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-5235.00,4950.00,1215.46,4.17,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Stillwind camp, north */,
(48182081,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-5231.00,4952.00,1213.77,5.47,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Stillwind camp, north */,
(48182082,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-5238.00,4954.00,1216.96,0.49,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, guess: Stillwind camp, north */,
(48182083,265265,2981,0,0,'242,255',0,0,0,-1,0,0,-5233.00,4946.00,1222.77,1.79,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Howling Matriarch, guess: Stillwind camp, north */,
(48182084,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-5290.00,4880.00,1237.78,3.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, guess: Stillwind camp, south */,
(48182085,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-5286.00,4882.00,1238.50,4.92,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Stillwind camp, south */,
(48182086,265265,2981,0,0,'242,255',0,0,0,-1,0,0,-5293.00,4884.00,1244.89,6.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Howling Matriarch, guess: Stillwind camp, south */,
(48182087,265271,2981,0,0,'242,255',0,0,0,-1,0,0,-5360.00,5040.00,1254.38,2.92,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Sentinel, guess: Stillwind to Kathris */,
(48182088,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-5356.00,5042.00,1253.40,4.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Stillwind to Kathris */,
(48182089,265272,2981,0,0,'242,255',0,0,0,-1,0,0,-5363.00,5044.00,1254.49,5.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Blackthorne Ranger, guess: Stillwind to Kathris */,
(48182090,263407,2981,0,0,'242,255',0,0,0,-1,0,0,-5400.00,5090.00,1295.64,2.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Spectral Mauler, guess: Kathris haunt, gate */,
(48182091,264193,2981,0,0,'242,255',0,0,0,-1,0,0,-5396.00,5092.00,1299.80,3.82,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Banshee, guess: Kathris haunt, gate */,
(48182092,264192,2981,0,0,'242,255',0,0,0,-1,0,0,-5403.00,5094.00,1297.16,5.12,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Ghoul, guess: Kathris haunt, gate */,
(48182093,264192,2981,0,0,'242,255',0,0,0,-1,0,0,-5398.00,5086.00,1297.58,0.14,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Ghoul, guess: Kathris haunt, gate */,
(48182094,265016,2981,0,0,'242,255',0,0,0,-1,0,0,-5650.00,5100.00,1335.03,0.02,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Seeping Wretch, guess: Gharalis rise, upper */,
(48182095,265018,2981,0,0,'242,255',0,0,0,-1,0,0,-5646.00,5102.00,1335.03,1.32,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Sunless Atrocity, guess: Gharalis rise, upper */,
(48182096,265016,2981,0,0,'242,255',0,0,0,-1,0,0,-5653.00,5104.00,1335.03,2.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Seeping Wretch, guess: Gharalis rise, upper */,
(48182097,265018,2981,0,0,'242,255',0,0,0,-1,0,0,-5700.00,5190.00,1335.63,5.80,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Sunless Atrocity, guess: Gharalis rise, lower */,
(48182098,265018,2981,0,0,'242,255',0,0,0,-1,0,0,-5696.00,5192.00,1335.03,0.82,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Sunless Atrocity, guess: Gharalis rise, lower */,
(48182099,265016,2981,0,0,'242,255',0,0,0,-1,0,0,-5703.00,5194.00,1336.08,2.12,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Seeping Wretch, guess: Gharalis rise, lower */,
(48182100,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-5590.00,5320.00,1409.43,0.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, guess: Nythus slope */,
(48182101,263450,2981,0,0,'242,255',0,0,0,-1,0,0,-5586.00,5322.00,1408.12,1.92,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mistborn Ravager, guess: Nythus slope */,
(48182102,265016,2981,0,0,'242,255',0,0,0,-1,0,0,-5593.00,5324.00,1409.83,3.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Seeping Wretch, guess: Nythus slope */,
(48182103,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5660.00,5270.00,1365.52,6.20,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Wild King court, east */,
(48182104,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5656.00,5272.00,1364.57,1.22,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Wild King court, east */,
(48182105,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5663.00,5274.00,1365.27,2.52,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, guess: Wild King court, east */,
(48182106,265265,2981,0,0,'242,255',0,0,0,-1,0,0,-5658.00,5266.00,1373.75,3.82,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Howling Matriarch, guess: Wild King court, east */,
(48182107,253745,2981,0,0,'242,255',0,0,0,-1,0,0,-5720.00,5270.00,1360.50,5.60,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Steelbark Ancient, guess: Wild King court, west */,
(48182108,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5716.00,5272.00,1362.55,0.62,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Wild King court, west */,
(48182109,256478,2981,0,0,'242,255',0,0,0,-1,0,0,-5723.00,5274.00,1357.90,1.92,7200,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Druid of the Claw, guess: Wild King court, west */;
