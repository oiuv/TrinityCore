-- Every quest with a start item gets ProvidedItemCount 1 where it is 0 (fmob-1219 r2, 19 Dec 2026). Dev logged
-- "has `StartItem` = N but `ProvidedItemCount` = 0, set to 1 but need fix in DB" for 349 quests at each start; the server
-- already uses 1 for them, so nothing changes in game, only the log. Quests with no quest_template_addon row get one.
-- Safe to run again.
INSERT INTO `quest_template_addon` (`ID`,`ProvidedItemCount`)
SELECT q.`ID`, 1 FROM `quest_template` q
LEFT JOIN `quest_template_addon` a ON a.`ID` = q.`ID`
WHERE q.`StartItem` <> 0 AND a.`ID` IS NULL;
UPDATE `quest_template_addon` a JOIN `quest_template` q ON q.`ID` = a.`ID`
SET a.`ProvidedItemCount` = 1
WHERE q.`StartItem` <> 0 AND a.`ProvidedItemCount` = 0;
