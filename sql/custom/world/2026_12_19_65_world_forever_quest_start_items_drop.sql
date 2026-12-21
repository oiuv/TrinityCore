-- Quest-starting items that could not drop from one creature (fixq12-1219).
-- A loot row with QuestRequired 1 only drops for a player who already has a quest needing the item. These two items START
-- their quest (client StartQuestID) and are its only objective, so from these creatures they never dropped. Every other
-- creature that drops them already has QuestRequired 0. The core still hides a quest-starting item once its quest is taken,
-- finished or handed in (LootItem::ItemAllowedForPlayer).
--   13140 Blood Red Key -> 5202 A Strange Red Key: Ur'dan 14522 (QuestRequired 0 on 7114, 7118, 7120, 9862, 14523).
--   280459 Crystal Infused Scale -> 87494 Microcrystal Contamination: Young Diemetradon 279811 (0 on 6505, 6506, 9164).
-- Not changed: 268540 Bloodied Insignia (95195) and 278398 Excavation Tools (86613) are the collect objectives; their quests
-- start from 268535 and 278049, which already drop with QuestRequired 0.
UPDATE `creature_loot_template` SET `QuestRequired` = 0 WHERE `ItemType` = 0 AND `Entry` = 14522 AND `Item` = 13140;
UPDATE `creature_loot_template` SET `QuestRequired` = 0 WHERE `ItemType` = 0 AND `Entry` = 279811 AND `Item` = 280459;
