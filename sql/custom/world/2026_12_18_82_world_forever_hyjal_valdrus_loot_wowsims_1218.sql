-- Hyjal Summit, Valdrus Blackthorne (250079, LootID 8387015, list 48181817): four more drops from wowsims c0ee17347
-- tools/database/overrides/raid_boss_drops.go (MIT, see NOTICE.md). Item rows are already in hotfixes 2026_12_13_84 and
-- 2026_12_15_80. The list still gives 1 item per kill, equal chance. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181817 AND `ItemType` = 0 AND `Item` IN (278486,280209,280211,280212);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181817,0,278486,0,0,1,1,1,1,'Valdrus Blackthorne: Mortal King Legguards (wowsims)'),
(48181817,0,280209,0,0,1,1,1,1,'Valdrus Blackthorne: Gloves of Stolen Divinity (wowsims)'),
(48181817,0,280211,0,0,1,1,1,1,'Valdrus Blackthorne: Bracers of Borrowed Power (wowsims)'),
(48181817,0,280212,0,0,1,1,1,1,'Valdrus Blackthorne: Band of Fallen Ambition (wowsims)');
