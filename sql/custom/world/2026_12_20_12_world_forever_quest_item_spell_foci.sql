-- WoW Forever: quest items that could never be used, because their spell needs a spell focus (client SpellCastingRequirements)
-- that no object of ours provided. The client greys the item out ("Requires <focus>") wherever the player stands.
-- Each focus now stands as an invisible object (display 299, like our South Gate Snow focus 8380007) at the spot players use
-- the item. Live provides these foci too, but the objects are never seen in sniffs, so their spots and sizes are INFERRED: the
-- spot from player comments / Questie's Forever marks / where live players were credited, the ground height read on the dev
-- server (.playerbot groundz; water objects sit on the water's floor, so the reach is 20 yd to cover a swimmer above).
-- Also:
-- * 95273: the spell sends event 104020, which had no handler; the objective is to kill a Murkborn Elemental 265026. That
--   elemental stood permanently 330 yd above the den on the mountain top (a Wowhead map spot placed at outdoor ground height,
--   2026_11_20_91). Now using the item at the Deadwood Shallows calls it up there for 5 minutes, and the mountain-top spawn goes.
-- * 93444: the bait spell places a Nightsaber Meal 651942 (template from live: EG object details) and gives the credit itself;
--   Ghansurok stays as he is (seen live there, our spawn 47600213 at that spot).
-- * 92872: live gives the "The Great Sea" focus through an aura (1305136) whose source we do not have; an object stands in for it.
-- Held: 94497 Call of Water, brown (focus 2274 Brackish Waterfall Lake): no position known ("the water below the cave exit").
-- Ids: gameobject_template 48198901-48198906, gameobject 48198001-48198006. Safe to run again.

DELETE FROM `gameobject_template` WHERE `entry` BETWEEN 48198901 AND 48198906 OR `entry` = 651942;
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(48198901, 8, 299, 'Mount Hyjal Snowmelt Pond (spell focus)', '', '', '', 1, 2273, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0),
(48198902, 8, 299, 'Stonewatch Falls (spell focus)', '', '', '', 1, 2275, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0),
(48198903, 8, 299, 'Astranaar Waters (spell focus)', '', '', '', 1, 2276, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0),
(48198904, 8, 299, 'Deadwood Shallows (spell focus)', '', '', '', 1, 2297, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0),
(48198905, 8, 299, 'North-western ridge (spell focus)', '', '', '', 1, 2294, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0),
(48198906, 8, 299, 'The Great Sea (spell focus)', '', '', '', 1, 2314, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0),
(651942, 5, 125159, 'Nightsaber Meal', '', '', '', 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 0);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 48198001 AND 48198006;
-- 48198001: focus 2273 Mount Hyjal Snowmelt Pond, 20 yd. 93830 Water of Hyjal (Empty Waterskin 263029, spell 1269692): Wowhead comment "fill here" 22.96, 65.23
-- 48198002: focus 2275 Stonewatch Falls, 20 yd. 94499 Call of Water, red (Unfilled Red Waterskin 265747, spell 1277050): Wowhead comment 68.0, 61.0 up the river
-- 48198003: focus 2276 Astranaar Waters, 20 yd. 94500 Call of Water, blue (Unfilled Blue Waterskin 265772, spell 1277112): Wowhead comment 34.9, 47.6, the lake by the Astranaar flight master
-- 48198004: focus 2297 Deadwood Shallows, 10 yd. 95273 (item 274373, spell 1293800): Questie's Forever mark 32.12, 60.75, on the Deadwood Den floor
-- 48198005: focus 2294 North-western ridge, 15 yd. 93444 Bait the Beast (Nightsaber meat 274151, spell 1293329): live players were credited at 5787.6, -3329.8 (EG); between that and Ghansurok
-- 48198006: focus 2314 The Great Sea, 20 yd. 92872 Dutiful Steps (Pouch of Tomb Dust, spell 1305116): Questie's Forever mark Arathi 14.97, 67.7, the cliff behind Stromgarde
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(48198001, 48198901, 1, 0, 0, '0', 0, 0, 0, -1, 4794.4, -1720.3, 1144.62, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0),
(48198002, 48198902, 0, 0, 0, '0', 0, 0, 0, -1, -9458.2, -3157.4, 46.1, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0),
(48198003, 48198903, 1, 0, 0, '0', 0, 0, 0, -1, 2843.3, -312.6, 93.31, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0),
(48198004, 48198904, 1, 0, 0, '0', 0, 0, 0, -1, 4898.1, -2038.4, 1127.62, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0),
(48198005, 48198905, 1, 0, 0, '0', 0, 0, 0, -1, 5795.6, -3329.5, 1638.22, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0),
(48198006, 48198906, 0, 0, 0, '0', 0, 0, 0, -1, -1758.1, -1405.6, 43.94, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0);

-- 95273: the Murkborn Elemental comes when the item is used at the Deadwood Shallows (5 minutes), on the den floor by the focus.
DELETE FROM `creature_addon` WHERE `guid` = 47600214;
DELETE FROM `creature` WHERE `guid` = 47600214 AND `id` = 265026;
DELETE FROM `event_scripts` WHERE `id` = 104020;
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`, `Comment`) VALUES
(104020, 0, 10, 265026, 300000, 0, 4899.2, -2033.3, 1127.7, 1.57, '95273: item used at the Deadwood Shallows - Murkborn Elemental comes (5 min)');
