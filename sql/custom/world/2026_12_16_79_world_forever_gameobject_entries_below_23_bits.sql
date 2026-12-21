-- WoW Forever: custom gameobject templates whose entry does not fit an object guid.
-- An object guid carries only 23 bits of entry (ObjectGuid: entry & 0x7FFFFF, so 8388607 at most). A spawn of a template above
-- that reaches the client as a different entry: it asks for the wrong template and gets no name and no spell focus. Two spawned
-- spell focus objects here were above the limit; each moves to a new entry below it with the same data, and its spawns follow.
--   9275301  Deadmines Foundry (focus 2240, 2026_11_08_80)               -> 8380301
--   9807101  Dun Garok Bottom Floor (focus 2320, 2026_11_29_60)          -> 8380302
-- The three Hyjal foci (48186900-48186902) are moved by 2026_12_18_81; this file does not touch them, so either runs first.
-- (29940001, the Alcaz note, was already moved by 2026_11_24_98 and 2026_11_27_25.) Spawn guids stay. Safe to run again.

-- REPLACE from the old rows: a second run finds no old rows and changes nothing.
REPLACE INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,
    `Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,
    `Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,
    `RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT CASE `entry` WHEN 9275301 THEN 8380301 ELSE 8380302 END,
    `type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,
    `Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,
    `Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,
    `RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`
FROM `gameobject_template` WHERE `entry` IN (9275301,9807101);

UPDATE `gameobject` SET `id` = 8380301 WHERE `id` = 9275301;
UPDATE `gameobject` SET `id` = 8380302 WHERE `id` = 9807101;

DELETE FROM `gameobject_template` WHERE `entry` IN (9275301,9807101);
