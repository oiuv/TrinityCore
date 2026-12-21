-- Hyjal Summit way in (Summit of Eternity, map 1): Karrz on dev 17 Dec: the portal sat slightly to the left and partly in the
-- hill, not between the two posts. The dev server's own vmaps (PC probe hyjalportal-1217) show two identical torches
-- (northrendgeneraltorch02.m2, wow-listfile names) 11 yd apart at 5530.42 -4039.73 1671.61 and 5528.87 -4028.60 1671.40,
-- 18 yd south-west of the old spot (5547.8 -4041.9 1674.4, from the guide's /way 89.81 32.68). The portal object and its
-- trigger now stand midway between them, on the torches' ground height, turned to face across the gap (north, towards the
-- lower ground and the way out). The way out / .tele spot (1104150, 2363, ground checked 12 Dec, 48 yd north) stays; it
-- now faces the new portal. The landing inside the raid (1104149) does not change.
-- INFERRED: that these torches are the posts Karrz meant (the only matching pair within 40 yd) and the facing.
-- Safe to run again (absolute values).
UPDATE `gameobject` SET `position_x` = 5529.65, `position_y` = -4034.17, `position_z` = 1671.3, `orientation` = 0.1383,
    `rotation0` = 0, `rotation1` = 0, `rotation2` = 0.0691, `rotation3` = 0.9976
WHERE `guid` = 48181110 AND `id` = 620184;
UPDATE `areatrigger` SET `PosX` = 5529.65, `PosY` = -4034.17, `PosZ` = 1671.8 WHERE `SpawnId` = 48181904 AND `IsCustom` = 1;
UPDATE `world_safe_locs` SET `Facing` = 4.322 WHERE `ID` = 1104150 AND `MapID` = 1;
UPDATE `game_tele` SET `orientation` = 4.322 WHERE `id` = 2363 AND `name` = 'HyjalSummitEntrance';
