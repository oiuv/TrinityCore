-- Umbrinoth (259913) loot from wowsims/forever tools/database/overrides/raid_boss_drops.go (main, 19 Dec; MIT, credit in
-- NOTICE.md): 278926 Fallen World Girdle, 278951 Darklash Girdle, 278970 Legwraps of Gathering Flame, 278973 Warhide Vest,
-- 278986 Defiance Waistcord, 278988 Legionmaster's Handgrips. wowsims says his list is still incomplete, so our other
-- best-guess items stay on his list 48181822. 278951 was a best guess on Sonya's list 48181821 (world 2026_12_16_86) and moves
-- to Umbrinoth. Both lists are re-split into two equal groups (world 2026_12_19_82: 2 different items per kill). Item rows in
-- hotfixes 2026_12_17_93. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `ItemType`=0 AND ((`Entry`=48181821 AND `Item`=278951) OR (`Entry`=48181822 AND `Item` IN (278926,278951,278973,278986)));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181822,0,278926,0,0,1,1,1,1,'Umbrinoth: Fallen World Girdle (wowsims)'),
(48181822,0,278951,0,0,1,1,1,1,'Umbrinoth: Darklash Girdle (wowsims)'),
(48181822,0,278973,0,0,1,1,1,1,'Umbrinoth: Warhide Vest (wowsims)'),
(48181822,0,278986,0,0,1,1,1,1,'Umbrinoth: Defiance Waistcord (wowsims)');
UPDATE `reference_loot_template` SET `Comment`=REPLACE(`Comment`,'(BEST GUESS)','(wowsims)') WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item` IN (278970,278988);
UPDATE `reference_loot_template` AS `r`
JOIN (SELECT `Entry`,`ItemType`,`Item`,ROW_NUMBER() OVER (PARTITION BY `Entry` ORDER BY `Item`) AS `rn`
      FROM `reference_loot_template` WHERE `Entry` IN (48181821,48181822) AND `ItemType`=0) AS `x`
  ON `x`.`Entry`=`r`.`Entry` AND `x`.`ItemType`=`r`.`ItemType` AND `x`.`Item`=`r`.`Item`
SET `r`.`GroupId`=IF(`x`.`rn` % 2 = 1, 1, 2);
