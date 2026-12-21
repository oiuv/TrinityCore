-- Blackmaw Hold (map 2974), ForeverCore #613: stepping back from the entry landing threw players straight out. The landing
-- (world_safe_locs 1104126, 3375.09 3822.24 306.98) is live's spot and stays. The exit trigger (areatrigger 37 on the portal
-- 661120, 3374.33 3829.27) used our old 4 y sphere; the player's own reach adds about 1.5 y, so it fired 1.6 y behind the
-- landing. A 2 y sphere (about 3.5 y with the player's reach) still fires when walking into the portal and leaves about 3.5 y
-- free behind the landing. Live's trigger size is not known (INFERRED). Only Blackmaw uses create properties 327. Safe to run again.
UPDATE `areatrigger_create_properties` SET `ShapeData0` = 2, `ShapeData1` = 2 WHERE `Id` = 327 AND `IsCustom` = 1;
