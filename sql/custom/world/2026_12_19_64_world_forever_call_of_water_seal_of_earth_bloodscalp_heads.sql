-- Old quest scripts that never got a caller in the vanilla SmartAI port (fixq11-1219). Source: VMaNGOS quest_start_scripts
-- / quest_end_scripts (world_full_14_june_2021).

-- 100 Call of Water (shaman): the quest is handed in to the Minor Manifestation of Water, which only exists while the brazier
-- script runs (180 s). The script ran when 63 was handed in, so a player who took 100 later, or took it again after
-- abandoning it, had nobody to hand it in to. VMaNGOS (and live, EG Link: the Manifestation stands at the summon spot)
-- starts it when 100 is accepted.
UPDATE `smart_scripts` SET `event_type` = 19, `event_param1` = 100,
    `comment` = 'Brazier of Everfount - On Quest ''Call of Water'' (100) Accepted - Run Script (VMaNGOS quest_start_scripts 100)'
WHERE `entryorguid` = 113791 AND `source_type` = 1 AND `id` = 0 AND `event_type` = 20 AND `event_param1` = 63;

-- 779 / 795 Seal of the Earth (Badlands): Blacklash and Hematus come 2 s after the hand-in (VMaNGOS quest_end_scripts 779/795).
-- The list 293300 was ported but nothing called it; its second summon also waited 2 s more than VMaNGOS.
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` = 2933;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 2933 AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_param1`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(2933, 1, 0, 0, 20, 779, 80, 293300, 2, 1, 'Seal of the Earth - On Quest 779 Rewarded - Run Script (VMaNGOS quest_end_scripts 779)'),
(2933, 1, 1, 0, 20, 795, 80, 293300, 2, 1, 'Seal of the Earth - On Quest 795 Rewarded - Run Script (VMaNGOS quest_end_scripts 795)');
UPDATE `smart_scripts` SET `event_param1` = 0, `event_param2` = 0 WHERE `entryorguid` = 293300 AND `source_type` = 9 AND `id` = 1;

-- 584 Bloodscalp Clan Heads (Stranglethorn): at the cauldron hand-in Kin'weelay faces the cauldron, speaks the heads' tale
-- (Speak with Heads 3644) and tells the player to speak to the heads (585 / 586 start at the cauldron).
-- VMaNGOS quest_end_scripts 584; the cauldron's no-interact flag for those 11 s is left out (no SmartAI action for it).
DELETE FROM `creature_text` WHERE `CreatureID` = 2519 AND `GroupID` IN (5, 6, 7);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(2519, 5, 0, 'Ah, good $n.  Now let us see what tale these heads tell...', 12, 1, 100, 0, 0, 0, 0, 735, 0, 'Kin''weelay - Bloodscalp Clan Heads 584 reward'),
(2519, 6, 0, '%s begins chanting...', 16, 0, 100, 0, 0, 0, 0, 736, 0, 'Kin''weelay - Bloodscalp Clan Heads 584 reward'),
(2519, 7, 0, 'There, $n.  You may now speak to the Bloodscalp chief and his witchdoctor.', 12, 1, 100, 0, 0, 0, 0, 740, 0, 'Kin''weelay - Bloodscalp Clan Heads 584 reward');

UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` = 2076;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 2076 AND `source_type` = 1;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 481980112 AND `source_type` = 9;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 2519 AND `source_type` = 0 AND `id` IN (2, 3, 4);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_param1`, `event_param2`, `action_type`, `action_param1`, `action_param2`, `target_type`, `target_param1`, `target_param2`, `target_o`, `comment`) VALUES
(2076, 1, 0, 0, 20, 584, 0, 80, 481980112, 2, 1, 0, 0, 0, 'Bubbling Cauldron - On Quest 584 Rewarded - Run Script (VMaNGOS quest_end_scripts 584)'),
(481980112, 9, 0, 0, 0, 0, 0, 83, 2, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: remove quest giver flag'),
(481980112, 9, 1, 0, 0, 1000, 1000, 45, 1, 1, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: face the cauldron'),
(481980112, 9, 2, 0, 0, 1000, 1000, 1, 5, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: say 735'),
(481980112, 9, 3, 0, 0, 0, 0, 5, 1, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: emote talk'),
(481980112, 9, 4, 0, 0, 3000, 3000, 1, 6, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: emote 736'),
(481980112, 9, 5, 0, 0, 0, 0, 45, 1, 2, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: cast Speak with Heads'),
(481980112, 9, 6, 0, 0, 7000, 7000, 82, 2, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: add quest giver flag'),
(481980112, 9, 7, 0, 0, 0, 0, 5, 1, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: emote talk'),
(481980112, 9, 8, 0, 0, 0, 0, 1, 7, 0, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: say 740'),
(481980112, 9, 9, 0, 0, 2000, 2000, 45, 1, 3, 19, 2519, 15, 0, 'Bubbling Cauldron - 584 - Kin''weelay: face home again'),
(2519, 0, 2, 0, 38, 1, 1, 66, 0, 0, 8, 0, 0, 0.661932, 'Kin''weelay - On Data Set 1 1 - Face the cauldron (584)'),
(2519, 0, 3, 0, 38, 1, 2, 11, 3644, 0, 1, 0, 0, 0, 'Kin''weelay - On Data Set 1 2 - Cast Speak with Heads (584)'),
(2519, 0, 4, 0, 38, 1, 3, 66, 0, 0, 1, 0, 0, 0, 'Kin''weelay - On Data Set 1 3 - Face home orientation (584)');
