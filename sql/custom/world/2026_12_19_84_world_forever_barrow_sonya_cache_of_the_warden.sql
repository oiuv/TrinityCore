-- Sonya Darkhallow (259912) loot from wowsims/forever 3b298016f (19 Dec, tools/database/overrides/raid_boss_drops.go, MIT,
-- credit in NOTICE.md). On live her loot is in the Cache of the Warden, the chest her death leaves: 269027, 278957, 278976,
-- 278977, 278979, 278980, 278981 and the Corrupted Leggings tokens 279037 (Warden), 279038 (Sentinel), 279039 (Harbinger).
-- The chest's object id is not known yet, so the loot stays on her body. The seven items were already on her list 48181821
-- (best guesses, world 2026_12_14_89): only comments change; 278978 and 279503 stay as best guesses (wowsims marks her loot
-- incomplete). The leggings token drops one per kill, like Ravus's gloves token (world 2026_12_16_83). Safe to run again.
UPDATE `reference_loot_template` SET `Comment`=CONCAT('Sonya Darkhallow: ',SUBSTRING_INDEX(SUBSTRING_INDEX(`Comment`,': ',-1),' (',1),' (wowsims, Cache of the Warden)')
WHERE `Entry`=48181821 AND `ItemType`=0 AND `Item` IN (269027,278957,278976,278977,278979,278980,278981);
DELETE FROM `creature_loot_template` WHERE `Entry`=259912 AND `ItemType`=0 AND `Item` IN (279037,279038,279039);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(259912,0,279037,0,0,1,1,1,1,'Sonya Darkhallow: Corrupted Leggings of the Warden (wowsims, Cache of the Warden; one token per kill)'),
(259912,0,279038,0,0,1,1,1,1,'Sonya Darkhallow: Corrupted Leggings of the Sentinel (wowsims, Cache of the Warden; one token per kill)'),
(259912,0,279039,0,0,1,1,1,1,'Sonya Darkhallow: Corrupted Leggings of the Harbinger (wowsims, Cache of the Warden; one token per kill)');
UPDATE `creature_loot_template` SET `Comment`='Sonya Darkhallow: 2 different items from the list each kill (wowsims Cache of the Warden + 2 best guesses)' WHERE `Entry`=259912 AND `ItemType`=1 AND `Item`=48181821;
