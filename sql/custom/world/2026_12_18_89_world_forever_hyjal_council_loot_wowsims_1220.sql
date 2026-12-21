-- Hyjal Summit, Council of Thorns (list 48181816): drops from wowsims/forever 640a4bc3d "Raid loot from the Council of Thorns"
-- (tools/database/overrides/raid_boss_drops.go, MIT, credit wowsims). 278506 was already on the list. Item rows exist
-- (hotfixes 2026_12_13_84). 278411 Legplates of Predatory Instinct moves here from Tracker Stillwind (48181806): we had it
-- there from the wowtbc.gg tables (2026_12_12_87); wowsims never listed it for Stillwind and now names the Council.
-- Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181806 AND `Item` = 278411;
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181816 AND `Item` IN (278392, 278411, 278459);
INSERT INTO `reference_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(48181816,0,278392,0,0,1,1,1,1,'Council of Thorns: Grovemender''s Cinch (wowsims)'),
(48181816,0,278411,0,0,1,1,1,1,'Council of Thorns: Legplates of Predatory Instinct (wowsims)'),
(48181816,0,278459,0,0,1,1,1,1,'Council of Thorns: Direclaw Greaves (wowsims)');
