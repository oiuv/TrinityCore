-- 2882 Cuergo's Gold starts from Cuergo's Treasure Map 9254, made by joining the three map fragments 9251/9252/9253 (spell 11438)
-- that come from Pirate's Footlocker 9276. Live drop rates (Wowhead WoW Forever, read 2026-12-19, 8619 footlockers opened and
-- 33k-42k kills per pirate): Kregg Keelhaul 59.4 % (we had no row), Southsea pirates about 5.2 % (we had 8 %), fragments about
-- 19 % each (we had 22-23 %).
DELETE FROM `creature_loot_template` WHERE `Entry`=8203 AND `Item`=9276 AND `ItemType`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8203,0,9276,59.4,0,1,0,1,1,'Kregg Keelhaul - Pirate''s Footlocker (WoW Forever live 59.4 %)');
UPDATE `creature_loot_template` SET `Chance`=5.1, `Comment`='WoW Forever live 5.1 %' WHERE `Entry`=7855 AND `Item`=9276 AND `ItemType`=0;
UPDATE `creature_loot_template` SET `Chance`=5.2, `Comment`='WoW Forever live 5.2 %' WHERE `Entry` IN (7856,7858) AND `Item`=9276 AND `ItemType`=0;
UPDATE `creature_loot_template` SET `Chance`=5.0, `Comment`='WoW Forever live 5.0 %' WHERE `Entry`=7857 AND `Item`=9276 AND `ItemType`=0;
UPDATE `creature_loot_template` SET `Chance`=5.3, `Comment`='WoW Forever live 5.3 %' WHERE `Entry`=15685 AND `Item`=9276 AND `ItemType`=0;
UPDATE `item_loot_template` SET `Chance`=18.8 WHERE `Entry`=9276 AND `Item`=9251 AND `ItemType`=0;
UPDATE `item_loot_template` SET `Chance`=18.4 WHERE `Entry`=9276 AND `Item`=9252 AND `ItemType`=0;
UPDATE `item_loot_template` SET `Chance`=19.1 WHERE `Entry`=9276 AND `Item`=9253 AND `ItemType`=0;
