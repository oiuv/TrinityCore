-- Classic 1.60 (WoW Forever): Ruins of Lordaeron (map 2999), the statue waves before The Abandoned (Stalker spawn 21300268).
-- The waves came on a fixed 90 s clock (2026_10_11_03; the sniff of 2026-10-11 kept the spells, mobs and spots but no wave
-- times), which players found too slow. The Stalker now runs classic_npc_rol_statue_stalker (C++): same spells, mobs, spots and
-- despawn, The Abandoned 5.7 s after the last Statue Shake, but the next wave comes as soon as the current one is dead, and
-- 90 s after it at the latest. INFERRED pacing, replace when a capture of the event turns up. Once The Abandoned is dead
-- (boss 3 DONE) the statue stays quiet; if he despawns unkilled it re-arms. Safe to run again.
UPDATE `creature` SET `ScriptName` = 'classic_npc_rol_statue_stalker' WHERE `guid` = 21300268 AND `id` = 255159;
DELETE FROM `smart_scripts` WHERE `entryorguid` = -21300268 AND `source_type` = 0;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 25515900 AND `source_type` = 9;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceEntry` = -21300268;
