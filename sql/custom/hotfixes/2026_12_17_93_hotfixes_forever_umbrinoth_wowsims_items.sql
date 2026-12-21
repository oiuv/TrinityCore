-- Item and ItemSparse rows for three Umbrinoth drops from wowsims/forever (raid_boss_drops.go, 19 Dec main): 278926 Fallen
-- World Girdle, 278973 Warhide Vest, 278986 Defiance Waistcord (all ilvl 72). 278986 had no row; the other two had only old
-- 70959/71139 rows. As the live hotfix cache (raidbots mirror, 19 Dec 2026, client 71542) sends them. Loot in world
-- 2026_12_19_83. hotfix_data 2135400-2135405 (file clears 2135400-2135449). Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278926,278973,278986);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278926,4,4,6,6,0,0,-1,132490,11,0,0,0,0,0,0,0,71542),
(278973,4,3,5,5,0,0,-1,132639,10,0,0,0,0,0,0,0,71542),
(278986,4,1,5,6,0,0,-1,132518,10,0,0,0,0,0,0,0,71542);
DELETE FROM `item_sparse` WHERE `ID` IN (278926,278973,278986);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278926,'','','','','Fallen World Girdle',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5833,6052,2368,2368,0,0,0,0,0,0,7,48,12,45,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,11642,58210,1,1,0.9703,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,6,4,0,71542),
(278973,'','','','','Warhide Vest',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5744,4042,4468,6600,0,0,0,0,0,0,3,7,5,127,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,13193,65969,1,1,0.9958,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,5,4,0,71542),
(278986,'','','','','Defiance Waistcord',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2777,5000,8684,2777,3684,3055,0,0,0,0,7,6,41,42,32,5,-1,-1,-1,-1,1,0,0,0,-1,-1,3262,16311,1,1,0.9699,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,6,4,0,71542);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2135400 AND 2135449;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278926),(1344507586,278973),(1344507586,278986),(2442913102,278926),(2442913102,278973),(2442913102,278986));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2135400,1397855400,1344507586,278926,1,71542),
(2135401,1397855401,1344507586,278973,1,71542),
(2135402,1397855402,1344507586,278986,1,71542),
(2135403,1397855403,2442913102,278926,1,71542),
(2135404,1397855404,2442913102,278973,1,71542),
(2135405,1397855405,2442913102,278986,1,71542);
