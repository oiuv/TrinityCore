-- Barrow Deeps: Umbrinoth takes his LIVE creature id 259913 and the live spell timings from wowsims/forever 7b6141fbe / 2a6088bad
-- (MIT, credit in NOTICE.md; docs/evidence/EV-0317-umbrinoth-tank-encounter.md, build 71427 logs). Live: Infernal Slash 1295687
-- every 17 s (tank hit), Fel Blast 1296422, Marks of the Legion every 40 s (Mark of Doom 1295704 = 10 s mark on one player, then
-- 1295713 splash around them), pull about 495 s. Changes from the 16 Dec guess (world 2026_12_16_82): Mark of Doom now uses the live
-- mark aura 1295704 every 40 s instead of the splash 1296053 alone; Hellfire 1295875 and Might of the Legion 1295981 are gone (not
-- in the live fight); Berserk moves to DBM's 514 s. Still to do, needs data or a script: Rain of Chaos 1295719 and Mark of Chaos
-- 1295767 (both create area triggers 42985 / 43000 the server has no data for), Phase Explosion 1296425 (no timing), the add waves
-- (Fel Imp 265793 x24, Felhunter 266079 x8, Enraged Felguard 266100 x2 per pull; no timings, no templates). First-cast times and
-- the Fel Blast timer stay guesses. Same spawn, stats, health and loot. Instance script lists 259913 (BUILD). Also 278948
-- Destructive Bindings (new live epic, no source) goes on his best-guess list 48181822. Safe to run again.
DELETE FROM `creature_template` WHERE `entry`=259913 AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry`=8387027) AS `old`) > 0;
DELETE FROM `creature_template_difficulty` WHERE `Entry`=259913 AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry`=8387027) AS `old`) > 0;
DELETE FROM `creature_template_model` WHERE `CreatureID`=259913 AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry`=8387027) AS `old`) > 0;
DELETE FROM `creature_classic_level` WHERE `entry`=259913 AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry`=8387027) AS `old`) > 0;
DELETE FROM `creature_classic_stats` WHERE `entry`=259913 AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry`=8387027) AS `old`) > 0;
DELETE FROM `creature_loot_template` WHERE `Entry`=259913 AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry`=8387027) AS `old`) > 0;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (8387027,259913);
UPDATE `creature_template` SET `entry`=259913 WHERE `entry`=8387027;
UPDATE `creature_template_difficulty` SET `Entry`=259913, `LootID`=IF(`LootID`=8387027,259913,`LootID`) WHERE `Entry`=8387027;
UPDATE `creature_template_model` SET `CreatureID`=259913 WHERE `CreatureID`=8387027;
UPDATE `creature_classic_level` SET `entry`=259913 WHERE `entry`=8387027;
UPDATE `creature_classic_stats` SET `entry`=259913 WHERE `entry`=8387027;
UPDATE `creature_loot_template` SET `Entry`=259913 WHERE `Entry`=8387027;
UPDATE `creature` SET `id`=259913 WHERE `id`=8387027 AND `guid`=48181031;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259913,0,0,0,0,0,100,0,10000,12000,17000,17000,0,11,1295687,0,0,0,0,0,2,0,0,0,0,0,0,0,'Umbrinoth - Infernal Slash on victim every 17 s (live; first cast guess)'),
(259913,0,1,0,0,0,100,0,5000,8000,8000,12000,0,11,1296422,0,0,0,0,0,5,0,1,0,0,0,0,0,'Umbrinoth - Fel Blast on a random player (timer BEST GUESS)'),
(259913,0,2,0,0,0,100,0,20000,20000,40000,40000,0,11,1295704,0,0,0,0,0,5,0,1,0,0,0,0,0,'Umbrinoth - Mark of Doom on a random player every 40 s (live; first cast guess)'),
(259913,0,3,0,0,0,100,1,514000,514000,0,0,0,11,26662,2,0,0,0,0,1,0,0,0,0,0,0,0,'Umbrinoth - Berserk at 514 s (DBM)');
DELETE FROM `reference_loot_template` WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item`=278948;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181822,0,278948,0,0,1,1,1,1,'Umbrinoth: Destructive Bindings (BEST GUESS)');
