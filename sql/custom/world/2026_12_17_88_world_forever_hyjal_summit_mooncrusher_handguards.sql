-- Hyjal Summit: 278924 Mooncrusher Handguards (live epic, item level 72, leather hands, feral druid look; item rows in
-- hotfixes 2026_12_15_89) has no known boss. BEST GUESS: the Council of Thorns list 48181816, for Baelin Ashleaf, the
-- council's feral druid (Wowhead lists no drops for him yet). Same group as the rest of the list (equal chance). Logged in
-- RAID-GUESSES-1216.md. Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181816 AND `Item` = 278924;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181816,0,278924,0,0,1,1,1,1,'Council of Thorns: Mooncrusher Handguards (best guess: Baelin, feral druid)');
