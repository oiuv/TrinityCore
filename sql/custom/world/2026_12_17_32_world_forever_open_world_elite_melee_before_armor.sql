-- Classic 1.60: open-world elite melee as live Forever (elites in the open world near the classic dungeon entrances:
-- Lushwater Oasis Deviates, Jangolode Mine, the Tirisfal Scarlet camp, Blackfathom shore, Maraudon outside, Uldaman outside,
-- Razorfen and Tethis). Safe to run again.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
-- EG Link combat logs, all wowf builds to 71427 (github.com/JIVESCORP/eg-link-output-wowf). Its DATASETS.md states that a
-- creature's melee low/high is the hit BEFORE armor, as is the hit in our creature_classic_melee. The finding came from the
-- wowsims/forever write-ups (MIT, github.com/wowsims/forever, docs/evidence EV-0287 / EV-0294: creature swings read before armor).
-- Hits logged from build 71309 on include Blizzard's 1 December 2026 +20 % open-world enemy damage, which our core adds on top
-- (Classic.EnemyDamage.OutdoorPct): they are divided by 1.2 (open-world normal creatures read 1.0x ours before, 1.2x after).
-- Build 71139 (the hotfix week) is left out. Open-world normal creatures match our hits (median 1.01), so no other correction.
-- Target middle hit = live hit-weighted middle of low/high; our own low/high spread is kept. Elites with 15+ live hits take
-- their own value; elites with under 15 live hits in the same camp (within 250 yd, level within 3) take the median ratio of the
-- measured ones there (INFERRED). Only where it moves by more than 10 %. Live open-world elites hit 0.23-0.85 of our numbers.
-- 2026_12_13_14 read the Deviate hits as after armor and raised five Deviates x2.2-3.6; this sets them to the live hit.
-- Backup of the old rows: creature_classic_melee_backup_owc1219.

CREATE TABLE IF NOT EXISTS `creature_classic_melee_backup_owc1219` LIKE `creature_classic_melee`;
INSERT IGNORE INTO `creature_classic_melee_backup_owc1219` SELECT * FROM `creature_classic_melee` WHERE `entry` IN (594,596,599,619,623,624,625,626,730,1726,2892,3631,3632,3633,3634,3638,3641,3652,3655,4281,4282,4284,4285,4788,4789,4802,4803,6132,6733,11777,11778,11781,11787,11788,12239,12240,13718);

UPDATE `creature_classic_melee` SET `dmg_min` = 44.81, `dmg_max` = 58.13 WHERE `entry` = 594; -- Defias Henchman L15-16, no live hits: median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 42.99, `dmg_max` = 56.31 WHERE `entry` = 596; -- Brainwashed Noble L18-18, no live hits: median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 71-93)
UPDATE `creature_classic_melee` SET `dmg_min` = 42.99, `dmg_max` = 56.31 WHERE `entry` = 599; -- Marisa du'Paige L18-18, no live hits: median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 71-93)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.81, `dmg_max` = 58.13 WHERE `entry` = 619; -- Defias Conjurer L15-16, no live hits: median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.30, `dmg_max` = 57.47 WHERE `entry` = 623; -- Skeletal Miner L17-18, 26 live hits, live middle hit 50.9, x0.60 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.81, `dmg_max` = 58.13 WHERE `entry` = 624; -- Undead Excavator L17-18, 5 live hits (under 15): median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.31, `dmg_max` = 58.78 WHERE `entry` = 625; -- Undead Dynamiter L17-18, 32 live hits, live middle hit 52.0, x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 57.52, `dmg_max` = 73.87 WHERE `entry` = 626; -- Foreman Thistlenettle L20-20, no live hits: median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 95-122)
UPDATE `creature_classic_melee` SET `dmg_min` = 137.11, `dmg_max` = 176.22 WHERE `entry` = 730; -- Tethis L43-43, 24 live hits, live middle hit 156.7, x0.42 (was 326-419)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.81, `dmg_max` = 58.13 WHERE `entry` = 1726; -- Defias Magician L16-17, no live hits: median of Skeletal Miner, Undead Dynamiter (INFERRED), x0.61 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 113.53, `dmg_max` = 146.47 WHERE `entry` = 2892; -- Stonevault Seer L39-40, 3 live hits (under 15): median of Stonevault Basher (INFERRED), x0.59 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 47.60, `dmg_max` = 61.11 WHERE `entry` = 3631; -- Deviate Stinglash L16-17, 24 live hits, live middle hit 54.4, x0.59 (was 81-104)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.57, `dmg_max` = 59.19 WHERE `entry` = 3632; -- Deviate Creeper L15-16, 38 live hits, live middle hit 52.4, x0.59 (was 77-100)
UPDATE `creature_classic_melee` SET `dmg_min` = 39.02, `dmg_max` = 51.65 WHERE `entry` = 3633; -- Deviate Slayer L16-17, 53 live hits, live middle hit 45.3, x0.57 (was 68-90)
UPDATE `creature_classic_melee` SET `dmg_min` = 44.99, `dmg_max` = 59.01 WHERE `entry` = 3634; -- Deviate Stalker L15-17, 15 live hits, live middle hit 52.0, x0.58 (was 77-101)
UPDATE `creature_classic_melee` SET `dmg_min` = 48.92, `dmg_max` = 63.46 WHERE `entry` = 3638; -- Devouring Ectoplasm L16-17, 52 live hits, live middle hit 56.2, x0.66 (was 74-96)
UPDATE `creature_classic_melee` SET `dmg_min` = 51.12, `dmg_max` = 66.40 WHERE `entry` = 3641; -- Deviate Lurker L16-17, 14 live hits (under 15): median of Deviate Creeper, Deviate Slayer, Deviate Stalker, Deviate Stinglash, Devouring Ectoplasm (INFERRED), x0.59 (was 87-113)
UPDATE `creature_classic_melee` SET `dmg_min` = 64.64, `dmg_max` = 83.44 WHERE `entry` = 3652; -- Trigore the Lasher L19-19, no live hits: median of Deviate Slayer, Deviate Stinglash, Devouring Ectoplasm (INFERRED), x0.59 (was 110-142)
UPDATE `creature_classic_melee` SET `dmg_min` = 46.42, `dmg_max` = 60.52 WHERE `entry` = 3655; -- Mad Magglish L18-18, no live hits: median of Deviate Creeper, Deviate Slayer, Deviate Stalker, Deviate Stinglash, Devouring Ectoplasm (INFERRED), x0.59 (was 79-103)
UPDATE `creature_classic_melee` SET `dmg_min` = 88.69, `dmg_max` = 114.13 WHERE `entry` = 4281; -- Scarlet Scout L29-30, 34 live hits, live middle hit 101.4, x0.69 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 33.23, `dmg_max` = 42.91 WHERE `entry` = 4282; -- Scarlet Magician L29-30, 13 live hits (under 15): median of Scarlet Augur, Scarlet Disciple, Scarlet Scout (INFERRED), x0.25 (was 134-173)
UPDATE `creature_classic_melee` SET `dmg_min` = 47.87, `dmg_max` = 61.76 WHERE `entry` = 4284; -- Scarlet Augur L30-31, 37 live hits, live middle hit 54.8, x0.25 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 45.02, `dmg_max` = 58.08 WHERE `entry` = 4285; -- Scarlet Disciple L30-31, 45 live hits, live middle hit 51.5, x0.23 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 57.84, `dmg_max` = 74.45 WHERE `entry` = 4788; -- Fallenroot Satyr L20-21, 21 live hits, live middle hit 66.1, x0.57 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 63.32, `dmg_max` = 81.50 WHERE `entry` = 4789; -- Fallenroot Rogue L21-22, 17 live hits, live middle hit 72.4, x0.63 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.79, `dmg_max` = 75.68 WHERE `entry` = 4802; -- Blackfathom Tide Priestess L20-21, no live hits: median of Blackfathom Oracle, Fallenroot Rogue, Fallenroot Satyr (INFERRED), x0.58 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.79, `dmg_max` = 75.68 WHERE `entry` = 4803; -- Blackfathom Oracle L21-22, 32 live hits, live middle hit 67.2, x0.58 (was 101-130)
UPDATE `creature_classic_melee` SET `dmg_min` = 58.00, `dmg_max` = 74.63 WHERE `entry` = 6132; -- Razorfen Servitor L23-24, 19 live hits, live middle hit 66.3, x0.45 (was 129-166)
UPDATE `creature_classic_melee` SET `dmg_min` = 113.53, `dmg_max` = 146.47 WHERE `entry` = 6733; -- Stonevault Basher L39-40, 44 live hits, live middle hit 130.0, x0.59 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 165.49, `dmg_max` = 213.18 WHERE `entry` = 11777; -- Shadowshard Rumbler L40-41, 33 live hits, live middle hit 189.3, x0.72 (was 229-295)
UPDATE `creature_classic_melee` SET `dmg_min` = 177.43, `dmg_max` = 228.57 WHERE `entry` = 11778; -- Shadowshard Smasher L41-42, 47 live hits, live middle hit 203.0, x0.77 (was 229-295)
UPDATE `creature_classic_melee` SET `dmg_min` = 179.05, `dmg_max` = 230.66 WHERE `entry` = 11781; -- Ambershard Crusher L40-41, no live hits: median of Rock Borer, Rock Worm, Shadowshard Rumbler, Shadowshard Smasher (INFERRED), x0.78 (was 229-295)
UPDATE `creature_classic_melee` SET `dmg_min` = 175.88, `dmg_max` = 226.61 WHERE `entry` = 11787; -- Rock Borer L40-41, 37 live hits, live middle hit 201.2, x0.85 (was 208-268)
UPDATE `creature_classic_melee` SET `dmg_min` = 174.36, `dmg_max` = 224.86 WHERE `entry` = 11788; -- Rock Worm L41-42, 18 live hits, live middle hit 199.6, x0.79 (was 221-285)
UPDATE `creature_classic_melee` SET `dmg_min` = 162.63, `dmg_max` = 209.55 WHERE `entry` = 12239; -- Spirit of Gelk L42-42, 11 live hits (under 15): median of Rock Borer, Rock Worm, Shadowshard Rumbler, Shadowshard Smasher (INFERRED), x0.78 (was 208-268)
UPDATE `creature_classic_melee` SET `dmg_min` = 168.11, `dmg_max` = 215.80 WHERE `entry` = 12240; -- Spirit of Kolk L43-43, no live hits: median of Rock Borer, Rock Worm, Shadowshard Rumbler, Shadowshard Smasher (INFERRED), x0.78 (was 215-276)
UPDATE `creature_classic_melee` SET `dmg_min` = 210.33, `dmg_max` = 270.53 WHERE `entry` = 13718; -- The Nameless Prophet L41-41, no live hits: median of Rock Borer, Rock Worm, Shadowshard Rumbler, Shadowshard Smasher (INFERRED), x0.78 (was 269-346)
