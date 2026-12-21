-- The epic PvP mounts of Lieutenant Karter (12783, Stormwind) and Raider Bork (12796, Orgrimmar) need Rank 11 as on live.
-- The vendor rows had no condition, so anyone with the gold could buy them. PlayerCondition 156249 is the client's own
-- "Requires Commander / Lieutenant General (Rank 11)", next to the ones the Premier Emboldened seals use (156246-156251).
-- The price needs no change: 100 gold is the BuyPrice of all eight mounts in ItemSparse.db2.
-- Source: Wowhead Forever (both vendors' Sells tabs and the item tooltips: "Requires Commander / Lieutenant General (Rank 11)")
--   and the client's PlayerCondition.db2 / ItemSparse.db2. Safe to run twice.
-- Black War Steed Bridle, Reins of the Black War Tiger, Black Battlestrider, Black War Ram
UPDATE `npc_vendor` SET `PlayerConditionID`=156249 WHERE `entry`=12783 AND `item` IN (18241,18242,18243,18244);
-- Horn of the Black War Wolf, Whistle of the Black War Raptor, Black War Kodo, Red Skeletal Warhorse
UPDATE `npc_vendor` SET `PlayerConditionID`=156249 WHERE `entry`=12796 AND `item` IN (18245,18246,18247,18248);
