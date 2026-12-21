-- Hyjal Summit melee from before-armor live swings. wowsims/forever (MIT, see NOTICE.md) docs/evidence EV-0287 and EV-0294
-- show that Warcraft Logs' unmitigatedAmount and EG Link's creature melee (data from Efficient Games, https://efficient.games,
-- CC BY 4.0) are swings BEFORE armor. World 2026_12_13_89 and 2026_12_17_80 treated EG Link hits as after armor (/ 0.574
-- for elites, / 1.116 for normal mobs) and then cut them x 0.75 for live's 10 Dec raid melee cut. EG Link's 71427 logs were
-- taken 15-19 Dec, after that cut (Basaltus 6623-8729 = the post-cut Warcraft Logs range in EV-0287), so neither step
-- belongs. New values: our swing = the live full-attack-power median before armor.
-- 1. Bosses (vanilla stat path; our swing = damage_multiplier x 127.722 at 63, unit class 1):
--    EV-0287 post-cut medians at full attack power: Ancient of Decay 7,713 (3.0 s swing), Basaltus 8,443, Bandalar 5,644.
--    Old Gloomlurker, Vaelorian, Astraea: EG Link 71427 mid swing x 1.10 (INFERRED: EV-0287's full-AP median is 1.10 x the EG
--    Link mid on the three bosses that have both; the logs' low ends are demoralized swings). Other bosses have no live
--    swings and keep their values.
-- 2. Trash (Forever path; DamageModifier x 120.906 / 123.205 / 125.504 / 127.722 at level 60-63): EG Link 71427 mid x 1.10.
--    Elites fall to 0.84 of the old value; the normal Blackthorne Sentinel rises (its old value had the / 1.116 step).
-- Safe to run again (absolute values).
UPDATE `creature_classic_stats` SET `damage_multiplier` = 60.39 WHERE `entry` = 250076; -- Ancient of Decay: 7713 (EV-0287), was 49.0
UPDATE `creature_template` SET `BaseAttackTime` = 3000 WHERE `entry` = 250076; -- Ancient of Decay: 3.0 s swing (EV-0287), was 2.0 s
UPDATE `creature_classic_stats` SET `damage_multiplier` = 66.10 WHERE `entry` = 250080; -- Basaltus: 8443 (EV-0287), was 46.28
UPDATE `creature_classic_stats` SET `damage_multiplier` = 44.19 WHERE `entry` = 249790; -- Bandalar: 5644 (EV-0287), was 46.28
UPDATE `creature_classic_stats` SET `damage_multiplier` = 41.59 WHERE `entry` = 250070; -- Old Gloomlurker: EG mid 4828.5 x 1.10, was 46.28
UPDATE `creature_classic_stats` SET `damage_multiplier` = 34.37 WHERE `entry` = 250081; -- Vaelorian: EG mid 3990.5 x 1.10, was 46.28
UPDATE `creature_classic_stats` SET `damage_multiplier` = 25.20 WHERE `entry` = 261790; -- Astraea: EG mid 2926.5 x 1.10, was 46.28
UPDATE `creature_template_difficulty` SET `DamageModifier` = 12.53 WHERE `DifficultyID` = 0 AND `Entry` = 249823; -- Treant L60, mid 1377.5, was 14.87
UPDATE `creature_template_difficulty` SET `DamageModifier` = 22.59 WHERE `DifficultyID` = 0 AND `Entry` = 253745; -- Steelbark Ancient L62, mid 2577.5, was 26.84
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.58 WHERE `DifficultyID` = 0 AND `Entry` IN (256478,270764,270765); -- Druid of the Claw L61 (+ Minderel event copies), mid 2081.5, was 22.08
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.84 WHERE `DifficultyID` = 0 AND `Entry` = 263338; -- Rotting Keeper L62, mid 2149.5, was 22.38
UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.98 WHERE `DifficultyID` = 0 AND `Entry` = 263407; -- Spectral Mauler L61, mid 1901.5, was 20.17
UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.33 WHERE `DifficultyID` = 0 AND `Entry` = 263450; -- Mistborn Ravager L61, mid 1828.5, was 19.39
UPDATE `creature_template_difficulty` SET `DamageModifier` = 3.97 WHERE `DifficultyID` = 0 AND `Entry` = 264192; -- Ghoul L61, mid 445, was 4.72
UPDATE `creature_template_difficulty` SET `DamageModifier` = 9.63 WHERE `DifficultyID` = 0 AND `Entry` = 264193; -- Banshee L61, mid 1079, was 11.44
UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.18 WHERE `DifficultyID` = 0 AND `Entry` = 265016; -- Seeping Wretch L61, mid 1812, was 19.22
UPDATE `creature_template_difficulty` SET `DamageModifier` = 20.39 WHERE `DifficultyID` = 0 AND `Entry` = 265018; -- Sunless Atrocity L61, mid 2283.5, was 24.22
UPDATE `creature_template_difficulty` SET `DamageModifier` = 19.74 WHERE `DifficultyID` = 0 AND `Entry` = 265265; -- Howling Matriarch L62, mid 2252, was 23.45
UPDATE `creature_template_difficulty` SET `DamageModifier` = 30.01 WHERE `DifficultyID` = 0 AND `Entry` IN (265271,270731); -- Blackthorne Sentinel L61 normal (+ Minderel event copy), mid 3361, was 18.33
UPDATE `creature_template_difficulty` SET `DamageModifier` = 27.20 WHERE `DifficultyID` = 0 AND `Entry` = 265272; -- Blackthorne Ranger L61, mid 3046, was 32.3
UPDATE `creature_template_difficulty` SET `DamageModifier` = 5.80 WHERE `DifficultyID` = 0 AND `Entry` = 276773; -- Crypt Fiend L61, mid 649.5, was 6.89
UPDATE `creature_template_difficulty` SET `DamageModifier` = 21.01 WHERE `DifficultyID` = 0 AND `Entry` = 276781; -- Abomination L62, mid 2397, was 24.96
UPDATE `creature_template_difficulty` SET `DamageModifier` = 12.36 WHERE `DifficultyID` = 0 AND `Entry` = 276806; -- Giant Infernal L61, mid 1384, was 14.68
