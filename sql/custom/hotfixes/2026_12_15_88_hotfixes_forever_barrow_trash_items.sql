-- Item and ItemSparse rows for four Barrow Deeps trash drops (278991 Ancient Verdict, 278992 Barrow Bastion, 279511 Rootsilk
-- Cuffs, 279512 Ring of Feral Hunger), as the live hotfix cache (raidbots mirror, 17 Dec 2026 01:18 UTC, client 71427) sends them.
-- Loot rows in world 2026_12_16_85. hotfix_data 2134062-2134069 (file clears 2134062-2134099). Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278991,278992,279511,279512);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278991,2,5,2,17,1,0,-1,133047,9,0,0,0,0,0,0,0,71427),
(278992,4,6,1,14,4,0,-1,0,9,0,0,0,0,0,0,0,71427),
(279511,4,1,7,9,0,0,-1,132612,7,0,0,0,0,0,0,0,71427),
(279512,4,0,5,11,0,0,-1,133366,14,0,0,0,0,0,0,0,71427);
DELETE FROM `item_sparse` WHERE `ID` IN (278991,278992,279511,279512);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278991,'','','','','Ancient Verdict',0,0.4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4444,6666,3333,1555,0,0,0,0,0,0,4,7,55,12,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,5104,25523,1,1,1.0148,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3400,0,0,0,62,-1,0,0,0,0,0,0,1,2,0,2,0,0,0,0,60,17,4,0,71427),
(278992,'','','','','Barrow Bastion',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5555,2222,3703,4444,0,0,0,0,0,0,7,12,55,13,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,16362,81812,1,1,1.0185,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,4,1,0,1,0,0,0,0,60,14,4,0,71427),
(279511,'','','','','Rootsilk Cuffs',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4814,4444,8148,2592,40740,0,0,0,0,0,7,5,41,42,50,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,7463,37316,1,1,0.9702,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,9,4,0,71427),
(279512,'','','','','Ring of Feral Hunger',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4444,4814,3703,4814,0,0,0,0,0,0,7,4,5,45,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,35354,176774,1,1,0.9739,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,11,4,0,71427);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2134062 AND 2134099;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278991),(1344507586,278992),(1344507586,279511),(1344507586,279512),(2442913102,278991),(2442913102,278992),(2442913102,279511),(2442913102,279512));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2134062,1397854062,1344507586,278991,1,71427),
(2134063,1397854063,1344507586,278992,1,71427),
(2134064,1397854064,1344507586,279511,1,71427),
(2134065,1397854065,1344507586,279512,1,71427),
(2134066,1397854066,2442913102,278991,1,71427),
(2134067,1397854067,2442913102,278992,1,71427),
(2134068,1397854068,2442913102,279511,1,71427),
(2134069,1397854069,2442913102,279512,1,71427);
