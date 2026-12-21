-- Forever dungeons (Ruins of Lordaeron, Excavation Site, City of Dalaran, Drowned City, Krol'dok, Blackmaw Hold): trash casts as on live.
-- Source: EG Link live combat logs (CC BY 4.0, Efficient Games), every wowf build to 1.60.1.71427, casts and kills per creature.
-- Rows removed below are stand-in casts that live never shows in many kills (kills in brackets); timers marked INFERRED come from
-- casts per kill on live with a ~22 s trash fight, not from a sniff.

-- 1) stand-in casts live never shows
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=246931 AND `id`=0;     -- Mana Wraith: Reflection Field on aggro (31 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=250623 AND `id`=0;     -- Mangled Cadaver: 16143 (10 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=250735 AND `id`=0;     -- Venom Lurker: 3583 (37 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=250624 AND `id`=0;     -- Skeletal Mage: 6136 every 2-4 s (57 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=250631 AND `id`=0;     -- The Abandoned: 6136 every 1-2 s (7 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=250657 AND `id`=0;     -- Rath'mael: 13376 fire area every 2-4 s (7 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=258668 AND `id`=0;     -- Legashi Ritualist: Shadow Bolt (12 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=277474 AND `id` IN (0,1); -- Blackmaw Devotee: Lightning Bolt + Healing Wave (144 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=260799 AND `id`=0;     -- Young Riptooth: Fatal Bite (42 kills, 1 cast)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=260800 AND `id`=0;     -- Thicket Lurker: Stealth cast at its victim in combat (live only out of combat)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=260802 AND `id`=20;    -- Thicket Matriarch: Fatal Bite (13 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=274715 AND `id`=1;     -- Marsh Skulker: 1316387 (14 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=275044 AND `id` IN (2,3); -- Dragonmaw Warder: 1309071, 1309072 (21 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=275045 AND `id`=30;    -- Dragonmaw Saboteur: 1309072 (10 kills, 0 casts)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=275046 AND `id`=30;    -- Dragonmaw Thaumaturgist: 1309072 (11 kills, 0 casts)
UPDATE `creature_template` SET `AIName`='' WHERE `entry` IN (246931,250623,250735,258668,277474,260799) AND `AIName`='SmartAI';

-- 2) timers far from live
-- Fallen Berserker (14 kills): Enrage once a kill (health INFERRED 30 %), Strike 0.3, Hamstring 0.1, Cleave 0.1 a kill
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=250656 AND `id` IN (0,1,2,200,201,202,203);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(250656,0,200,0,2,0,100,1,0,30,0,0,11,8599,0,1,'EG live: Fallen Berserker - Enrage at 30% health (1.0 a kill, health INFERRED)'),
(250656,0,201,0,0,0,100,0,8000,14000,20000,30000,11,11976,0,2,'EG live: Fallen Berserker - Strike (0.3 a kill, INFERRED timer)'),
(250656,0,202,0,0,0,100,0,12000,20000,30000,40000,11,9080,0,2,'EG live: Fallen Berserker - Hamstring (0.1 a kill, INFERRED timer)'),
(250656,0,203,0,0,0,100,0,12000,20000,30000,40000,11,15496,0,2,'EG live: Fallen Berserker - Cleave (0.1 a kill, INFERRED timer)');
-- The Baron: Mind Blast 0.6 a kill on live (first cast 14.3 s kept); the 3.7 s repeat made it 3+ a fight
UPDATE `smart_scripts` SET `event_param3`=15000,`event_param4`=20000 WHERE `source_type`=0 AND `entryorguid`=250660 AND `id`=4 AND `action_param1`=1326990;
-- Bloodhound Runt: Infected Wound 0.45 a kill (78 kills)
UPDATE `smart_scripts` SET `event_param1`=4000,`event_param2`=8000,`event_param3`=25000,`event_param4`=35000 WHERE `source_type`=0 AND `entryorguid`=263470 AND `id`=0 AND `action_param1`=3427;
-- Dragonmaw Thaumaturgist (11 kills): Curse of Weakness 4.3, Summon Fire Elemental 0.3, Immolate 0.1 a kill
UPDATE `smart_scripts` SET `event_param1`=2000,`event_param2`=4000,`event_param3`=4500,`event_param4`=6500 WHERE `source_type`=0 AND `entryorguid`=275046 AND `id`=1 AND `action_param1`=6205;
UPDATE `smart_scripts` SET `event_param1`=10000,`event_param2`=20000,`event_param3`=60000,`event_param4`=70000 WHERE `source_type`=0 AND `entryorguid`=275046 AND `id`=2 AND `action_param1`=1317170;
UPDATE `smart_scripts` SET `event_param1`=15000,`event_param2`=25000,`event_param3`=40000,`event_param4`=50000 WHERE `source_type`=0 AND `entryorguid`=275046 AND `id`=0 AND `action_param1`=707;
-- Dragonmaw Saboteur: Bomb 4.5 a kill (10 kills)
UPDATE `smart_scripts` SET `event_param1`=2000,`event_param2`=4000,`event_param3`=4000,`event_param4`=6000 WHERE `source_type`=0 AND `entryorguid`=275045 AND `id`=0 AND `action_param1`=8858;
-- Profane Necromancer (35 kills): Conjure Spirit 0.6, Curse of Tongues 0.3, Shadow Bolt 0.2 a kill (ours cast Shadow Bolt every 3.5-5 s)
UPDATE `smart_scripts` SET `event_param1`=6000,`event_param2`=12000,`event_param3`=25000,`event_param4`=35000 WHERE `source_type`=0 AND `entryorguid`=263196 AND `id`=0 AND `action_param1`=1289322;
UPDATE `smart_scripts` SET `event_param1`=10000,`event_param2`=20000,`event_param3`=40000,`event_param4`=50000 WHERE `source_type`=0 AND `entryorguid`=263196 AND `id`=1 AND `action_param1`=1302039;
-- Krol'dok Shaman: Lightning Shield 4 a kill on live (recast when its charges are gone), ours only once on aggro
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=257888 AND `id`=200;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(257888,0,200,0,0,0,100,0,4000,6000,4000,6000,11,12550,32,1,'EG live: Krol''dok Shaman - Lightning Shield again when it is gone (4.0 a kill, INFERRED timer)');

-- 3) live casts we lacked
-- Legashi Plaguebringer (5 kills): Conjure Swarm 1302759 (missile 1302764 summons a Festering Swarmer) 8 a kill, Shadow Bolt 1302768 1.6 a kill.
-- Our rows were Saltseer stand-ins (Shadow Bolt 1283362 every 3.5-5 s, Curse of Weakness 1283361), never seen on live.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=268864 AND `id` IN (0,1,200,201);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(268864,0,200,0,0,0,100,0,1000,3000,3000,5000,11,1302759,0,1,'EG live: Legashi Plaguebringer - Conjure Swarm (8.0 a kill, INFERRED timer)'),
(268864,0,201,0,0,0,100,0,5000,9000,12000,16000,11,1302768,0,2,'EG live: Legashi Plaguebringer - Shadow Bolt (1.6 a kill, INFERRED timer)');
-- Swarming Imp (119 kills): Soulburst 1264600 = damage around it and it dies, 0.3 a kill (most die first)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=255247 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=255247 AND `id`=200;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(255247,0,200,0,0,0,100,1,6000,10000,0,0,11,1264600,0,1,'EG live: Swarming Imp - Soulburst, bursts and dies (0.3 a kill, INFERRED timer)');
-- Saturated Remnant (79 kills): Mana Leak 1303503 (area trigger at the target) 0.9 a kill
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=247001 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=247001 AND `id`=200;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(247001,0,200,0,0,0,100,0,4000,9000,20000,25000,11,1303503,0,2,'EG live: Saturated Remnant - Mana Leak (0.9 a kill, INFERRED timer)');
-- Flesh Maggot (618 kills): Dying Throes 1302787 0.3 a kill (health INFERRED: low health, many die to area damage first)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=268878 AND `id`=200;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(268878,0,200,0,2,0,100,1,0,25,0,0,11,1302787,0,1,'EG live: Flesh Maggot - Dying Throes at 25% health (0.3 a kill, health INFERRED)');

-- 4) Drowned City: every live Drowned Spirit (18 kills) came from a Conjure Spirit 1289276 cast as an undead died
-- (Mindless Gorger 10 of 126 deaths, Risen Sentry 4 of 52, Profane Necromancer 3 of 35, Champion of the Deep 1 of 37).
-- Our 7 standing Drowned Spirits were copied from live kill spots. They become summons on those deaths, at the same rates;
-- the spirit is hostile and picks a fight with the players beside it by itself.
DELETE FROM `creature_addon` WHERE `guid` IN (48100106,48100144,48100146,48100147,48100149,48100158,48100197);
DELETE FROM `creature` WHERE `guid` IN (48100106,48100144,48100146,48100147,48100149,48100158,48100197) AND `id`=263229;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=268300 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (268300,258792,258797,263196) AND `id` IN (210,211);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`comment`) VALUES
(268300,0,210,0,6,0,8,0,0,0,0,0,12,263229,2,120000,0,1,'EG live: Mindless Gorger - On death - Drowned Spirit rises (8% of deaths, Conjure Spirit 1289276)'),
(258792,0,210,0,6,0,8,0,0,0,0,0,12,263229,2,120000,0,1,'EG live: Risen Sentry - On death - Drowned Spirit rises (8% of deaths, Conjure Spirit 1289276)'),
(258797,0,210,0,6,0,3,0,0,0,0,0,12,263229,2,120000,0,1,'EG live: Champion of the Deep - On death - Drowned Spirit rises (3% of deaths, Conjure Spirit 1289276)'),
(263196,0,210,0,6,0,9,0,0,0,0,0,12,263229,2,120000,0,1,'EG live: Profane Necromancer - On death - Drowned Spirit rises (9% of deaths, Conjure Spirit 1289276)'),
(263196,0,211,0,0,0,100,0,3000,8000,25000,35000,11,1289213,0,0,0,1,'EG live: Profane Necromancer - Conjure Spirit, for the look (0.6 a kill, INFERRED timer)');
