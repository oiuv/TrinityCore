-- Fixes for new DBErrors.log lines on dev 19 Dec 2026 (fmob-1219). Safe to run again.
-- 1) Juvenile Paletusk 266862 (Riverglades boars, 5 live spots added in 2026_12_16_41): its only model 144906 (from the
--    2026_11_20_70 live template import) is not in the client's CreatureDisplayInfo, so the server refused it ("invalid model
--    144906 ... can't load") and the five spawns could not appear. INFERRED: the Young Paletusk 258331 boar display 6807 at a
--    smaller scale, until live data names the real one.
DELETE FROM `creature_template_model` WHERE `CreatureID`=266862;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(266862,0,6807,0.8,1,0);
-- 2) Coiled Gallows 264341 (Barrow Deeps, the web spell's second linked summon from 2026_12_14_84) is meant to be an invisible
--    target nobody can hit. Its unit_flags 33554434 carry NON_ATTACKABLE (2), which the server strips at load ("disallowed
--    unit_flags 2"), leaving a hostile (faction 16) creature that area spells can hit. Use the flags the server keeps:
--    NOT_SELECTABLE + IMMUNE_TO_PC + IMMUNE_TO_NPC.
UPDATE `creature_template` SET `unit_flags`=33554432|256|512 WHERE `entry`=264341;
-- 3) Quests whose start item is handed out on accept had ProvidedItemCount 0 (the server set 1 itself and logged it each start):
--    84180 (22047), 92959 (248975), 95316 (273323), 96301 Power Wash (274162).
INSERT INTO `quest_template_addon` (`ID`,`ProvidedItemCount`) VALUES (84180,1),(92959,1),(95316,1),(96301,1)
ON DUPLICATE KEY UPDATE `ProvidedItemCount`=1;
