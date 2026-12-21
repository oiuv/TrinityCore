-- Classic 1.60 (WoW Forever): Ruins of Lordaeron (map 2999), Viktor the Vile waves at the Warm Kindling 616225.
-- The waves came on a fixed 40 s clock (2026_11_19_46), which players found too slow when they clear a wave fast. The fire now
-- runs classic_go_rol_warm_kindling (C++): same five waves, same arrival points and despawn, Viktor on the sixth, but the next
-- wave comes as soon as the current one is dead, and 40 s after it at the latest. INFERRED pacing: there is no capture of the
-- event yet (method.gg: "not much time at all between each wave"); replace when a sniff turns up.
-- Once Viktor is dead (boss 5 DONE) the fire does nothing; if he despawns unkilled the fire can be lit again. Safe to run again.
UPDATE `gameobject_template` SET `AIName` = '', `ScriptName` = 'classic_go_rol_warm_kindling' WHERE `entry` = 616225;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 616225 AND `source_type` = 1;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61622500 AND `source_type` = 9;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceEntry` = 616225 AND `SourceId` = 1;
