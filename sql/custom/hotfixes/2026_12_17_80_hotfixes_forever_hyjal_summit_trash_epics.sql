-- Hyjal Summit trash epics 279513-279519 (Dream's Divide, Springtide Sash, Howling Peak Helm, Overgrowth Leggings, Frost
-- Giant Belt, Nordrassil's Ward, Gift of Cenarius), Item and ItemSparse rows as the live hotfix cache sends them (raidbots
-- mirror, 17 Dec 2026, client 71427; rows marked build 71346 like the other raid item files), for the trash loot in world 2026_12_17_85. hotfix_data 2135500-2135513. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (279513,279514,279515,279516,279517,279518,279519);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(279513,2,15,1,21,3,0,-1,135430,8,0,0,0,0,0,0,0,71346),
(279514,4,2,8,6,0,0,-1,132510,7,0,0,0,0,0,0,0,71346),
(279515,4,3,5,1,0,0,-1,0,10,0,0,0,0,0,0,0,71346),
(279516,4,3,5,7,0,0,-1,134637,10,0,0,0,0,0,0,0,71346),
(279517,4,4,6,6,0,0,-1,132503,11,0,0,0,0,0,0,0,71346),
(279518,4,0,5,11,0,0,-1,133406,14,0,0,0,0,0,0,0,71346),
(279519,4,0,4,0,0,0,-1,132129,13,0,0,0,0,0,0,0,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (279513,279514,279515,279516,279517,279518,279519);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(279513,'','','','','Dream''s Divide',0,0.6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5789,3684,5263,0,0,0,0,0,0,0,7,5,31,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,56716,283580,1,1,0.9775,0,1073741824,0,32,768,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1800,0,0,0,62,-1,0,0,0,0,0,0,3,1,0,2,0,0,0,0,57,21,4,0,71346),
(279514,'','','','','Springtide Sash',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4444,6666,1111,6666,2222,0,0,0,0,0,7,5,43,41,42,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,11620,58104,1,1,0.9812,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,6,4,0,71346),
(279515,'','','','','Howling Peak Helm',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5744,4042,4468,2127,0,0,0,0,0,0,3,7,5,52,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,24868,124341,1,1,0.9849,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,1,4,0,71346),
(279516,'','','','','Overgrowth Leggings',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5106,4468,2127,5744,0,0,0,0,0,0,7,5,31,45,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,30541,152707,1,1,0.9885,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,7,4,0,71346),
(279517,'','','','','Frost Giant Belt',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,6666,2777,0,5555,0,0,0,0,0,0,4,7,-1,52,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,17509,87546,1,1,0.9922,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,6,4,0,71346),
(279518,'','','','','Nordrassil''s Ward',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,6666,2962,29629,2962,0,0,0,0,0,0,7,4,50,12,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,55940,279703,1,1,0.9959,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,11,4,0,71346),
(279519,'','','','','Gift of Cenarius',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,34471,172356,1,1,0.9996,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,4,0,1,0,0,0,0,60,0,4,0,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2135500 AND 2135599;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,279513),(1344507586,279514),(1344507586,279515),(1344507586,279516),(1344507586,279517),(1344507586,279518),(1344507586,279519),(2442913102,279513),(2442913102,279514),(2442913102,279515),(2442913102,279516),(2442913102,279517),(2442913102,279518),(2442913102,279519));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2135500,1397855500,1344507586,279513,1,71346),
(2135501,1397855501,1344507586,279514,1,71346),
(2135502,1397855502,1344507586,279515,1,71346),
(2135503,1397855503,1344507586,279516,1,71346),
(2135504,1397855504,1344507586,279517,1,71346),
(2135505,1397855505,1344507586,279518,1,71346),
(2135506,1397855506,1344507586,279519,1,71346),
(2135507,1397855507,2442913102,279513,1,71346),
(2135508,1397855508,2442913102,279514,1,71346),
(2135509,1397855509,2442913102,279515,1,71346),
(2135510,1397855510,2442913102,279516,1,71346),
(2135511,1397855511,2442913102,279517,1,71346),
(2135512,1397855512,2442913102,279518,1,71346),
(2135513,1397855513,2442913102,279519,1,71346);
