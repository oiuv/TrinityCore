-- Revelation 1248806 (Enchant Weapon - Revelation, enchant 8217) never procced: the aura names no spell to trigger.
-- Script classic_spell_item_revelation picks the class's buff and rolls the chance; this row makes every landed direct
-- damage or heal hit (crits too, so the script can tell the first target of a cast) reach it, with Chance 100 because
-- the script rolls. Proc flags come from the spell (helpful + harmful magic spells). Safe to run twice.
DELETE FROM `spell_proc` WHERE `SpellId` = 1248806;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
  `ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1248806, 0, 0, 0, 0, 0, 0, 0, 0, 3, 2, 3, 0, 0, 0, 100, 0, 0);

DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_item_revelation';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1248806, 'classic_spell_item_revelation');
