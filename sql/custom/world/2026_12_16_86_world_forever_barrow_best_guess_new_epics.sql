-- Barrow Deeps BEST GUESS loot (library RAID-GUESSES-1216.md): two live epics that turned up in the live hotfix cache on 17 Dec with
-- no known boss. 278951 Darklash Girdle (mail) goes on Sonya Darkhallow's list 48181821, 278985 Felbrand (fel sword) on Umbrinoth's
-- list 48181822. Each list still gives 2 items per kill. 278924 Mooncrusher Handguards (druid leather) is left to the Hyjal Summit
-- lists. Item rows in hotfixes 2026_12_15_89. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `ItemType`=0 AND ((`Entry`=48181821 AND `Item`=278951) OR (`Entry`=48181822 AND `Item`=278985));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181821,0,278951,0,0,1,1,1,1,'Sonya Darkhallow: Darklash Girdle (BEST GUESS)'),
(48181822,0,278985,0,0,1,1,1,1,'Umbrinoth: Felbrand (BEST GUESS)');
