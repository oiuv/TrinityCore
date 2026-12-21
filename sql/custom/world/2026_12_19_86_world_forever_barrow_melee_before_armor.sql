-- Barrow Deeps melee from before-armor live swings (same rework as the Hyjal Summit file world 2026_12_18_86). wowsims/forever
-- (MIT, see NOTICE.md) docs/evidence EV-0287 / EV-0294 show that EG Link's creature melee (data from Efficient Games,
-- https://efficient.games, CC BY 4.0) is the swing BEFORE armor, so world 2026_12_13_89's / 0.574 (elites) and / 1.116 (normal
-- mobs) steps were wrong. EG Link's 71427 logs (15-19 Dec) are after live's 10 Dec raid melee cut; its 71346 logs are before it.
-- Our swing = live full-attack-power swing before armor = EG Link mid x 1.10 (INFERRED from EV-0287, as in the Hyjal file):
-- 1. Bosses (vanilla stat path; damage_multiplier x 127.722 for unit class 1, x 118.782 for class 2 at 63):
--    71427 swings: Chillhowl 2277-2984, Well of Sorrow 2601-2781, Elder Tangleclaw 2271-2997, Amethrax 2522-3326,
--    Broodweaver Arrax 2522-3327. Umbrinoth: wowsims EV-0317 swing 5,954 before armor (full attack power).
--    Ravus, Darlissa, Del'lynar Songwood, Sonya Darkhallow have no live swings; they had Chillhowl's ratio, so they get his new
--    ratio too (x 0.757, INFERRED). Khalith does no melee (by design, world 2026_12_14_84).
-- 2. Trash (Forever path; DamageModifier x 120.906 / 123.205 / 125.504 / 127.722 at level 60-63): 71427 mid x 1.10 where 71427
--    has swings; else the 71346 mid (before the cut) x 1.10 x 0.75.
-- Safe to run again (absolute values).
UPDATE `creature_classic_stats` SET `damage_multiplier` = 22.66 WHERE `entry` = 259867; -- Chillhowl: 71427 mid 2630.5 x 1.10, was 29.94
UPDATE `creature_classic_stats` SET `damage_multiplier` = 24.92 WHERE `entry` = 259866; -- Well of Sorrow: 71427 mid 2691 x 1.10, was 27.22
UPDATE `creature_classic_stats` SET `damage_multiplier` = 24.39 WHERE `entry` = 259904; -- Elder Tangleclaw: 71427 mid 2634 x 1.10, was 32.67
UPDATE `creature_classic_stats` SET `damage_multiplier` = 25.18 WHERE `entry` = 259907; -- Amethrax: 71427 mid 2924 x 1.10, was 32.67
UPDATE `creature_classic_stats` SET `damage_multiplier` = 25.19 WHERE `entry` = 271308; -- Broodweaver Arrax: 71427 mid 2924.5 x 1.10, was 29.95
UPDATE `creature_classic_stats` SET `damage_multiplier` = 46.62 WHERE `entry` = 259913; -- Umbrinoth: 5954 (wowsims EV-0317), was 40
UPDATE `creature_classic_stats` SET `damage_multiplier` = 20.6 WHERE `entry` = 259905; -- Ravus: 27.22 x 0.7567 (Chillhowl's new ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 16.48 WHERE `entry` = 259906; -- Darlissa: 21.78 x 0.7567 (Chillhowl's new ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 26.78 WHERE `entry` = 259911; -- Del''lynar Songwood: 35.39 x 0.7567 (Chillhowl's new ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 28.85 WHERE `entry` = 259912; -- Sonya Darkhallow: 38.12 x 0.7567 (Chillhowl's new ratio, INFERRED)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 10.58 WHERE `DifficultyID` = 0 AND `Entry` = 260151; -- Hoarfrost Revenant L61, 71346 mid 1580 x 1.10 x 0.75 (84 hits), was 16.75
UPDATE `creature_template_difficulty` SET `DamageModifier` = 7.87 WHERE `DifficultyID` = 0 AND `Entry` = 260152; -- Frost Elemental L61, 71427 mid 882 x 1.10 (428 hits), was 10.42
UPDATE `creature_template_difficulty` SET `DamageModifier` = 22.16 WHERE `DifficultyID` = 0 AND `Entry` = 260154; -- Frost Giant L62, 71427 mid 2528.5 x 1.10 (10 hits), was 29.94
UPDATE `creature_template_difficulty` SET `DamageModifier` = 26.65 WHERE `DifficultyID` = 0 AND `Entry` = 260433; -- Fungal Abomination L62, 71427 mid 3040.5 x 1.10 (19 hits), was 37.22
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.68 WHERE `DifficultyID` = 0 AND `Entry` = 260451; -- Forlorn Sentinel L61, 71427 mid 1532 x 1.10 (49 hits), was 17.79
UPDATE `creature_template_difficulty` SET `DamageModifier` = 5.84 WHERE `DifficultyID` = 0 AND `Entry` = 260452; -- Phantom Druid L60, 71346 mid 856 x 1.10 x 0.75 (72 hits), was 9.25
UPDATE `creature_template_difficulty` SET `DamageModifier` = 10.44 WHERE `DifficultyID` = 0 AND `Entry` = 260455; -- Doomed Naturalist L61, 71427 mid 1169 x 1.10 (41 hits), was 13.75
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.94 WHERE `DifficultyID` = 0 AND `Entry` = 260456; -- Spectral Wildkin L61, 71346 mid 141 x 1.10 x 0.75 (42 hits), was 1.5
UPDATE `creature_template_difficulty` SET `DamageModifier` = 2.8 WHERE `DifficultyID` = 0 AND `Entry` = 260574; -- Deathvenom Spiderling L61, 71346 mid 418 x 1.10 x 0.75 (440 hits), was 2.28
UPDATE `creature_template_difficulty` SET `DamageModifier` = 12.52 WHERE `DifficultyID` = 0 AND `Entry` = 260575; -- Deathvenom Spider L61, 71427 mid 1402.5 x 1.10 (28 hits), was 16.32
UPDATE `creature_template_difficulty` SET `DamageModifier` = 6.37 WHERE `DifficultyID` = 0 AND `Entry` = 265694; -- Deathvenom Crawler L61, 71427 mid 713.5 x 1.10 (46 hits), was 8.9
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.97 WHERE `DifficultyID` = 0 AND `Entry` = 265713; -- Fungal Brute L61, 71346 mid 2833 x 1.10 x 0.75 (104 hits), was 30.04
UPDATE `creature_template_difficulty` SET `DamageModifier` = 17.12 WHERE `DifficultyID` = 0 AND `Entry` = 266586; -- Deepfrost Weaver L61, 71427 mid 1917 x 1.10 (29 hits), was 23.24
UPDATE `creature_template_difficulty` SET `DamageModifier` = 21.52 WHERE `DifficultyID` = 0 AND `Entry` = 266590; -- Deepscar Yeti L61, 71427 mid 2410 x 1.10 (39 hits), was 28.8
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.62 WHERE `DifficultyID` = 0 AND `Entry` = 266592; -- Deepscar Wendigo L61, 71427 mid 1526 x 1.10 (31 hits), was 17.85
UPDATE `creature_template_difficulty` SET `DamageModifier` = 8.29 WHERE `DifficultyID` = 0 AND `Entry` = 266595; -- Deepscar Seer L61, 71427 mid 928 x 1.10 (24 hits), was 10.92
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.98 WHERE `DifficultyID` = 0 AND `Entry` = 266598; -- Deepscar Brute L62, 71427 mid 1594.5 x 1.10 (32 hits), was 18.68
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.85 WHERE `DifficultyID` = 0 AND `Entry` = 266605; -- Deepfrost Matriarch L62, 71427 mid 1580.5 x 1.10 (5 hits), was 18.52
UPDATE `creature_template_difficulty` SET `DamageModifier` = 3.33 WHERE `DifficultyID` = 0 AND `Entry` = 266607; -- Deepfrost Spiderling L61, 71427 mid 373 x 1.10 (113 hits), was 2.29
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.52 WHERE `DifficultyID` = 0 AND `Entry` = 266749; -- Ice Elemental L61, 71427 mid 1514 x 1.10 (19 hits), was 16.79
UPDATE `creature_template_difficulty` SET `DamageModifier` = 8.62 WHERE `DifficultyID` = 0 AND `Entry` = 267527; -- Blackmaw Totemic L61, 71427 mid 965.5 x 1.10 (6 hits), was 14.32
UPDATE `creature_template_difficulty` SET `DamageModifier` = 12.34 WHERE `DifficultyID` = 0 AND `Entry` = 267528; -- Blackmaw Avenger L62, 71346 mid 1877 x 1.10 x 0.75 (32 hits), was 19.54
UPDATE `creature_template_difficulty` SET `DamageModifier` = 10.15 WHERE `DifficultyID` = 0 AND `Entry` = 267530; -- Blackmaw Augur L61, 71427 mid 1136.5 x 1.10 (13 hits), was 8.33
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.9 WHERE `DifficultyID` = 0 AND `Entry` = 267531; -- Blackmaw Defender L61, 71427 mid 1556.5 x 1.10 (16 hits), was 18.87
UPDATE `creature_template_difficulty` SET `DamageModifier` = 9.15 WHERE `DifficultyID` = 0 AND `Entry` = 267532; -- Blackmaw Shaman L61, 71427 mid 1024.5 x 1.10 (30 hits), was 17.16
UPDATE `creature_template_difficulty` SET `DamageModifier` = 17.95 WHERE `DifficultyID` = 0 AND `Entry` = 267533; -- Blackmaw Warrior L61, 71427 mid 2011 x 1.10 (76 hits), was 24.1
UPDATE `creature_template_difficulty` SET `DamageModifier` = 12.84 WHERE `DifficultyID` = 0 AND `Entry` = 267535; -- Blackmaw Ursa L62, 71427 mid 1464.5 x 1.10 (121 hits), was 12.17
UPDATE `creature_template_difficulty` SET `DamageModifier` = 9.48 WHERE `DifficultyID` = 0 AND `Entry` = 267799; -- Blackmaw Hunter L61, 71346 mid 1416 x 1.10 x 0.75 (54 hits), was 15.02
UPDATE `creature_template_difficulty` SET `DamageModifier` = 10.12 WHERE `DifficultyID` = 0 AND `Entry` = 267834; -- Crystal Revenant L61, 71427 mid 1134 x 1.10 (58 hits), was 13.06
UPDATE `creature_template_difficulty` SET `DamageModifier` = 23.62 WHERE `DifficultyID` = 0 AND `Entry` = 271356; -- Stone Giant L62, 71427 mid 2695 x 1.10 (13 hits), was 38.04
UPDATE `creature_template_difficulty` SET `DamageModifier` = 14.07 WHERE `DifficultyID` = 0 AND `Entry` = 271381; -- Rime Elemental L61, 71427 mid 1575.5 x 1.10 (11 hits), was 19.94
UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.06 WHERE `DifficultyID` = 0 AND `Entry` = 271405; -- Legashi Spiritcaller L61, 71427 mid 1799 x 1.10 (4 hits), was 15.45
UPDATE `creature_template_difficulty` SET `DamageModifier` = 1.29 WHERE `DifficultyID` = 0 AND `Entry` = 271408; -- Fel Pollutant L61, 71427 mid 145 x 1.10 (17 hits), was 1.51
UPDATE `creature_template_difficulty` SET `DamageModifier` = 8.04 WHERE `DifficultyID` = 0 AND `Entry` = 271411; -- Legashi Warlock L61, 71427 mid 900.5 x 1.10 (20 hits), was 11.71
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.33 WHERE `DifficultyID` = 0 AND `Entry` = 271412; -- Legashi Slayer L62, 71427 mid 1520.5 x 1.10 (12 hits), was 20.93
UPDATE `creature_template_difficulty` SET `DamageModifier` = 2.75 WHERE `DifficultyID` = 0 AND `Entry` = 271419; -- Blackmaw Screecher L61, 71346 mid 410 x 1.10 x 0.75 (130 hits), was 2.24
