-- Hyjal Summit (raid 2981): best-guess boss fights (Karrz 16 Dec "make the raids to your best guess"). Scripts in
-- classic_instance_forever_raids.cpp; every guess is listed in RAID-GUESSES-1216.md.
-- 1. Council of Thorns (3347): the four live members replace the three stand-ins 8387011-8387013. Elder Sendariel 250082,
--    Lady Starsong 250083, Baelin Ashleaf 250084 (the fourth druid) and Mave Whisperwind 250085: names, titles, displays,
--    CreatureDifficultyID, health modifier 525 (2,500,575 hp each at 63, one shared pool) and the spots where players fought
--    them come from EG Link 71427 (data from Efficient Games, https://efficient.games, licensed under CC BY 4.0). Forever
--    health path (no creature_classic_stats row), like the portal guards. Melee: the stand-in's value. Loot: Sendariel
--    carries the council's list (LootID 8387011). Baelin's bear and cat shapes need creature rows (263143 / 263142).
-- 2. Sylvestris Dusksong 257638 and Stormwraith: Stormwraith takes its live id 250071 (stand-in 8387004 renumbered); both
--    take live's displays, CreatureDifficultyID and health modifier 594 (EG Link) on the Forever health path; one C++ script
--    runs both (their stand-in spells are removed).
-- 3. The Wild King (stand-in 8387015, live id unknown): C++ script; creature rows for his form shapes, the Wild Spirits of
--    Convoke the Spirits (256654) and the Silken Tomb web (256746). His health is left as it is.
-- 4. Adds the raid had none of: Bandalar's Force of Nature Treants (249823, 7 at 20.3 s then every 60.7 s, DBM) and Old
--    Gloomlurker's Mist-Forgotten Horrors (257495, at 30.3 s then every 43.5 s, DBM; Writhing Agony 1271867 on the raid every
--    2 s until it dies). Live rows from EG Link with live's 10 Dec health cuts (Treants -20%, Horrors -25%).
-- 5. Area triggers for Hurricane (1289129 -> 42252), Rain of Arrows (1272594 -> 40884) and Assimilation (1269525 -> 40678):
--    the client has the spells but no server shape; spheres that put the spell's damage aura on enemies inside.
-- 6. Boss spots moved to where live players fight them (EG Link combat log positions; z from the 2981 navmesh): Bandalar,
--    Old Gloomlurker, Time-Lost Battalion, Ancient of Decay.
-- INFERRED: everything about timers, shapes, radii, displays of shapes and adds, add health without live data. Creature guids
-- 48182200-48182209. Safe to run again.

-- 1. council: stand-in spawns out, live members in
DELETE FROM `creature` WHERE `guid` IN (48181011,48181012,48181013) AND `id` IN (8387011,8387012,8387013);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (8387011,8387012,8387013);
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` IN (8387011,8387012,8387013);

DELETE FROM `creature_template` WHERE `entry` IN (249823,250082,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(249823,0,0,'Treant',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(250082,0,0,'Elder Sendariel',NULL,'Druid of Thorns',NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,1,'classic_boss_hyjal_council_of_thorns',NULL,71427),
(250083,0,0,'Lady Starsong',NULL,'Augur of Thorns',NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,1,'classic_boss_hyjal_council_of_thorns',NULL,71427),
(250084,0,0,'Baelin Ashleaf',NULL,'Naturalist of Thorns',NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,1,'classic_boss_hyjal_council_of_thorns',NULL,71427),
(250085,0,0,'Mave Whisperwind',NULL,'Priestess of Thorns',NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,1,'classic_boss_hyjal_council_of_thorns',NULL,71427),
(256409,0,0,'The Wild King',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(256411,0,0,'The Wild King',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(256412,0,0,'The Wild King',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(256466,0,0,'The Wild King',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(256654,0,0,'Wild Spirit',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,0,'classic_npc_hyjal_wild_spirit',NULL,71427),
(256746,0,0,'Silken Tomb',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,0,'classic_npc_hyjal_silken_tomb_web',NULL,71427),
(257495,0,0,'Mist-Forgotten Horror',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(263142,0,0,'Baelin Ashleaf',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(263143,0,0,'Baelin Ashleaf',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427),
(275929,0,0,'Treant',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71427);

DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (249823,250082,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(249823,0,0,0,6773,0,5.25,1,1,14.87,329412,0,67108992,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Treant: live (EG Link 71427) with the live 10 Dec health cut x0.8 */,
(250082,0,0,0,6773,0,525.0,1,1,38.12,329675,136314988,128,0,8387011,0,0,100000,150000,0,0,0,0,0,0,0,0,71427) /* Elder Sendariel: live (EG Link 71427): name, title, display, health modifier; melee = the old stand-in value */,
(250083,0,0,0,6773,0,525.0,1,1,35.39,329676,136314988,128,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Lady Starsong: live (EG Link 71427): name, title, display, health modifier; melee = the old stand-in value */,
(250084,0,0,0,6773,0,525.0,1,1,38.12,329677,136314988,128,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Baelin Ashleaf: live (EG Link 71427): name, title, display, health modifier; melee = the old stand-in value */,
(250085,0,0,0,6773,0,525.0,1,1,38.12,329678,136314988,128,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Mave Whisperwind: live (EG Link 71427): name, title, display, health modifier; melee = the old stand-in value */,
(256409,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* The Wild King: Dread Raven Form 1268774 shape (display INFERRED) */,
(256411,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* The Wild King: Spider Form 1268815 shape (display INFERRED) */,
(256412,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* The Wild King: Thunder Lizard Form 1268826 shape (display INFERRED) */,
(256466,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* The Wild King: Wild Form 1269150 shape (display INFERRED: a horror) */,
(256654,0,0,0,6773,0,3.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Wild Spirit: Convoke the Spirits add (display, health INFERRED; melee none) */,
(256746,0,0,0,6773,0,2.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Silken Tomb: Silken Tomb web (display as the Barrow web 264331, health INFERRED) */,
(257495,0,0,0,6773,0,9.68,1,1,8.0,340569,136314984,128,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Mist-Forgotten Horror: live (EG Link 71427) with the live 10 Dec health cut x0.75 */,
(263142,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Baelin Ashleaf: Dire Cat Form 1289136 shape (display INFERRED: a large cat) */,
(263143,0,0,0,6773,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Baelin Ashleaf: Dire Bear Form 1289137 shape (display INFERRED: a dire bear) */,
(275929,0,0,0,6773,0,5.25,1,1,14.87,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71427) /* Treant: Council Force of Nature Treant (display, health and melee as the live Bandalar Treant 249823, INFERRED) */;

DELETE FROM `creature_template_model` WHERE `CreatureID` IN (249823,250082,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(249823,0,136080,1.2,1,71427),
(250082,0,136168,1.7,1,71427),
(250083,0,136169,1.7,1,71427),
(250084,0,136171,1.75,1,71427),
(250085,0,136170,1.6,1,71427),
(256409,0,6435,2.0,1,71427),
(256411,0,2433,2.5,1,71427),
(256412,0,10891,1.5,1,71427),
(256466,0,9786,2.0,1,71427),
(256654,0,10045,1.5,1,71427),
(256746,0,16213,1.0,1,71427),
(257495,0,140156,1.0,1,71427),
(263142,0,892,1.5,1,71427),
(263143,0,2281,1.5,1,71427),
(275929,0,136080,1.2,1,71427);

UPDATE `creature_template_model` SET `CreatureDisplayID` = 140306, `DisplayScale` = 2.0 WHERE `CreatureID` = 257638 AND `Idx` = 0; -- live (EG Link)
UPDATE `creature_template_model` SET `CreatureDisplayID` = 140324, `DisplayScale` = 1.0 WHERE `CreatureID` = 8387004 AND `Idx` = 0; -- live (EG Link)
UPDATE `creature_template_model` SET `CreatureDisplayID` = 140324, `DisplayScale` = 1.0 WHERE `CreatureID` = 250071 AND `Idx` = 0; -- live (EG Link), when run again

-- server model sizes for displays that may have no row: copied from another display of the same client model, else 0.5 / 1.5
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 892,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (140639,140640,140641,140642,140643,140644,147399);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 2281,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (140677,140678,140682,140684,142450,144388,148717);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 2433,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (30,283,368,418,513,538,539,545,659,711,768,955,957,958,959,963,1087,1088,1089,1090,1157,1160,1873,2536,2537,2538,2539,2540,2541,4456,8271,9755,9756,9829,9910,9929,9997,13111,14853,14950,14952,15072,15136,15937,15938,15939,118566,123347,123348,126207,126401,126786,138614,138615,138629,138641,142493,144598,144791,148904);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 6435,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (176,302,1261,1287,1295,1296,1297,1300,1361,1439,1440,1441,1442,1443,1444,1445,1446,1447,1448,1449,1450,1469,1470,1471,1472,1473,1474,1477,1480,1481,1482,1483,1495,1496,1497,1498,1520,1521,1522,1523,1526,1544,1546,1571,1612,1614,1615,1640,1658,1691,1692,1697,1743,1745,1768,1815,1840,1842,1853,1855);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 9786,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (7550,7555,7846,7869,8055,9783,9784,9785,9787,9788,9789,9790,11078,11369,11398,11400,11401,11402,11403,11404,11405,14391,14699,16916,119783,144034,147444);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 10045,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1824,1825,6148,6197,8175,12432,12769,125159,126244,138338,140473,145653,146538);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 10891,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (479,3210,3211,3212,6756,6757,10889,10890,10892,10893,10894,12589,119362,137098);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (16213,0.5,1.5,0,71427);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (136080,0.5,1.5,0,71427);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136168,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060,2061,2062,2063,2064,2065,2066,2067,2192,2241,2242,2243,2244,2245,2246,2247,2248,2249,2250,2251,2252,2253,2254,2255,2256,2257,2258,2259,2260,2261,2262);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136169,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1543,1681,1682,1700,1702,1705,1707,1708,1710,1714,1716,1717,1719,1721,1723,1726,1727,1728,1730,1733,1750,1914,1915,1916,1932,1937,1957,1980,1982,2034,2035,2053,2054,2055,2056,2057,2058,2068,2182,2183,2191,2196,2197,2198,2199,2200,2201,2202,2203,2205,2206,2207,2208,2209,2210,2211,2212,2213,2214,2215);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136170,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1543,1681,1682,1700,1702,1705,1707,1708,1710,1714,1716,1717,1719,1721,1723,1726,1727,1728,1730,1733,1750,1914,1915,1916,1932,1937,1957,1980,1982,2034,2035,2053,2054,2055,2056,2057,2058,2068,2182,2183,2191,2196,2197,2198,2199,2200,2201,2202,2203,2205,2206,2207,2208,2209,2210,2211,2212,2213,2214,2215);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 136171,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060,2061,2062,2063,2064,2065,2066,2067,2192,2241,2242,2243,2244,2245,2246,2247,2248,2249,2250,2251,2252,2253,2254,2255,2256,2257,2258,2259,2260,2261,2262);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) SELECT 140156,IFNULL(MAX(`BoundingRadius`),0.5),IFNULL(MAX(`CombatReach`),1.5),0,71427 FROM `creature_model_info` WHERE `DisplayID` IN (140148,144350,148230);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (140306,0.5,1.5,0,71427);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (140324,0.5,1.5,0,71427);

DELETE FROM `creature_classic_level` WHERE `entry` IN (249823,250082,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(249823,60,60),
(250082,63,63),
(250083,63,63),
(250084,63,63),
(250085,63,63),
(256409,63,63),
(256411,63,63),
(256412,63,63),
(256466,63,63),
(256654,62,62),
(256746,62,62),
(257495,60,60),
(263142,63,63),
(263143,63,63),
(275929,60,60);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (249823,250082,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (249823,250082,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (249823,250083,250084,250085,256409,256411,256412,256466,256654,256746,257495,263142,263143,275929);

DELETE FROM `creature` WHERE `guid` BETWEEN 48182200 AND 48182209;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48182200,250082,2981,0,0,'242,255',0,0,0,-1,0,0,-5049.21,5024.20,1042.28,4.7017,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Elder Sendariel, Council of Thorns (live spot, EG Link) */,
(48182201,250083,2981,0,0,'242,255',0,0,0,-1,0,0,-5063.71,5030.84,1042.28,4.8804,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Lady Starsong, Council of Thorns (live spot, EG Link) */,
(48182202,250084,2981,0,0,'242,255',0,0,0,-1,0,0,-5051.65,5037.15,1042.24,4.7313,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Baelin Ashleaf, Council of Thorns (live spot, EG Link) */,
(48182203,250085,2981,0,0,'242,255',0,0,0,-1,0,0,-5036.55,5031.14,1042.28,4.5481,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427) /* Mave Whisperwind, Council of Thorns (live spot, EG Link) */;

-- 2. Sylvestris and Stormwraith
DELETE FROM `creature_template` WHERE `entry` = 250071 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387004) AS `s`);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 250071 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387004) AS `s`);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 250071 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387004) AS `s`);
DELETE FROM `creature_classic_level` WHERE `entry` = 250071 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387004) AS `s`);
DELETE FROM `creature_classic_stats` WHERE `entry` = 250071 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387004) AS `s`);
DELETE FROM `creature_loot_template` WHERE `Entry` = 250071 AND EXISTS (SELECT 1 FROM (SELECT `entry` FROM `creature_template` WHERE `entry` = 8387004) AS `s`);
UPDATE `creature_template` SET `entry` = 250071 WHERE `entry` = 8387004;
UPDATE `creature_template_difficulty` SET `Entry` = 250071 WHERE `Entry` = 8387004;
UPDATE `creature_template_model` SET `CreatureID` = 250071 WHERE `CreatureID` = 8387004;
UPDATE `creature_classic_level` SET `entry` = 250071 WHERE `entry` = 8387004;
UPDATE `creature_classic_stats` SET `entry` = 250071 WHERE `entry` = 8387004;
UPDATE `creature_loot_template` SET `Entry` = 250071 WHERE `Entry` = 8387004;
UPDATE `creature` SET `id` = 250071 WHERE `id` = 8387004 AND `guid` = 48181004;
UPDATE `conditions` SET `ConditionValue2` = 250071 WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1272446 AND `ConditionTypeOrReference` = 31 AND `ConditionValue2` = 8387004;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (257638,8387004,250071);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (257638,250071); -- Forever health path
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_hyjal_sylvestris_stormwraith' WHERE `entry` IN (257638,250071);
UPDATE `creature_template_difficulty` SET `ContentTuningID` = 6773, `HealthModifier` = 594.0, `DamageModifier` = 43.56, `CreatureDifficultyID` = 340714, `TypeFlags` = 136314988 WHERE `Entry` = 257638 AND `DifficultyID` = 0; -- Sylvestris Dusksong: live health modifier (EG Link), melee = the old value
UPDATE `creature_template_difficulty` SET `ContentTuningID` = 6773, `HealthModifier` = 594.0, `DamageModifier` = 38.12, `CreatureDifficultyID` = 329664, `TypeFlags` = 136314988 WHERE `Entry` = 250071 AND `DifficultyID` = 0; -- Stormwraith: live health modifier (EG Link), melee = the old value

-- 3. The Wild King: C++ script instead of his stand-in spells
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387015;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_hyjal_wild_king' WHERE `entry` = 8387015;

-- 4. Bandalar's Treants and Old Gloomlurker's Horrors (timers DBM-Raids-Forever; the summon spells use SummonProperties 64,
--    which our client data has no row for, so the bosses summon them directly; they leave 5 s after the fight)
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (249790,250070) AND `id` IN (30,31);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(249790,0,30,0,'',0,0,100,0,20300,20300,60700,60700,0,'',12,249823,4,5000,0,4,7,0,'',5,0,0,0,0,'',0,0,0,0,'Bandalar - Force of Nature: 7 Treants at a random player (DBM timers; count from DBM)'),
(250070,0,30,0,'',0,0,100,0,30300,30300,43400,43400,0,'',12,257495,4,5000,0,4,1,0,'',5,0,0,0,0,'',0,0,0,0,'Old Gloomlurker - Beseech the Mists: a Mist-Forgotten Horror near a random player (DBM timers)');
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(257495,0,0,0,'',0,0,100,0,2000,2000,2000,2000,0,'',11,1271867,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mist-Forgotten Horror - Writhing Agony on the raid every 2 s (client 1271866 period)');

-- 5. area triggers (template ids 48181910-48181912; ADDAURA on enemies inside, taken off when they leave)
DELETE FROM `areatrigger_template` WHERE `Id` IN (48181910,48181911,48181912) AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(48181910, 1, 0, 0, 0, 0),
(48181911, 1, 0, 0, 0, 0),
(48181912, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_template_actions` WHERE `AreaTriggerId` IN (48181910,48181911,48181912) AND `IsCustom` = 1;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`, `IsCustom`, `ActionType`, `ActionParam`, `TargetType`) VALUES
(48181910, 1, 1, 1289130, 2),
(48181911, 1, 1, 1272606, 2),
(48181912, 1, 1, 1269532, 2);
DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (42252,40884,40678) AND `IsCustom` = 0;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`,
`ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `PositionalSoundKitId`,
`TimeToTargetScale`, `Speed`, `SpeedIsTime`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`,
`ShapeData5`, `ShapeData6`, `ShapeData7`, `Roll`, `Pitch`, `Yaw`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`,
`VerifiedBuild`) VALUES
(42252, 0, 48181910, 1, 0, 0, 0, 0, 0, -1, -1, 0, NULL, 0, 0, 0, 0, 0, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0) /* Hurricane 1289129: 45 nature every 2 s and -50% speed, 8 yd INFERRED */,
(40884, 0, 48181911, 1, 0, 0, 0, 0, 0, -1, -1, 0, NULL, 0, 0, 0, 0, 0, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0) /* Rain of Arrows 1272594, 6 yd INFERRED */,
(40678, 0, 48181912, 1, 0, 0, 0, 0, 0, -1, -1, 0, NULL, 0, 0, 0, 0, 0, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0) /* Assimilation 1269525: drains health to the Wild King, 6 yd INFERRED */;

-- 6. boss spots (live fight spots, EG Link combat logs; z from the navmesh)
UPDATE `creature` SET `position_x` = -5051.61, `position_y` = 4860.15, `position_z` = 1086.75 WHERE `guid` = 48181000 AND `id` = 249790; -- Bandalar
UPDATE `creature` SET `position_x` = -4740.00, `position_y` = 4670.00, `position_z` = 1068.16 WHERE `guid` = 48181001 AND `id` = 250070; -- Old Gloomlurker
UPDATE `creature` SET `position_x` = -5049.10, `position_y` = 4180.00, `position_z` = 1144.82 WHERE `guid` = 48181002 AND `id` = 263564; -- Time-Lost Battalion
UPDATE `creature` SET `position_x` = -5052.15, `position_y` = 4459.62, `position_z` = 1126.69 WHERE `guid` = 48181008 AND `id` = 250076; -- Ancient of Decay
