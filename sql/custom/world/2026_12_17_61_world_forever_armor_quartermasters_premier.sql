-- Classic 1.60: the Armor Quartermasters sell what they sell on live: the level 55 Premier blue PvP gear and the
-- Premier Emboldened seals, nothing else.
--   Captain Dirgehammer (12777, Alliance, Stormwind) and Lady Palanseer (12792, Horde, Orgrimmar) each get the 120
--   Premier blues of their faction (every class set, 6 pieces, plus its Premier belt and bracers; Alliance sets are the
--   "Lieutenant Commander's ..." item sets, Horde the "Champion's ..." ones) and the 8 seals: 128 rows each.
--   The old ranked level 51-60 blues and the Marshal's/Warlord's epics (re-added by
--   2026_11_05_99_world_forever_restore_forever_quest_data.sql) are no longer sold on live.
--   Costs per slot as on live: head 11575, shoulder 11576, chest 11578, wrist 11579, hands 11580, waist 11581,
--   legs 11582, feet 11583 (95 marks + 59,200 honor for a full set).
--   Horde seals get the same PvP rank PlayerConditions the Alliance seals already have (156246-156251; their failure
--   texts name both factions' ranks, e.g. 'Requires Knight-Captain / Legionnaire (Rank 8)').
--   272491 Premier Chain Headguard (Horde hunter, item set 361) exists only in hotfixes.item_sparse.
-- Source: the two vendors on the live WoW Forever realms (Premier sets and seals only; marks and honor per slot as in
--   LepreStore's in-game vendor check of 2026-11-16) and the client data: ItemSparse.db2 + hotfixes.item_sparse
--   (Premier blues: quality 3, required level 55, class-restricted), ItemSet.db2 (set pieces; the set name gives the
--   faction), PlayerCondition.db2 (seal rank conditions 156246-156251).
DELETE FROM `npc_vendor` WHERE `entry` IN (12777,12792);

-- Captain Dirgehammer (Alliance)
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(12777,0,272738,0,0,11575,1,NULL,0,0,0), -- Premier Plate Helm
(12777,1,272739,0,0,11578,1,NULL,0,0,0), -- Premier Plate Chestguard
(12777,2,272740,0,0,11582,1,NULL,0,0,0), -- Premier Plate Leggings
(12777,3,272741,0,0,11576,1,NULL,0,0,0), -- Premier Plate Pauldrons
(12777,4,272717,0,0,11580,1,NULL,0,0,0), -- Premier Plate Gauntlets
(12777,5,272716,0,0,11583,1,NULL,0,0,0), -- Premier Plate Boots
(12777,6,272828,0,0,11579,1,NULL,0,0,0), -- Premier Plate Wristguards
(12777,7,273325,0,0,11581,1,NULL,0,0,0), -- Premier Plate Girdle
(12777,8,272743,0,0,11575,1,NULL,0,0,0), -- Premier Chevalier Headguard
(12777,9,272742,0,0,11578,1,NULL,0,0,0), -- Premier Chevalier Breastplate
(12777,10,272744,0,0,11582,1,NULL,0,0,0), -- Premier Chevalier Leggings
(12777,11,272745,0,0,11576,1,NULL,0,0,0), -- Premier Chevalier Shoulders
(12777,12,272719,0,0,11580,1,NULL,0,0,0), -- Premier Chevalier Gauntlets
(12777,13,272718,0,0,11583,1,NULL,0,0,0), -- Premier Chevalier Sabatons
(12777,14,272721,0,0,11579,1,NULL,0,0,0), -- Premier Chevalier Armsplints
(12777,15,272720,0,0,11581,1,NULL,0,0,0), -- Premier Chevalier Cinch
(12777,16,272854,0,0,11575,1,NULL,0,0,0), -- Premier Luminous Headguard
(12777,17,272852,0,0,11578,1,NULL,0,0,0), -- Premier Luminous Breastplate
(12777,18,272853,0,0,11582,1,NULL,0,0,0), -- Premier Luminous Leggings
(12777,19,272855,0,0,11576,1,NULL,0,0,0), -- Premier Luminous Shoulders
(12777,20,273363,0,0,11580,1,NULL,0,0,0), -- Premier Luminous Gauntlets
(12777,21,273365,0,0,11583,1,NULL,0,0,0), -- Premier Luminous Sabatons
(12777,22,273364,0,0,11579,1,NULL,0,0,0), -- Premier Luminous Armsplints
(12777,23,273366,0,0,11581,1,NULL,0,0,0), -- Premier Luminous Cinch
(12777,24,272737,0,0,11575,1,NULL,0,0,0), -- Premier Chainmail Helmet
(12777,25,272734,0,0,11578,1,NULL,0,0,0), -- Premier Chainmail Hauberk
(12777,26,272735,0,0,11582,1,NULL,0,0,0), -- Premier Chainmail Leggings
(12777,27,272736,0,0,11576,1,NULL,0,0,0), -- Premier Chainmail Pauldrons
(12777,28,272715,0,0,11580,1,NULL,0,0,0), -- Premier Chainmail Gauntlets
(12777,29,272713,0,0,11583,1,NULL,0,0,0), -- Premier Chainmail Boots
(12777,30,272830,0,0,11579,1,NULL,0,0,0), -- Premier Chainmail Armguards
(12777,31,272712,0,0,11581,1,NULL,0,0,0), -- Premier Chainmail Girdle
(12777,32,272727,0,0,11575,1,NULL,0,0,0), -- Premier Leather Veil
(12777,33,272726,0,0,11578,1,NULL,0,0,0), -- Premier Leather Armor
(12777,34,272728,0,0,11582,1,NULL,0,0,0), -- Premier Leather Legguards
(12777,35,272729,0,0,11576,1,NULL,0,0,0), -- Premier Leather Spaulders
(12777,36,272708,0,0,11580,1,NULL,0,0,0), -- Premier Leather Gauntlets
(12777,37,272704,0,0,11583,1,NULL,0,0,0), -- Premier Leather Boots
(12777,38,272706,0,0,11579,1,NULL,0,0,0), -- Premier Leather Bracers
(12777,39,272710,0,0,11581,1,NULL,0,0,0), -- Premier Leather Belt
(12777,40,272677,0,0,11575,1,NULL,0,0,0), -- Premier Mooncloth Hood
(12777,41,273448,0,0,11578,1,NULL,0,0,0), -- Premier Mooncloth Robes
(12777,42,273447,0,0,11582,1,NULL,0,0,0), -- Premier Mooncloth Leggings
(12777,43,272678,0,0,11576,1,NULL,0,0,0), -- Premier Mooncloth Mantle
(12777,44,273445,0,0,11580,1,NULL,0,0,0), -- Premier Mooncloth Gloves
(12777,45,273443,0,0,11583,1,NULL,0,0,0), -- Premier Mooncloth Boots
(12777,46,273444,0,0,11579,1,NULL,0,0,0), -- Premier Mooncloth Cuffs
(12777,47,273449,0,0,11581,1,NULL,0,0,0), -- Premier Mooncloth Cord
(12777,48,272814,0,0,11575,1,NULL,0,0,0), -- Premier Voidcloth Diadem
(12777,49,272816,0,0,11578,1,NULL,0,0,0), -- Premier Voidcloth Robes
(12777,50,272815,0,0,11582,1,NULL,0,0,0), -- Premier Voidcloth Leggings
(12777,51,272817,0,0,11576,1,NULL,0,0,0), -- Premier Voidcloth Amice
(12777,52,272812,0,0,11580,1,NULL,0,0,0), -- Premier Voidcloth Gloves
(12777,53,272810,0,0,11583,1,NULL,0,0,0), -- Premier Voidcloth Boots
(12777,54,272811,0,0,11579,1,NULL,0,0,0), -- Premier Voidcloth Cuffs
(12777,55,272813,0,0,11581,1,NULL,0,0,0), -- Premier Voidcloth Cord
(12777,56,274196,0,0,11575,1,NULL,0,0,0), -- Premier Flatmail Headguard
(12777,57,274194,0,0,11578,1,NULL,0,0,0), -- Premier Flatmail Hauberk
(12777,58,274180,0,0,11582,1,NULL,0,0,0), -- Premier Flatmail Leggings
(12777,59,274181,0,0,11576,1,NULL,0,0,0), -- Premier Flatmail Shoulders
(12777,60,274177,0,0,11580,1,NULL,0,0,0), -- Premier Flatmail Grips
(12777,61,274192,0,0,11583,1,NULL,0,0,0), -- Premier Flatmail Greaves
(12777,62,274182,0,0,11579,1,NULL,0,0,0), -- Premier Flatmail Wristguards
(12777,63,274214,0,0,11581,1,NULL,0,0,0), -- Premier Flatmail Girdle
(12777,64,274218,0,0,11575,1,NULL,0,0,0), -- Premier Linkmail Helm
(12777,65,274219,0,0,11578,1,NULL,0,0,0), -- Premier Linkmail Chestpiece
(12777,66,274221,0,0,11582,1,NULL,0,0,0), -- Premier Linkmail Legguards
(12777,67,274222,0,0,11576,1,NULL,0,0,0), -- Premier Linkmail Pauldrons
(12777,68,274220,0,0,11580,1,NULL,0,0,0), -- Premier Linkmail Vices
(12777,69,274217,0,0,11583,1,NULL,0,0,0), -- Premier Linkmail Walkers
(12777,70,274223,0,0,11579,1,NULL,0,0,0), -- Premier Linkmail Wristguards
(12777,71,274224,0,0,11581,1,NULL,0,0,0), -- Premier Linkmail Girdle
(12777,72,274178,0,0,11575,1,NULL,0,0,0), -- Premier Scalemail Helm
(12777,73,274179,0,0,11578,1,NULL,0,0,0), -- Premier Scalemail Chestpiece
(12777,74,274195,0,0,11582,1,NULL,0,0,0), -- Premier Scalemail Legguards
(12777,75,274197,0,0,11576,1,NULL,0,0,0), -- Premier Scalemail Pauldrons
(12777,76,274193,0,0,11580,1,NULL,0,0,0), -- Premier Scalemail Vices
(12777,77,274176,0,0,11583,1,NULL,0,0,0), -- Premier Scalemail Walkers
(12777,78,274215,0,0,11579,1,NULL,0,0,0), -- Premier Scalemail Wristguards
(12777,79,274225,0,0,11581,1,NULL,0,0,0), -- Premier Scalemail Girdle
(12777,80,272725,0,0,11575,1,NULL,0,0,0), -- Premier Silk Crown
(12777,81,272722,0,0,11578,1,NULL,0,0,0), -- Premier Silk Raiment
(12777,82,272723,0,0,11582,1,NULL,0,0,0), -- Premier Silk Leggings
(12777,83,272724,0,0,11576,1,NULL,0,0,0), -- Premier Silk Spaulders
(12777,84,272703,0,0,11580,1,NULL,0,0,0), -- Premier Silk Gloves
(12777,85,272701,0,0,11583,1,NULL,0,0,0), -- Premier Silk Boots
(12777,86,272702,0,0,11579,1,NULL,0,0,0), -- Premier Silk Cuffs
(12777,87,272700,0,0,11581,1,NULL,0,0,0), -- Premier Silk Sash
(12777,88,272671,0,0,11575,1,NULL,0,0,0), -- Premier Dreadweave Cowl
(12777,89,272800,0,0,11578,1,NULL,0,0,0), -- Premier Dreadweave Robe
(12777,90,272657,0,0,11582,1,NULL,0,0,0), -- Premier Dreadweave Legguards
(12777,91,272801,0,0,11576,1,NULL,0,0,0), -- Premier Dreadweave Mantle
(12777,92,272796,0,0,11580,1,NULL,0,0,0), -- Premier Dreadweave Gloves
(12777,93,272794,0,0,11583,1,NULL,0,0,0), -- Premier Dreadweave Boots
(12777,94,272795,0,0,11579,1,NULL,0,0,0), -- Premier Dreadweave Bracers
(12777,95,272797,0,0,11581,1,NULL,0,0,0), -- Premier Dreadweave Belt
(12777,96,272733,0,0,11575,1,NULL,0,0,0), -- Premier Beasthide Shroud
(12777,97,272730,0,0,11578,1,NULL,0,0,0), -- Premier Beasthide Tunic
(12777,98,272731,0,0,11582,1,NULL,0,0,0), -- Premier Beasthide Leggings
(12777,99,272732,0,0,11576,1,NULL,0,0,0), -- Premier Beasthide Epaulets
(12777,100,272709,0,0,11580,1,NULL,0,0,0), -- Premier Beasthide Gloves
(12777,101,272705,0,0,11583,1,NULL,0,0,0), -- Premier Beasthide Footwraps
(12777,102,272707,0,0,11579,1,NULL,0,0,0), -- Premier Beasthide Armsplints
(12777,103,272711,0,0,11581,1,NULL,0,0,0), -- Premier Beasthide Girdle
(12777,104,273374,0,0,11575,1,NULL,0,0,0), -- Premier Dreamhide Headguard
(12777,105,273380,0,0,11578,1,NULL,0,0,0), -- Premier Dreamhide Tunic
(12777,106,273373,0,0,11582,1,NULL,0,0,0), -- Premier Dreamhide Leggings
(12777,107,273375,0,0,11576,1,NULL,0,0,0), -- Premier Dreamhide Shoulders
(12777,108,273377,0,0,11580,1,NULL,0,0,0), -- Premier Dreamhide Gloves
(12777,109,273379,0,0,11583,1,NULL,0,0,0), -- Premier Dreamhide Footwraps
(12777,110,272834,0,0,11579,1,NULL,0,0,0), -- Premier Dreamhide Armsplints
(12777,111,273378,0,0,11581,1,NULL,0,0,0), -- Premier Dreamhide Girdle
(12777,112,272669,0,0,11575,1,NULL,0,0,0), -- Premier Lunarhide Headguard
(12777,113,273371,0,0,11578,1,NULL,0,0,0), -- Premier Lunarhide Tunic
(12777,114,272656,0,0,11582,1,NULL,0,0,0), -- Premier Lunarhide Leggings
(12777,115,272670,0,0,11576,1,NULL,0,0,0), -- Premier Lunarhide Shoulders
(12777,116,273368,0,0,11580,1,NULL,0,0,0), -- Premier Lunarhide Gloves
(12777,117,273370,0,0,11583,1,NULL,0,0,0), -- Premier Lunarhide Footwraps
(12777,118,272835,0,0,11579,1,NULL,0,0,0), -- Premier Lunarhide Armsplints
(12777,119,273369,0,0,11581,1,NULL,0,0,0), -- Premier Lunarhide Girdle
(12777,120,275240,0,0,11588,1,NULL,156246,0,0), -- Premier Emboldened Wrist Seal
(12777,121,275244,0,0,11590,1,NULL,156246,0,0), -- Premier Emboldened Belt Seal
(12777,122,275243,0,0,11592,1,NULL,156247,0,0), -- Premier Emboldened Feet Seal
(12777,123,275239,0,0,11589,1,NULL,156248,0,0), -- Premier Emboldened Hands Seal
(12777,124,275229,0,0,11585,1,NULL,156250,0,0), -- Premier Emboldened Shoulder Seal
(12777,125,275242,0,0,11591,1,NULL,156250,0,0), -- Premier Emboldened Legs Seal
(12777,126,275241,0,0,11584,1,NULL,156251,0,0), -- Premier Emboldened Head Seal
(12777,127,275238,0,0,11587,1,NULL,156251,0,0); -- Premier Emboldened Chest Seal

-- Lady Palanseer (Horde)
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(12792,0,272480,0,0,11575,1,NULL,0,0,0), -- Premier Mortarplate Headguard
(12792,1,272479,0,0,11578,1,NULL,0,0,0), -- Premier Mortarplate Armor
(12792,2,272481,0,0,11582,1,NULL,0,0,0), -- Premier Mortarplate Legguards
(12792,3,272637,0,0,11576,1,NULL,0,0,0), -- Premier Mortarplate Shoulders
(12792,4,272478,0,0,11580,1,NULL,0,0,0), -- Premier Mortarplate Gloves
(12792,5,272477,0,0,11583,1,NULL,0,0,0), -- Premier Mortarplate Boots
(12792,6,272579,0,0,11579,1,NULL,0,0,0), -- Premier Mortarplate Bracers
(12792,7,273324,0,0,11581,1,NULL,0,0,0), -- Premier Mortarplate Girdle
(12792,8,274246,0,0,11575,1,NULL,0,0,0), -- Premier Lamellar Headguard
(12792,9,274244,0,0,11578,1,NULL,0,0,0), -- Premier Lamellar Breastplate
(12792,10,274245,0,0,11582,1,NULL,0,0,0), -- Premier Lamellar Leggings
(12792,11,274247,0,0,11576,1,NULL,0,0,0), -- Premier Lamellar Shoulders
(12792,12,274256,0,0,11580,1,NULL,0,0,0), -- Premier Lamellar Gauntlets
(12792,13,274258,0,0,11583,1,NULL,0,0,0), -- Premier Lamellar Sabatons
(12792,14,274257,0,0,11579,1,NULL,0,0,0), -- Premier Lamellar Armsplints
(12792,15,274259,0,0,11581,1,NULL,0,0,0), -- Premier Lamellar Cinch
(12792,16,274231,0,0,11575,1,NULL,0,0,0), -- Premier Scaled Headguard
(12792,17,274230,0,0,11578,1,NULL,0,0,0), -- Premier Scaled Breastplate
(12792,18,274232,0,0,11582,1,NULL,0,0,0), -- Premier Scaled Leggings
(12792,19,274233,0,0,11576,1,NULL,0,0,0), -- Premier Scaled Shoulders
(12792,20,274227,0,0,11580,1,NULL,0,0,0), -- Premier Scaled Gauntlets
(12792,21,274226,0,0,11583,1,NULL,0,0,0), -- Premier Scaled Sabatons
(12792,22,274229,0,0,11579,1,NULL,0,0,0), -- Premier Scaled Armsplints
(12792,23,274228,0,0,11581,1,NULL,0,0,0), -- Premier Scaled Cinch
(12792,24,272490,0,0,11578,1,NULL,0,0,0), -- Premier Chain Breastplate
(12792,25,272492,0,0,11582,1,NULL,0,0,0), -- Premier Chain Leggings
(12792,26,272640,0,0,11576,1,NULL,0,0,0), -- Premier Chain Shoulders
(12792,27,272495,0,0,11580,1,NULL,0,0,0), -- Premier Chain Gauntlets
(12792,28,272496,0,0,11583,1,NULL,0,0,0), -- Premier Chain Boots
(12792,29,272483,0,0,11579,1,NULL,0,0,0), -- Premier Chain Bracers
(12792,30,272494,0,0,11581,1,NULL,0,0,0), -- Premier Chain Girdle
(12792,31,272474,0,0,11575,1,NULL,0,0,0), -- Premier Shadowhide Headguard
(12792,32,272473,0,0,11578,1,NULL,0,0,0), -- Premier Shadowhide Hauberk
(12792,33,272476,0,0,11582,1,NULL,0,0,0), -- Premier Shadowhide Leggings
(12792,34,272475,0,0,11576,1,NULL,0,0,0), -- Premier Shadowhide Mantle
(12792,35,272467,0,0,11580,1,NULL,0,0,0), -- Premier Shadowhide Vices
(12792,36,272608,0,0,11583,1,NULL,0,0,0), -- Premier Shadowhide Walkers
(12792,37,272465,0,0,11579,1,NULL,0,0,0), -- Premier Shadowhide Armguards
(12792,38,272468,0,0,11581,1,NULL,0,0,0), -- Premier Shadowhide Girdle
(12792,39,272562,0,0,11575,1,NULL,0,0,0), -- Premier Satin Cowl
(12792,40,272564,0,0,11578,1,NULL,0,0,0), -- Premier Satin Vestments
(12792,41,272563,0,0,11582,1,NULL,0,0,0), -- Premier Satin Trousers
(12792,42,272565,0,0,11576,1,NULL,0,0,0), -- Premier Satin Shoulderpads
(12792,43,272569,0,0,11580,1,NULL,0,0,0), -- Premier Satin Gloves
(12792,44,272568,0,0,11583,1,NULL,0,0,0), -- Premier Satin Boots
(12792,45,272567,0,0,11579,1,NULL,0,0,0), -- Premier Satin Cuffs
(12792,46,272566,0,0,11581,1,NULL,0,0,0), -- Premier Satin Sash
(12792,47,272649,0,0,11575,1,NULL,0,0,0), -- Premier Silken Hood
(12792,48,272634,0,0,11578,1,NULL,0,0,0), -- Premier Silken Tunic
(12792,49,272663,0,0,11582,1,NULL,0,0,0), -- Premier Silken Legguards
(12792,50,272650,0,0,11576,1,NULL,0,0,0), -- Premier Silken Mantle
(12792,51,272619,0,0,11580,1,NULL,0,0,0), -- Premier Silken Handwraps
(12792,52,272611,0,0,11583,1,NULL,0,0,0), -- Premier Silken Walkers
(12792,53,273450,0,0,11579,1,NULL,0,0,0), -- Premier Silken Cuffs
(12792,54,275437,0,0,11581,1,NULL,0,0,0), -- Premier Silken Sash
(12792,55,272647,0,0,11575,1,NULL,0,0,0), -- Premier Linked Headguard
(12792,56,272625,0,0,11578,1,NULL,0,0,0), -- Premier Linked Hauberk
(12792,57,272488,0,0,11582,1,NULL,0,0,0), -- Premier Linked Leggings
(12792,58,272489,0,0,11576,1,NULL,0,0,0), -- Premier Linked Shoulders
(12792,59,272485,0,0,11580,1,NULL,0,0,0), -- Premier Linked Grips
(12792,60,272609,0,0,11583,1,NULL,0,0,0), -- Premier Linked Greaves
(12792,61,272497,0,0,11579,1,NULL,0,0,0), -- Premier Linked Wristguards
(12792,62,273352,0,0,11581,1,NULL,0,0,0), -- Premier Linked Girdle
(12792,63,272486,0,0,11575,1,NULL,0,0,0), -- Premier Mail Helm
(12792,64,272487,0,0,11578,1,NULL,0,0,0), -- Premier Mail Chestpiece
(12792,65,272636,0,0,11582,1,NULL,0,0,0), -- Premier Mail Legguards
(12792,66,272648,0,0,11576,1,NULL,0,0,0), -- Premier Mail Pauldrons
(12792,67,272617,0,0,11580,1,NULL,0,0,0), -- Premier Mail Vices
(12792,68,272484,0,0,11583,1,NULL,0,0,0), -- Premier Mail Walkers
(12792,69,273353,0,0,11579,1,NULL,0,0,0), -- Premier Mail Wristguards
(12792,70,273372,0,0,11581,1,NULL,0,0,0), -- Premier Mail Girdle
(12792,71,273356,0,0,11575,1,NULL,0,0,0), -- Premier Ringmail Helm
(12792,72,273357,0,0,11578,1,NULL,0,0,0), -- Premier Ringmail Chestpiece
(12792,73,273359,0,0,11582,1,NULL,0,0,0), -- Premier Ringmail Legguards
(12792,74,273360,0,0,11576,1,NULL,0,0,0), -- Premier Ringmail Pauldrons
(12792,75,273358,0,0,11580,1,NULL,0,0,0), -- Premier Ringmail Vices
(12792,76,273355,0,0,11583,1,NULL,0,0,0), -- Premier Ringmail Walkers
(12792,77,273361,0,0,11579,1,NULL,0,0,0), -- Premier Ringmail Wristguards
(12792,78,273362,0,0,11581,1,NULL,0,0,0), -- Premier Ringmail Girdle
(12792,79,272457,0,0,11575,1,NULL,0,0,0), -- Premier Magus Hood
(12792,80,272459,0,0,11578,1,NULL,0,0,0), -- Premier Magus Robes
(12792,81,272458,0,0,11582,1,NULL,0,0,0), -- Premier Magus Pants
(12792,82,272680,0,0,11576,1,NULL,0,0,0), -- Premier Magus Mantle
(12792,83,272455,0,0,11580,1,NULL,0,0,0), -- Premier Magus Gloves
(12792,84,272453,0,0,11583,1,NULL,0,0,0), -- Premier Magus Footwraps
(12792,85,272454,0,0,11579,1,NULL,0,0,0), -- Premier Magus Cuffs
(12792,86,272456,0,0,11581,1,NULL,0,0,0), -- Premier Magus Belt
(12792,87,272643,0,0,11575,1,NULL,0,0,0), -- Premier Felweave Cowl
(12792,88,272548,0,0,11578,1,NULL,0,0,0), -- Premier Felweave Robe
(12792,89,272630,0,0,11582,1,NULL,0,0,0), -- Premier Felweave Legguards
(12792,90,272549,0,0,11576,1,NULL,0,0,0), -- Premier Felweave Shoulders
(12792,91,272553,0,0,11580,1,NULL,0,0,0), -- Premier Felweave Gloves
(12792,92,272552,0,0,11583,1,NULL,0,0,0), -- Premier Felweave Boots
(12792,93,272551,0,0,11579,1,NULL,0,0,0), -- Premier Felweave Bracers
(12792,94,272550,0,0,11581,1,NULL,0,0,0), -- Premier Felweave Belt
(12792,95,272471,0,0,11575,1,NULL,0,0,0), -- Premier Dragonhide Helm
(12792,96,272472,0,0,11578,1,NULL,0,0,0), -- Premier Dragonhide Breastplate
(12792,97,272470,0,0,11582,1,NULL,0,0,0), -- Premier Dragonhide Trousers
(12792,98,272469,0,0,11576,1,NULL,0,0,0), -- Premier Dragonhide Spaulders
(12792,99,272614,0,0,11580,1,NULL,0,0,0), -- Premier Dragonhide Grips
(12792,100,272462,0,0,11583,1,NULL,0,0,0), -- Premier Dragonhide Boots
(12792,101,272582,0,0,11579,1,NULL,0,0,0), -- Premier Dragonhide Armguards
(12792,102,272463,0,0,11581,1,NULL,0,0,0), -- Premier Dragonhide Waistband
(12792,103,272641,0,0,11575,1,NULL,0,0,0), -- Premier Kodohide Headguard
(12792,104,272626,0,0,11578,1,NULL,0,0,0), -- Premier Kodohide Chestpiece
(12792,105,272627,0,0,11582,1,NULL,0,0,0), -- Premier Kodohide Leggings
(12792,106,272642,0,0,11576,1,NULL,0,0,0), -- Premier Kodohide Shoulders
(12792,107,272464,0,0,11580,1,NULL,0,0,0), -- Premier Kodohide Gauntlets
(12792,108,272606,0,0,11583,1,NULL,0,0,0), -- Premier Kodohide Treads
(12792,109,272461,0,0,11579,1,NULL,0,0,0), -- Premier Kodohide Armguards
(12792,110,273367,0,0,11581,1,NULL,0,0,0), -- Premier Kodohide Waistband
(12792,111,273386,0,0,11575,1,NULL,0,0,0), -- Premier Wyrmhide Headguard
(12792,112,273384,0,0,11578,1,NULL,0,0,0), -- Premier Wyrmhide Chestpiece
(12792,113,273385,0,0,11582,1,NULL,0,0,0), -- Premier Wyrmhide Leggings
(12792,114,273387,0,0,11576,1,NULL,0,0,0), -- Premier Wyrmhide Shoulders
(12792,115,273382,0,0,11580,1,NULL,0,0,0), -- Premier Wyrmhide Gauntlets
(12792,116,273383,0,0,11583,1,NULL,0,0,0), -- Premier Wyrmhide Treads
(12792,117,273381,0,0,11579,1,NULL,0,0,0), -- Premier Wyrmhide Armguards
(12792,118,273388,0,0,11581,1,NULL,0,0,0), -- Premier Wyrmhide Waistband
(12792,119,275240,0,0,11588,1,NULL,156246,0,0), -- Premier Emboldened Wrist Seal
(12792,120,275244,0,0,11590,1,NULL,156246,0,0), -- Premier Emboldened Belt Seal
(12792,121,275243,0,0,11592,1,NULL,156247,0,0), -- Premier Emboldened Feet Seal
(12792,122,275239,0,0,11589,1,NULL,156248,0,0), -- Premier Emboldened Hands Seal
(12792,123,275229,0,0,11585,1,NULL,156250,0,0), -- Premier Emboldened Shoulder Seal
(12792,124,275242,0,0,11591,1,NULL,156250,0,0), -- Premier Emboldened Legs Seal
(12792,125,275241,0,0,11584,1,NULL,156251,0,0), -- Premier Emboldened Head Seal
(12792,126,275238,0,0,11587,1,NULL,156251,0,0), -- Premier Emboldened Chest Seal
(12792,127,272491,0,0,11575,1,NULL,0,0,0); -- Premier Chain Headguard
