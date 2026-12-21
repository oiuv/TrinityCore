-- Raid boss loot: no item twice from one kill. The best-guess and wowsims lists that give 2 items per kill (references
-- 48181800, 48181801, 48181802, 48181804, 48181808 Hyjal; 48181819 Darlissa, 48181820 Del'lynar, 48181821 Sonya, 48181822
-- Umbrinoth) rolled one group twice, so the same item could drop twice (r63 dev check: 278678 x2 from Umbrinoth). Each list is
-- now split into two equal-chance groups (items in id order, alternating), and the boss rolls the list once: one item from each
-- group, so still 2 items and never the same one twice. Rerun it after adding items to a list to balance the groups again.
-- Safe to run again.
UPDATE `reference_loot_template` AS `r`
JOIN (SELECT `Entry`,`ItemType`,`Item`,ROW_NUMBER() OVER (PARTITION BY `Entry` ORDER BY `Item`) AS `rn`
      FROM `reference_loot_template`
      WHERE `Entry` IN (48181800,48181801,48181802,48181804,48181808,48181819,48181820,48181821,48181822) AND `ItemType`=0) AS `x`
  ON `x`.`Entry`=`r`.`Entry` AND `x`.`ItemType`=`r`.`ItemType` AND `x`.`Item`=`r`.`Item`
SET `r`.`GroupId`=IF(`x`.`rn` % 2 = 1, 1, 2);
UPDATE `creature_loot_template` SET `MinCount`=1, `MaxCount`=1, `Comment`=REPLACE(`Comment`,'2 item(s)','2 different items')
WHERE `ItemType`=1 AND `Item` IN (48181800,48181801,48181802,48181804,48181808,48181819,48181820,48181821,48181822) AND `MinCount`=2 AND `MaxCount`=2;
