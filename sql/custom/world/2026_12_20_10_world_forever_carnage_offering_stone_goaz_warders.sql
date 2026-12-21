-- Two Wetlands quests as live (Discord lostintherealm 12-20).
-- 1) Carnage 98283: "Leave their entrails in its cave lair. Carnage will come." Malignant Rotclaw Flesh 280331 casts 1308246,
--    which needs spell focus 2326 "Offering Stone" (client SpellCastingRequirements) and sends event 105754. We had no object with
--    that focus, so the flesh could not be used, and Carnage 271336 stood in the cave all the time instead. Now an Offering Stone
--    (focus 2326, 10 yd, built like the live Offering Stone 645096) stands in the lair, event 105754 brings Carnage for 5 minutes,
--    and the always-there spawn 27133600 goes. The flesh is not used up (no charges), so the collect objective still counts it.
--    INFERRED (no live data on them): the stone sits on Carnage's old lair spot (the cave floor height of 2026_11_20_60) and
--    Carnage appears there; the 5 minutes are ours (Echeyakee's lair horn gives 3).
-- 2) Understanding Our Present 98216: "Use the Goaz Stone near the Goaz Warder ... you'll activate the thing." The Warders 270892
--    were ordinary hostiles. They are now dormant (immune to players) until a player reads the Goaz Stone (spell 1307423, script
--    classic_spell_goaz_stone in classic_wetlands.cpp, wakes the nearest dormant Warder within 40 yd and it attacks the reader), and
--    they fall dormant again when they leave combat. Range INFERRED.
-- Safe to run again.

-- 1) Carnage
DELETE FROM `creature_addon` WHERE `guid` = 27133600;
DELETE FROM `creature` WHERE `guid` = 27133600 AND `id` = 271336;

DELETE FROM `gameobject_template` WHERE `entry` = 48198900;
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`,
    `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`,
    `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`,
    `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT 48198900, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, 2326, `Data1`, `Data2`, `Data3`,
    `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`,
    `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`,
    `ContentTuningId`, `RequiredLevel`, '', '', NULL, 0
FROM `gameobject_template` WHERE `entry` = 645096;

DELETE FROM `gameobject` WHERE `guid` = 48198000;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`,
    `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`,
    `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(48198000, 48198900, 0, 0, 0, '0', 0, 0, 0, -1, -2927.94, -3243.02, 54.21, 3.14, 0, 0, 1, 0, 120, 255, 1, '', NULL, 0);

DELETE FROM `event_scripts` WHERE `id` = 105754;
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`, `Comment`) VALUES
(105754, 0, 10, 271336, 300000, 0, -2927.94, -3243.02, 54.21, 3.14, 'Carnage 98283: entrails left in the lair - Carnage comes (5 min)');

-- 2) Goaz Warders
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 256 WHERE `entry` = 270892;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 270892 AND `source_type` = 0 AND `id` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`,
    `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`,
    `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(270892, 0, 1, 0, '', 7, 0, 100, 0, 0, 0, 0, 0, 0, '', 144, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0,
    'Goaz Warder - On Evade - Immune to players again (dormant until the Goaz Stone is read, 98216)');
DELETE FROM `spell_script_names` WHERE `spell_id` = 1307423;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (1307423, 'classic_spell_goaz_stone');
