-- Blackrock Depths: Anvilrage Patrol (222525) hits as live again. 2026_12_19_70 gave it its dungeon's elite median because the
-- cloud check counted only one build's hits; 2026_12_13_36 holds the live value (EG Link, Efficient Games, CC BY 4.0: hits 220-299
-- before armor at level 48, mid / 1.083 / 1.10). This file sorts after both. Safe to run again.
UPDATE `creature_classic_melee` SET `dmg_min` = 185.70, `dmg_max` = 250.00, `attack_ms` = 2000, `ranged_attack_ms` = 2000 WHERE `entry` = 222525;
