-- Quest hand-in scenes that the VMaNGOS port got wrong (sweep of VMaNGOS quest scripts vs our SmartAI lists, 12-19):
-- 8277 Deadly Desert Venom / 8278 Noggle's Last Hope (Silithus): the scripts act on Noggle Ficklespragg (VMaNGOS spawn 42917,
--   ours 20042917), who lies poisoned next to his brother Beetix. The port could not resolve that spawn and pointed the rows at
--   Beetix (the quest ender), so Beetix played a stun emote and Noggle never stirred or spoke. Noggle now gets up, says his line
--   (8277 "Wha... where am I? So... weak..", 8278 cheer + "Yes! I'm cured!"), is stunned and lies back down, as VMaNGOS.
--   Clearing the stun state when he lies down is ours (INFERRED, keeps the dead pose clean).
-- 5158 Seeking Spiritual Aid (Islen Waterseer, Orgrimmar/Durotar shore): only her walk to the shore and back was ported. The summon
--   of the Manifestation of Water, her kneel and her two lines are back, on the VMaNGOS timeline (summon 6 s, kneel 7 s, praise
--   9 s, stand 17 s, thanks 19 s). The Manifestation speaks 8 s after it appears (14 s, as VMaNGOS; was 1 s, before she asked).
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` IN (950000274, 950000275, 950000237);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(950000274, 9, 0, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 1, 2, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8277 hand-in (VMaNGOS quest_end_scripts 8277) - say'),
(950000274, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 90, 0, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8277 hand-in (VMaNGOS quest_end_scripts 8277) - stand up'),
(950000274, 9, 2, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 17, 64, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8277 hand-in (VMaNGOS quest_end_scripts 8277) - stunned'),
(950000274, 9, 3, 0, '', 0, 0, 100, 0, 6000, 6000, 0, 0, 0, '', 90, 7, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8277 hand-in (VMaNGOS quest_end_scripts 8277) - lie down'),
(950000274, 9, 4, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 17, 0, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8277 hand-in (VMaNGOS quest_end_scripts 8277) - stunned off'),
(950000275, 9, 0, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 90, 0, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8278 hand-in (VMaNGOS quest_end_scripts 8278) - stand up'),
(950000275, 9, 1, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 5, 4, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8278 hand-in (VMaNGOS quest_end_scripts 8278) - cheer'),
(950000275, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8278 hand-in (VMaNGOS quest_end_scripts 8278) - say'),
(950000275, 9, 3, 0, '', 0, 0, 100, 0, 2000, 2000, 0, 0, 0, '', 17, 64, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8278 hand-in (VMaNGOS quest_end_scripts 8278) - stunned'),
(950000275, 9, 4, 0, '', 0, 0, 100, 0, 5000, 5000, 0, 0, 0, '', 90, 7, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8278 hand-in (VMaNGOS quest_end_scripts 8278) - lie down'),
(950000275, 9, 5, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 17, 0, 0, 0, 0, 0, 0, 0, '', 10, 20042917, 15190, 0, 0, '', 0, 0, 0, 0, 'Noggle Ficklespragg: 8278 hand-in (VMaNGOS quest_end_scripts 8278) - stunned off'),
(950000237, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 83, 3, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - questgiver/gossip off'),
(950000237, 9, 1, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 53, 0, 820131720, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - walk to the shore'),
(950000237, 9, 2, 0, '', 0, 0, 100, 0, 5000, 5000, 0, 0, 0, '', 12, 11256, 3, 20000, 0, 0, 0, 0, '', 8, 0, 0, 0, 0, '', -1346.59, -4076.39, -1.23, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - summon Manifestation of Water 20 s'),
(950000237, 9, 3, 0, '', 0, 0, 100, 0, 1000, 1000, 0, 0, 0, '', 90, 8, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - kneel'),
(950000237, 9, 4, 0, '', 0, 0, 100, 0, 2000, 2000, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - say praise'),
(950000237, 9, 5, 0, '', 0, 0, 100, 0, 8000, 8000, 0, 0, 0, '', 90, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - stand'),
(950000237, 9, 6, 0, '', 0, 0, 100, 0, 2000, 2000, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - say thanks'),
(950000237, 9, 7, 0, '', 0, 0, 100, 0, 26000, 26000, 0, 0, 0, '', 82, 3, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Islen Waterseer: 5158 hand-in (VMaNGOS quest_end_scripts 5158) - questgiver/gossip on');
UPDATE `smart_scripts` SET `event_param1` = 8000, `event_param2` = 8000 WHERE `entryorguid` = 11256 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 1;
