-- Barrow Deeps BEST GUESS loot (library RAID-GUESSES-1216.md): three fel/doom themed live epics that turned up in the live hotfix
-- cache on 17 Dec with no known boss go on Umbrinoth's list 48181822 (the demon lord, Mark of Doom): 278613 Pit Lord Pauldrons
-- (plate), 278655 Felclaw Gauntlets (mail), 278956 Doomseer Breastplate (plate). The list still gives 2 items per kill. Item rows
-- in hotfixes 2026_12_17_91. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item` IN (278613,278655,278956);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181822,0,278613,0,0,1,1,1,1,'Umbrinoth: Pit Lord Pauldrons (BEST GUESS)'),
(48181822,0,278655,0,0,1,1,1,1,'Umbrinoth: Felclaw Gauntlets (BEST GUESS)'),
(48181822,0,278956,0,0,1,1,1,1,'Umbrinoth: Doomseer Breastplate (BEST GUESS)');
