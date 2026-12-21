-- Forever: `.tele CityOfDalaran` (game_tele 2318, map 2959) put the player outside the dungeon, next to a wall with no creatures
-- around. The point came from the NightVibes GM Panel export (2026_10_05_08) before the dungeon was playable. It now lands on the
-- sewer landing, the spot the Sewer Grate (656283) teleports to (classic_instance_city_of_dalaran.cpp CodSewerLanding) and the
-- dungeon finder's safe location 1104130 uses, next to Rexxie Copperclutch where the run starts. Checked in game: `.go xyz 309.8
-- 384.0 67.5 2959` lands inside the instance near the start. Safe to run again.
UPDATE `game_tele` SET `position_x` = 309.8, `position_y` = 384.0, `position_z` = 67.5, `orientation` = 3.90
WHERE `id` = 2318 AND `name` = 'CityOfDalaran';
