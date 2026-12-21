-- Hyjal Summit, Valdrus Blackthorne (250079, LootID 8387015): wowsims c0ee17347 tools/database/overrides/raid_boss_drops.go
-- (MIT, see NOTICE.md) lists 278488 Thaloruun, Crown of the Wild King as one of his normal drops. It was a separate 25% drop
-- (2026_12_11_80, chance guessed from its name); it now sits on his list 48181817 like his other items. Safe to run again.
DELETE FROM `creature_loot_template` WHERE `Entry` = 8387015 AND `ItemType` = 0 AND `Item` = 278488;
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181817 AND `ItemType` = 0 AND `Item` = 278488;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181817,0,278488,0,0,1,1,1,1,'Valdrus Blackthorne: Thaloruun, Crown of the Wild King (wowsims)');
