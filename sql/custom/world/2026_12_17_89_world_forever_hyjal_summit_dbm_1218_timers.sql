-- Hyjal Summit: repeat timers from DBM-Vanilla 8703ecdb3 (18 Dec 2026 Hyjal Summit boss mods; facts only, spell ids and
-- timers). Script side (same commit): Sylvestris Ricochet 6.5-11.3 s and Charged Shot 11.8-17.9 s, Minderel event Cyclone
-- 22.2-25.5 s, Talon Debilitate 29.9 s, bears every 60.7 s. Not taken: Starfall 1286114 (a dummy that needs its star
-- spell placed: count and spots unknown), Singularity (no area trigger rows), Boulder Toss (summon data), Shadow Vent
-- (endless), the flight vehicles 260756/260729 (no paths). Safe to run again.
UPDATE `smart_scripts` SET `event_param3` = 21800, `event_param4` = 24200, `comment` = 'Anara Chillwind - Lunar Mark (DBM 12-18 repeat)' WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 22 AND `action_param1` = 1271351;
UPDATE `smart_scripts` SET `event_param3` = 31600, `event_param4` = 32400, `comment` = 'Anara Chillwind - Lunar Fire on the tank (DBM 12-18 repeat)' WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 23 AND `action_param1` = 1270650;
UPDATE `smart_scripts` SET `event_param3` = 31600, `event_param4` = 31600, `comment` = 'Anara Chillwind - Umbral Mark (DBM 12-18 repeat)' WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 24 AND `action_param1` = 1271352;
UPDATE `smart_scripts` SET `event_param3` = 31600, `event_param4` = 31600, `comment` = 'Anara Chillwind - Umbral Fire on the tank (DBM 12-18 repeat)' WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 25 AND `action_param1` = 1270651;
UPDATE `smart_scripts` SET `event_param3` = 17200, `event_param4` = 20900, `comment` = 'Bandalar - Wild Slash (60 degree cone) at victim (DBM 12-18 repeat)' WHERE `source_type` = 0 AND `entryorguid` = 249790 AND `id` = 20 AND `action_param1` = 1250494;
UPDATE `smart_scripts` SET `event_param3` = 43700, `event_param4` = 43700 WHERE `source_type` = 0 AND `entryorguid` = 250070 AND `id` = 30 AND `action_type` = 12;
UPDATE `smart_scripts` SET `event_param3` = 49300, `event_param4` = 53500 WHERE `source_type` = 0 AND `entryorguid` = 250076 AND `id` = 0 AND `action_param1` = 1258974;
