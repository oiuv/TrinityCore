-- Raid boss drops new in wowsims/forever 90ac63429 (17 Dec, tools/database/overrides/raid_boss_drops.go, MIT, credit in NOTICE.md):
-- Council of Thorns 278522 Footpads of the Sisterhood (list 48181816), Valdrus Blackthorne 250079 280205 Cloak of Wild Majesty (list
-- 48181817, LootID 8387015). Darlissa 259906 278916 Waistguard of Hidden Splendor and 278964 Darlissa's Embrace were already on her
-- list 48181819 as best guesses (world 2026_12_14_89); wowsims now confirms them, so only their comments change. Item rows exist
-- (hotfixes 2026_12_13_84, 2026_12_13_89, 2026_12_15_83). Safe to run again.
DELETE FROM `reference_loot_template` WHERE `ItemType`=0 AND ((`Entry`=48181816 AND `Item`=278522) OR (`Entry`=48181817 AND `Item`=280205));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181816,0,278522,0,0,1,1,1,1,'Council of Thorns: Footpads of the Sisterhood (wowsims)'),
(48181817,0,280205,0,0,1,1,1,1,'Valdrus Blackthorne: Cloak of Wild Majesty (wowsims)');
UPDATE `reference_loot_template` SET `Comment`='Darlissa: Waistguard of Hidden Splendor (wowsims)' WHERE `Entry`=48181819 AND `ItemType`=0 AND `Item`=278916;
UPDATE `reference_loot_template` SET `Comment`='Darlissa: Darlissa''s Embrace (wowsims)' WHERE `Entry`=48181819 AND `ItemType`=0 AND `Item`=278964;
