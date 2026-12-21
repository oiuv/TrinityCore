-- Hyjal Summit: Council of Thorns and Sylvestris / Stormwraith brought to the same tuning as the other Hyjal bosses.
-- World 2026_12_17_81 gave them live's full health modifiers (EG Link 71427: 525 each for the council, 594 each for Sylvestris
-- and Stormwraith; each pair or group shares one pool). Our other Hyjal bosses sit at about 0.75 of live after live's 10 Dec
-- cuts: Bandalar 866k vs 1.20M (0.72), Old Gloomlurker 1.08M vs 1.43M (0.76), Anara 746k vs 1.03M (0.72), Ancient of Decay
-- 999k vs 1.27M (0.79). The same 0.75 here: council 525 -> 393.75 (1.88M pool), Sylvestris / Stormwraith 594 -> 445.5
-- (2.12M pool). INFERRED: the ratio (Gharalis and Nythus are left out of it, they are far off live both ways).
-- Safe to run again (absolute values).
UPDATE `creature_template_difficulty` SET `HealthModifier` = 393.75 WHERE `DifficultyID` = 0 AND `Entry` IN (250082,250083,250084,250085);
UPDATE `creature_template_difficulty` SET `HealthModifier` = 445.5 WHERE `DifficultyID` = 0 AND `Entry` IN (257638,250071);
