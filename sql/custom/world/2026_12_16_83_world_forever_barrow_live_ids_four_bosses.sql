-- Barrow Deeps: the four best-guess bosses take their LIVE creature ids and looks (Wowhead Forever NPC pages, online sweep 17 Dec,
-- library ONLINE-DATA-SWEEP-1217.md / wowhead-raid-npcs-1217.tsv): Ravus 259905 (display 105317), Darlissa 259906 (2834),
-- Del'lynar Songwood 259911 (142070), Sonya Darkhallow 259912 (142071). Their fights now use only the spells live lists for each
-- of them (the 16 Dec guesses gave some of Sonya's spells to Ravus): Ravus and Darlissa Ravish 1292465 + Passion Nova 1293180,
-- Love Crazed 1309016 when the partner dies, Ravus Moonfire 8924, Darlissa Frost Trap 13810; Del'lynar Arcane Orb 1295764,
-- Runic Tempest 1295659, Overflowing Mana 1297905, Time Stop 1297966; Sonya Shadow Strike 1292387, Fan of Knives 1292396,
-- Forceful Kick 1292753, Shadow Barrage 1305053. Timers stay guesses (no live logs). Skipped: endless auras (Primal Attraction,
-- Wicked Discharge, Deepening Shadows, Shadow Pool), area triggers (Out With a Bang, Inexorable Advance, Open Portal),
-- Arcane Vulnerability (+500% taken, no data on how live uses it), Enveloping Shadows (stealth), Blink.
-- Loot: Ravus drops one Corrupted tier token 279034-279036 each kill (Wowhead: 4 kills, 1/1/2); Darlissa keeps list 48181819.
-- Same spawns, stats and health as before. Instance script lists the new ids (BUILD). Safe to run again (the clean-out of the
-- live ids only runs while the stand-in ids still exist).
DELETE FROM `creature_template` WHERE `entry` IN (259905,259906,259911,259912) AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry` BETWEEN 8387023 AND 8387026) AS `old`) > 0;
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (259905,259906,259911,259912) AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry` BETWEEN 8387023 AND 8387026) AS `old`) > 0;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (259905,259906,259911,259912) AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry` BETWEEN 8387023 AND 8387026) AS `old`) > 0;
DELETE FROM `creature_classic_level` WHERE `entry` IN (259905,259906,259911,259912) AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry` BETWEEN 8387023 AND 8387026) AS `old`) > 0;
DELETE FROM `creature_classic_stats` WHERE `entry` IN (259905,259906,259911,259912) AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry` BETWEEN 8387023 AND 8387026) AS `old`) > 0;
DELETE FROM `creature_loot_template` WHERE `Entry` IN (259905,259906,259911,259912) AND (SELECT COUNT(*) FROM (SELECT `entry` FROM `creature_template` WHERE `entry` BETWEEN 8387023 AND 8387026) AS `old`) > 0;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (8387023,8387024,8387025,8387026,259905,259906,259911,259912);
-- Ravus
UPDATE `creature_template` SET `entry`=259905 WHERE `entry`=8387023;
UPDATE `creature_template_difficulty` SET `Entry`=259905, `LootID`=IF(`LootID`=8387023,259905,`LootID`) WHERE `Entry`=8387023;
UPDATE `creature_template_model` SET `CreatureID`=259905 WHERE `CreatureID`=8387023;
UPDATE `creature_classic_level` SET `entry`=259905 WHERE `entry`=8387023;
UPDATE `creature_classic_stats` SET `entry`=259905 WHERE `entry`=8387023;
UPDATE `creature_loot_template` SET `Entry`=259905 WHERE `Entry`=8387023;
UPDATE `creature` SET `id`=259905 WHERE `id`=8387023 AND `guid` BETWEEN 48181000 AND 48181099;
-- Darlissa
UPDATE `creature_template` SET `entry`=259906 WHERE `entry`=8387024;
UPDATE `creature_template_difficulty` SET `Entry`=259906, `LootID`=IF(`LootID`=8387024,259906,`LootID`) WHERE `Entry`=8387024;
UPDATE `creature_template_model` SET `CreatureID`=259906 WHERE `CreatureID`=8387024;
UPDATE `creature_classic_level` SET `entry`=259906 WHERE `entry`=8387024;
UPDATE `creature_classic_stats` SET `entry`=259906 WHERE `entry`=8387024;
UPDATE `creature_loot_template` SET `Entry`=259906 WHERE `Entry`=8387024;
UPDATE `creature` SET `id`=259906 WHERE `id`=8387024 AND `guid` BETWEEN 48181000 AND 48181099;
-- Del'lynar Songwood
UPDATE `creature_template` SET `entry`=259911 WHERE `entry`=8387025;
UPDATE `creature_template_difficulty` SET `Entry`=259911, `LootID`=IF(`LootID`=8387025,259911,`LootID`) WHERE `Entry`=8387025;
UPDATE `creature_template_model` SET `CreatureID`=259911 WHERE `CreatureID`=8387025;
UPDATE `creature_classic_level` SET `entry`=259911 WHERE `entry`=8387025;
UPDATE `creature_classic_stats` SET `entry`=259911 WHERE `entry`=8387025;
UPDATE `creature_loot_template` SET `Entry`=259911 WHERE `Entry`=8387025;
UPDATE `creature` SET `id`=259911 WHERE `id`=8387025 AND `guid` BETWEEN 48181000 AND 48181099;
-- Sonya Darkhallow
UPDATE `creature_template` SET `entry`=259912 WHERE `entry`=8387026;
UPDATE `creature_template_difficulty` SET `Entry`=259912, `LootID`=IF(`LootID`=8387026,259912,`LootID`) WHERE `Entry`=8387026;
UPDATE `creature_template_model` SET `CreatureID`=259912 WHERE `CreatureID`=8387026;
UPDATE `creature_classic_level` SET `entry`=259912 WHERE `entry`=8387026;
UPDATE `creature_classic_stats` SET `entry`=259912 WHERE `entry`=8387026;
UPDATE `creature_loot_template` SET `Entry`=259912 WHERE `Entry`=8387026;
UPDATE `creature` SET `id`=259912 WHERE `id`=8387026 AND `guid` BETWEEN 48181000 AND 48181099;
-- live looks
UPDATE `creature_template_model` SET `CreatureDisplayID`=105317 WHERE `CreatureID`=259905;
UPDATE `creature_template_model` SET `CreatureDisplayID`=2834 WHERE `CreatureID`=259906;
UPDATE `creature_template_model` SET `CreatureDisplayID`=142070 WHERE `CreatureID`=259911;
UPDATE `creature_template_model` SET `CreatureDisplayID`=142071 WHERE `CreatureID`=259912;
-- model info only where the database has none (client models 13195 / 37 / 7369 / 16371; sizes INFERRED like r7c)
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(105317,0.5,1.5,0,71346),(2834,0.5,1.5,0,71346),(142070,0.389,1.5,0,71346),(142071,0.5,1.5,0,71346);
-- Eternal Bondage conditions follow the new ids
UPDATE `conditions` SET `ConditionValue2`=259906 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1292353 AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=8387024;
UPDATE `conditions` SET `ConditionValue2`=259905 WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1292357 AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=8387023;
-- Ravus: one Corrupted tier token per kill
UPDATE `creature_template_difficulty` SET `LootID`=259905 WHERE `Entry`=259905 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=259905 AND `ItemType`=0 AND `Item` IN (279034,279035,279036);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(259905,0,279034,0,0,1,1,1,1,'Ravus: Corrupted tier token (live Wowhead drops)'),
(259905,0,279035,0,0,1,1,1,1,'Ravus: Corrupted tier token (live Wowhead drops)'),
(259905,0,279036,0,0,1,1,1,1,'Ravus: Corrupted tier token (live Wowhead drops)');
-- fights (spells from the live lists, timers INFERRED)
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259905,0,1,0,4,0,100,0,0,0,0,0,0,11,1292353,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - Eternal Bondage on Darlissa on aggro'),
(259905,0,10,0,4,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,19,259906,60,0,0,0,0,0,'Ravus - on aggro, pull Darlissa'),
(259905,0,11,0,38,0,100,0,1,1,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - pulled by Darlissa'),
(259905,0,30,0,0,0,100,0,14000,18000,20000,26000,0,11,1292465,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ravus - Ravish on victim (live spell, timer INFERRED)'),
(259905,0,31,0,0,0,100,0,16000,20000,26000,32000,0,11,1293180,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - Passion Nova around him (live spell, timer INFERRED)'),
(259905,0,32,0,0,0,100,0,6000,9000,9000,13000,0,11,8924,0,0,0,0,0,5,0,1,0,0,0,0,0,'Ravus - Moonfire on a random player (live spell, timer INFERRED)'),
(259905,0,33,0,38,0,100,1,2,2,0,0,0,11,1309016,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ravus - Love Crazed when Darlissa dies (live spell, trigger INFERRED)'),
(259905,0,34,0,6,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,19,259906,100,0,0,0,0,0,'Ravus - on death, tell Darlissa'),
(259906,0,2,0,4,0,100,0,0,0,0,0,0,11,1292357,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Eternal Bondage on Ravus on aggro'),
(259906,0,10,0,4,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,19,259905,60,0,0,0,0,0,'Darlissa - on aggro, pull Ravus'),
(259906,0,11,0,38,0,100,0,1,1,0,0,0,38,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - pulled by Ravus'),
(259906,0,30,0,0,0,100,0,24000,28000,20000,26000,0,11,1292465,0,0,0,0,0,2,0,0,0,0,0,0,0,'Darlissa - Ravish on victim (live spell, timer INFERRED)'),
(259906,0,31,0,0,0,100,0,30000,34000,26000,32000,0,11,1293180,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Passion Nova around her (live spell, timer INFERRED)'),
(259906,0,32,0,0,0,100,0,10000,14000,20000,25000,0,11,13810,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Frost Trap at her feet (live spell, timer INFERRED)'),
(259906,0,33,0,38,0,100,1,2,2,0,0,0,11,1309016,2,0,0,0,0,1,0,0,0,0,0,0,0,'Darlissa - Love Crazed when Ravus dies (live spell, trigger INFERRED)'),
(259906,0,34,0,6,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,19,259905,100,0,0,0,0,0,'Darlissa - on death, tell Ravus'),
(259911,0,30,0,0,0,100,0,8000,12000,10000,14000,0,11,1295764,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - Arcane Orb on a random player (live spell, timer INFERRED)'),
(259911,0,31,0,0,0,100,0,6000,9000,10000,14000,0,11,1297905,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - Overflowing Mana on a random player (live spell, timer INFERRED)'),
(259911,0,32,0,0,0,100,0,14000,18000,18000,24000,0,11,1295659,0,0,0,0,0,5,0,1,0,0,0,0,0,'Del''lynar Songwood - Runic Tempest at a random player (live spell, timer INFERRED)'),
(259911,0,33,0,0,0,100,0,20000,25000,30000,35000,0,11,1297966,0,0,0,0,0,1,0,0,0,0,0,0,0,'Del''lynar Songwood - Time Stop (live spell, timer INFERRED)'),
(259912,0,30,0,0,0,100,0,8000,10000,14000,18000,0,11,1292387,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Strike on victim (live spell, timer INFERRED)'),
(259912,0,31,0,0,0,100,0,15000,20000,25000,30000,0,11,1292396,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Fan of Knives around her (live spell, timer INFERRED)'),
(259912,0,32,0,0,0,100,0,12000,16000,20000,24000,0,11,1292753,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sonya Darkhallow - Forceful Kick on victim (live spell, timer INFERRED)'),
(259912,0,33,0,0,0,100,0,25000,30000,30000,36000,0,11,1305053,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - Shadow Barrage around her (live spell, timer INFERRED)');
