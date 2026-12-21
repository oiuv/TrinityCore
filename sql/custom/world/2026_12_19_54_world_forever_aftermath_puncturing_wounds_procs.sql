-- Aftermath 18119 (warlock) and Puncturing Wounds 1224716 (rogue) never proc'd. Both carry "can proc from procs" with no spell
-- family mask on their proc effect, so the server refuses to build their proc data ("can cause infinite proc loops ... data in
-- spell_proc table is required", DBErrors on dev) and the auras sit there doing nothing. dev 12-19: two Conflagrates on a
-- Frostmaul Giant with Immolate on it, Aftermath on the warlock, no Daze 18118.
-- What they proc from, by the 1.60 tooltips:
--   Aftermath: "your Conflagrate spell has a $m1% chance to Daze the target" -> warlock (5) Conflagrate flags 0x200 / 0x800000
--     (only the six Conflagrate ranks carry them). Effect 1 (Immolate damage) is a spell modifier, not a proc: disabled (mask 2).
--   Puncturing Wounds: "gives Backstab a $m2% chance to add an additional Combo Point" (1310710) -> rogue (8) Backstab flag 0x4
--     (only Backstab carries it). Effects 0 and 2 are spell modifiers: disabled (mask 5).
-- Proc flags and chance stay the client's (0 = take them from the spell); the chance itself is still rolled by
-- classic_spell_proc_chance_from_effect (rank points of the effect). Safe to run twice.
DELETE FROM `spell_proc` WHERE `SpellId` IN (18119, 1224716);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
  `ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(18119,   0, 5, 0x00000200, 0x00800000, 0, 0, 0, 0, 1, 2, 0, 0, 2, 0, 0, 0, 0),
(1224716, 0, 8, 0x00000004, 0x00000000, 0, 0, 0, 0, 1, 2, 0, 0, 5, 0, 0, 0, 0);
