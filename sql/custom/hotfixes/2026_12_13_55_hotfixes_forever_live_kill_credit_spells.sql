-- WoW Forever: the two live "Kill Credit (DNT)" spells quests cast as their reward: 1334675 (credits 280673 "Waylaid Crates
-- delivered", cast by the Sealed Crate deliveries to Marcy Baker) and 1334692 (credits 280676 "Craftsman's Writs fulfilled", cast
-- by every Craftsman's Writ). Marcy Baker's quests You're Hired! 100360 and Special Deliveries 100362 count them.
-- Records from the live client's hotfix cache (DBCache.bin of the live realm, build 71427): Spell, SpellName, SpellMisc,
-- SpellEffect. Changed: converted to our tables. hotfix_data 2127410-2127417. Safe to run again.
DELETE FROM `spell_effect` WHERE `ID` IN (1376747,1376772);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1376747,0,0,0,90,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,280673,0,0,0,0,0,0,0,1,0,1334675,71427),
(1376772,0,0,0,90,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,280676,0,0,0,0,0,0,0,1,0,1334692,71427);
DELETE FROM `spell_misc` WHERE `ID` IN (879523,879541);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(879523,696254848,1056,273170437,269681152,10485888,393224,12800,0,0,1048576,1,0,1048576,0,0,8192,0,0,1,0,0,1,1,0,0,0,136243,0,0,0,0,0,1334675,71427),
(879541,696254848,1056,273170437,269681152,10485888,393224,12800,0,0,1048576,1,0,1048576,0,0,8192,0,0,1,0,0,1,1,0,0,0,136243,0,0,0,0,0,1334692,71427);
DELETE FROM `spell_name` WHERE `ID` IN (1334675,1334692);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1334675,'Kill Credit (DNT)',71427),
(1334692,'Kill Credit (DNT)',71427);
DELETE FROM `hotfix_blob` WHERE `locale`='enUS' AND (`TableHash`,`RecordId`) IN ((3776013982,1334675),(3776013982,1334692));
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1334675,'enUS',0x000000,71427),
(3776013982,1334692,'enUS',0x000000,71427);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2127410 AND 2127499;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((3776013982,1334675),(3776013982,1334692),(4030871717,1376747),(4030871717,1376772),(3322146344,879523),(3322146344,879541),(1187407512,1334675),(1187407512,1334692));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2127410,1397847410,3776013982,1334675,1,71427),
(2127411,1397847411,3776013982,1334692,1,71427),
(2127412,1397847412,4030871717,1376747,1,71427),
(2127413,1397847413,4030871717,1376772,1,71427),
(2127414,1397847414,3322146344,879523,1,71427),
(2127415,1397847415,3322146344,879541,1,71427),
(2127416,1397847416,1187407512,1334675,1,71427),
(2127417,1397847417,1187407512,1334692,1,71427);
