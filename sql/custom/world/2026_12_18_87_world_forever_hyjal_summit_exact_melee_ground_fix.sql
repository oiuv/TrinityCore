-- Hyjal Summit follow-up to world 2026_12_18_85/86 (dev test 20 Dec: 40 passed, 2 failed).
-- 1. Ground effects: Rain of Arrows (template 48181913) and Shadow Vent (48181914) no longer use the template's add-aura action;
--    their script classic_at_hyjal_fight_ground puts the aura on and takes it off itself (overlapping vents share one aura,
--    so leaving one of two no longer strips it), and logs each step to Server.log "[raids]".
-- 2. Melee as an exact per-hit range (creature_classic_melee), the same table vanilla creatures use, so neither the damage
--    multiplier nor the content tuning's expected-stat mod can push it off. The dev test measured Basaltus ~9,000 (live 8,443) and
--    the Ranger ~3,900 (live 3,350) through the old multipliers. Ranges: wowsims EV-0287 full-attack-power min/max (MIT, see
--    NOTICE.md) for Ancient of Decay (3.0 s swing), Basaltus, Bandalar; else the EG Link 71427 mid swing x 1.10 (INFERRED,
--    see 2026_12_18_86) +-3.6% (EV-0287's full-AP spread). Crits and crushing blows come on top as usual. Safe to run again.
DELETE FROM `areatrigger_template_actions` WHERE `AreaTriggerId` IN (48181913,48181914) AND `IsCustom` = 1;
DELETE FROM `creature_classic_melee` WHERE `entry` IN (250076,250080,249790,250070,250081,261790,249823,253745,256478,270764,270765,263338,263407,263450,264192,264193,265016,265018,265265,265271,270731,265272,276773,276781,276806);
INSERT INTO `creature_classic_melee` (`entry`,`dmg_min`,`dmg_max`,`attack_ms`,`ranged_attack_ms`) VALUES
(250076,7431,7993,3000,0) /* Ancient of Decay: EV-0287 full-AP min/max */,
(250080,8127,8744,0,0) /* Basaltus: EV-0287 full-AP min/max */,
(249790,5414,5829,0,0) /* Bandalar: EV-0287 full-AP min/max */,
(250070,5120,5503,0,0) /* Old Gloomlurker: EG Link mid 4828.5 x 1.10 = 5311 +-3.6% */,
(250081,4232,4548,0,0) /* Vaelorian: EG Link mid 3990.5 x 1.10 = 4390 +-3.6% */,
(261790,3103,3335,0,0) /* Astraea: EG Link mid 2926.5 x 1.10 = 3219 +-3.6% */,
(249823,1461,1570,0,0) /* Treant: EG Link mid 1377.5 x 1.10 = 1515 +-3.6% */,
(253745,2733,2937,0,0) /* Steelbark Ancient: EG Link mid 2577.5 x 1.10 = 2835 +-3.6% */,
(256478,2207,2372,0,0) /* Druid of the Claw: EG Link mid 2081.5 x 1.10 = 2290 +-3.6% */,
(270764,2207,2372,0,0) /* Druid of the Talon (Minderel event, Druid of the Claw numbers): EG Link mid 2081.5 x 1.10 = 2290 +-3.6% */,
(270765,2207,2372,0,0) /* Druid of the Claw (Minderel event): EG Link mid 2081.5 x 1.10 = 2290 +-3.6% */,
(263338,2279,2450,0,0) /* Rotting Keeper: EG Link mid 2149.5 x 1.10 = 2364 +-3.6% */,
(263407,2016,2167,0,0) /* Spectral Mauler: EG Link mid 1901.5 x 1.10 = 2092 +-3.6% */,
(263450,1939,2084,0,0) /* Mistborn Ravager: EG Link mid 1828.5 x 1.10 = 2011 +-3.6% */,
(264192,472,507,0,0) /* Ghoul: EG Link mid 445 x 1.10 = 490 +-3.6% */,
(264193,1144,1230,0,0) /* Banshee: EG Link mid 1079 x 1.10 = 1187 +-3.6% */,
(265016,1921,2065,0,0) /* Seeping Wretch: EG Link mid 1812 x 1.10 = 1993 +-3.6% */,
(265018,2421,2602,0,0) /* Sunless Atrocity: EG Link mid 2283.5 x 1.10 = 2512 +-3.6% */,
(265265,2388,2566,0,0) /* Howling Matriarch: EG Link mid 2252 x 1.10 = 2477 +-3.6% */,
(265271,3564,3830,0,0) /* Blackthorne Sentinel: EG Link mid 3361 x 1.10 = 3697 +-3.6% */,
(270731,3564,3830,0,0) /* Blackthorne Sentinel (Minderel event): EG Link mid 3361 x 1.10 = 3697 +-3.6% */,
(265272,3230,3471,0,0) /* Blackthorne Ranger: EG Link mid 3046 x 1.10 = 3351 +-3.6% */,
(276773,689,740,0,0) /* Crypt Fiend: EG Link mid 649.5 x 1.10 = 714 +-3.6% */,
(276781,2542,2732,0,0) /* Abomination: EG Link mid 2397 x 1.10 = 2637 +-3.6% */,
(276806,1468,1577,0,0) /* Giant Infernal: EG Link mid 1384 x 1.10 = 1522 +-3.6% */;
