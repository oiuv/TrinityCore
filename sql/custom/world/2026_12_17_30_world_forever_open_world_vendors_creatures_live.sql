-- Open-world vendors as live Forever (EG Link vendors, 71346/71427). Safe to run again.
-- Live: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf vendors.

-- 1) Alliance PvP vendors: live sells these Premier pieces; ours had the rest of the sets but not these (the Horde vendors
--    already sell theirs). Cost (marks + honor) = the ItemExtendedCost row with live's exact price; where two rows match,
--    the one these vendors already use.
DELETE FROM `npc_vendor` WHERE `entry` IN (12792,12777) AND `item` IN (272453,272454,272455,272456,272457,272458,272459,272680,272670,272705,272711,272730,272732,273369,273370,273371,273375,273378,273379,273380) AND `type`=1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(12792,340,272453,0,0,11583,1,NULL,0,0,0), -- Premier Magus Footwraps: 10 item 274895 + 7500 Honor Points
(12792,341,272454,0,0,11579,1,NULL,0,0,0), -- Premier Magus Cuffs: 10 item 20558 + 4500 Honor Points
(12792,342,272455,0,0,11580,1,NULL,0,0,0), -- Premier Magus Gloves: 10 item 20558 + 7500 Honor Points
(12792,343,272456,0,0,11581,1,NULL,0,0,0), -- Premier Magus Belt: 10 item 20559 + 6000 Honor Points
(12792,344,272457,0,0,11575,1,NULL,0,0,0), -- Premier Magus Hood: 15 item 20560 + 9000 Honor Points
(12792,345,272458,0,0,11582,1,NULL,0,0,0), -- Premier Magus Pants: 15 item 20558 + 9000 Honor Points
(12792,346,272459,0,0,11578,1,NULL,0,0,0), -- Premier Magus Robes: 15 item 20559 + 9350 Honor Points
(12792,347,272680,0,0,11576,1,NULL,0,0,0), -- Premier Magus Mantle: 10 item 20559 + 6350 Honor Points
(12777,370,272670,0,0,11576,1,NULL,0,0,0), -- Premier Lunarhide Shoulders: 10 item 20559 + 6350 Honor Points
(12777,371,272705,0,0,11583,1,NULL,0,0,0), -- Premier Beasthide Footwraps: 10 item 274895 + 7500 Honor Points
(12777,372,272711,0,0,11581,1,NULL,0,0,0), -- Premier Beasthide Girdle: 10 item 20559 + 6000 Honor Points
(12777,373,272730,0,0,11578,1,NULL,0,0,0), -- Premier Beasthide Tunic: 15 item 20559 + 9350 Honor Points
(12777,374,272732,0,0,11576,1,NULL,0,0,0), -- Premier Beasthide Epaulets: 10 item 20559 + 6350 Honor Points
(12777,375,273369,0,0,11581,1,NULL,0,0,0), -- Premier Lunarhide Girdle: 10 item 20559 + 6000 Honor Points
(12777,376,273370,0,0,11583,1,NULL,0,0,0), -- Premier Lunarhide Footwraps: 10 item 274895 + 7500 Honor Points
(12777,377,273371,0,0,11578,1,NULL,0,0,0), -- Premier Lunarhide Tunic: 15 item 20559 + 9350 Honor Points
(12777,378,273375,0,0,11576,1,NULL,0,0,0), -- Premier Dreamhide Shoulders: 10 item 20559 + 6350 Honor Points
(12777,379,273378,0,0,11581,1,NULL,0,0,0), -- Premier Dreamhide Girdle: 10 item 20559 + 6000 Honor Points
(12777,380,273379,0,0,11583,1,NULL,0,0,0), -- Premier Dreamhide Footwraps: 10 item 274895 + 7500 Honor Points
(12777,381,273380,0,0,11578,1,NULL,0,0,0); -- Premier Dreamhide Tunic: 15 item 20559 + 9350 Honor Points

-- 2) Khole Jinglepocket (Ironforge, Winter Veil) sells the two Winter Veil patterns on live, 50 silver each, like the Horde vendor 23010.
DELETE FROM `npc_vendor` WHERE `entry`=13435 AND `item` IN (34262,34319) AND `type`=1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(13435,11,34262,0,0,0,1,NULL,0,0,0), -- Pattern: Winter Boots
(13435,12,34319,0,0,0,1,NULL,0,0,0); -- Pattern: Red Winter Clothes

-- 3) Creatures as live (creature_details / combat logs):
UPDATE `creature_template` SET `unit_class`=8 WHERE `entry`=5385; -- Watcher Mahar Ba: mage on live (was warrior)
DELETE FROM `creature_template_model` WHERE `CreatureID`=15760;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(15760,0,15713,1,1,0),(15760,1,1520,1,1,0); -- Winter Reveler: live models (ours 15750/15752 from a later expansion)
DELETE FROM `creature_classic_level` WHERE `entry`=237733;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (237733,49,50); -- Blackmaw Den Watcher: live 49-50 (11 sightings), ours 49
