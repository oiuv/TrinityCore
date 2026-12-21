-- Lady Sesspira (239942, Azshara, the naga of quest 88917 Slithering Looters) as on live: her level, loot, coin,
-- pickpocketing, spells, the key lock on Sesspira's Hoard (524759) and her patrol. She stood still at a fallback level with no
-- loot or spells, and anyone could open the Hoard. Needs a worldserver restart. Safe to run twice.
-- Source: Wowhead Forever npc 239942 (seen 2026-12-19: level 52 normal humanoid, 853 loots, 28 pickpockets, about 3s 94c,
--   Forked Lightning, Shoot, Explosive Shot); client data: Lock.db2 4017 opens with item 238345 (Lady Sesspira's Key);
--   the patrol from a live video of one full round (client 1.60.1.71542).
-- ESTIMATED: the coin range (Wowhead's average, spread as on Lord Sarthiss 239939); world drops as Spitelash Siren 6195 (same
--   naga, level 51-52, same place); spell timers as on the old rare Lady Sesspira 6649, which has the same three spells.

-- Level 52. With no creature_classic_level row the server picked a fallback level, so her health, damage and armor were wrong.
DELETE FROM `creature_classic_level` WHERE `entry`=239942;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (239942,52,52);

-- Loot. Quest 88917 already lists 238345 as its drop item, so the key only drops for players on the quest.
--   52.05 is the share over all loots, players without the quest included: the real chance on the quest is probably higher.
DELETE FROM `creature_loot_template` WHERE `Entry`=239942;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(239942,0,238345,52.05,1,1,0,1,1,'Lady Sesspira''s Key (Wowhead Forever 444/853)'),
(239942,0,7973,41.62,0,1,0,1,1,'Big-mouth Clam (Wowhead Forever 355/853)'),
(239942,0,8959,5.39,0,1,0,1,3,'Raw Spinefin Halibut (Wowhead Forever 46/853)'),
(239942,0,13446,1.41,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 12/853)'),
(239942,0,8766,1.06,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 9/853)');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 239942,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6195' FROM `creature_loot_template` WHERE `Entry`=6195 AND `ItemType`=1;

DELETE FROM `pickpocketing_loot_template` WHERE `Entry`=239942;
INSERT INTO `pickpocketing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(239942,0,8959,14.29,0,1,0,1,1,'Raw Spinefin Halibut (Wowhead Forever 4/28)'),
(239942,0,5435,14.29,0,1,0,1,1,'Shiny Dinglehopper (Wowhead Forever 4/28)');

UPDATE `creature_template_difficulty` SET `LootID`=239942,`PickPocketLootID`=239942,`GoldMin`=147,`GoldMax`=641 WHERE `Entry`=239942 AND `DifficultyID`=0;

UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=239942;
DELETE FROM `smart_scripts` WHERE `entryorguid`=239942 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(239942,0,0,0,0,0,100,0,11000,15000,9000,16000,11,20299,0,5,'Lady Sesspira - In Combat - Cast Forked Lightning'),
(239942,0,1,0,0,0,100,0,0,5000,8000,12000,11,15495,0,2,'Lady Sesspira - In Combat - Cast Explosive Shot'),
(239942,0,2,0,0,0,100,0,0,0,2000,4000,11,6660,64,2,'Lady Sesspira - In Combat - Cast Shoot');

-- Sesspira's Hoard: lock 43 (anyone can open it) -> 4017 (Lady Sesspira's Key)
UPDATE `gameobject_template` SET `Data0`=4017 WHERE `entry`=524759;

-- Patrol: north road (about 37.6, 48.7) -> around the east side of the round plaza -> west road (about 34.6, 54.6) -> back
--   the same way, walking all the way with no stops. About 140 s each way on live; this path takes 138 s at walk speed.
--   Wowhead Forever pins fit the two roads; ground heights from the server's mmaps; the two end points are good to some yards.
DELETE FROM `waypoint_path` WHERE `PathId`=48171020;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (48171020,0,0,NULL,'Lady Sesspira (Azshara): north road, east side of the plaza, west road and back (live video)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=48171020;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(48171020,0,3520.9,-5117.8,82.3,NULL,0),
(48171020,1,3524.1,-5128.4,81.9,NULL,0),
(48171020,2,3517.5,-5138.6,81.7,NULL,0),
(48171020,3,3516.0,-5150.7,81.6,NULL,0),
(48171020,4,3519.6,-5162.2,81.4,NULL,0),
(48171020,5,3527.8,-5171.2,81.8,NULL,0),
(48171020,6,3539.0,-5175.8,81.5,NULL,0),
(48171020,7,3551.1,-5175.3,81.4,NULL,0),
(48171020,8,3561.9,-5169.7,81.3,NULL,0),
(48171020,9,3569.2,-5160.1,81.2,NULL,0),
(48171020,10,3571.9,-5148.2,81.6,NULL,0),
(48171020,11,3582.4,-5144.7,81.4,NULL,0),
(48171020,12,3593.6,-5143.1,80.8,NULL,0),
(48171020,13,3617.2,-5153.3,80.5,NULL,0),
(48171020,14,3637.5,-5153.3,80.0,NULL,0),
(48171020,15,3654.4,-5163.4,80.3,NULL,0),
(48171020,16,3674.7,-5178.6,80.6,NULL,0),
(48171020,17,3695.0,-5184.7,82.3,NULL,0),
(48171020,18,3674.7,-5178.6,80.6,NULL,0),
(48171020,19,3654.4,-5163.4,80.3,NULL,0),
(48171020,20,3637.5,-5153.3,80.0,NULL,0),
(48171020,21,3617.2,-5153.3,80.5,NULL,0),
(48171020,22,3593.6,-5143.1,80.8,NULL,0),
(48171020,23,3582.4,-5144.7,81.4,NULL,0),
(48171020,24,3571.9,-5148.2,81.6,NULL,0),
(48171020,25,3569.2,-5160.1,81.2,NULL,0),
(48171020,26,3561.9,-5169.7,81.3,NULL,0),
(48171020,27,3551.1,-5175.3,81.4,NULL,0),
(48171020,28,3539.0,-5175.8,81.5,NULL,0),
(48171020,29,3527.8,-5171.2,81.8,NULL,0),
(48171020,30,3519.6,-5162.2,81.4,NULL,0),
(48171020,31,3516.0,-5150.7,81.6,NULL,0),
(48171020,32,3517.5,-5138.6,81.7,NULL,0),
(48171020,33,3524.1,-5128.4,81.9,NULL,0),
(48171020,34,3520.9,-5117.8,82.3,NULL,0),
(48171020,35,3514.1,-5092.4,82.4,NULL,0),
(48171020,36,3505.6,-5067.1,84.5,NULL,0),
(48171020,37,3498.9,-5049.3,85.9,NULL,0),
(48171020,38,3495.5,-5031.6,86.8,NULL,0),
(48171020,39,3498.9,-5049.3,85.9,NULL,0),
(48171020,40,3505.6,-5067.1,84.5,NULL,0),
(48171020,41,3514.1,-5092.4,82.4,NULL,0);
DELETE FROM `creature_addon` WHERE `guid`=48171020;
INSERT INTO `creature_addon` (`guid`,`PathId`,`SheathState`) VALUES (48171020,48171020,1);
UPDATE `creature` SET `MovementType`=2,`wander_distance`=0 WHERE `guid`=48171020 AND `id`=239942;
