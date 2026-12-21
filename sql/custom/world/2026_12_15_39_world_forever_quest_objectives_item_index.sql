-- 2026_12_15_43 (quest drop tooltips) matches every quest-only loot drop to the quest objective that asks for its item. world
-- quest_objectives has no index on the objective's item (only its ID), so without one MySQL/MariaDB can walk all ~17k item
-- objectives for every creature row: on some setups the update ran for over an hour and looked stuck. This file is numbered so
-- it runs BEFORE _43 on installs that have not applied _43 yet; with the index _43 takes well under a second.
-- Safe to run again (adds the index only when it is missing); works on MySQL 8 and MariaDB.
SET @qo_idx := (SELECT COUNT(*) FROM `information_schema`.`STATISTICS`
  WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'quest_objectives' AND `INDEX_NAME` = 'idx_type_object');
SET @qo_sql := IF(@qo_idx = 0, 'ALTER TABLE `quest_objectives` ADD INDEX `idx_type_object` (`Type`, `ObjectID`)', 'DO 0');
PREPARE qo_stmt FROM @qo_sql;
EXECUTE qo_stmt;
DEALLOCATE PREPARE qo_stmt;
