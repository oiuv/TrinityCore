-- Onyxia's Lair melee from her live swings before armor (wowsims/forever EV-0287 and EV-0294, MIT, credit wowsims: Warcraft Logs
-- unmitigatedAmount of 40 kills after live push 114976). Undebuffed she swings 6,757-7,285 (median 7,061) every 2.5 s; a
-- demoralizing debuff takes her to 5,480-6,012. EG Link's melee ranges for her (71346: 5,526-7,280) are the same swings before
-- armor, so world 2026_12_19_90 should not have divided them by the 0.574 armor calibration: this file replaces its melee values.
-- Our per-hit damage = the live undebuffed swing / the level's melee base (127.722 at 63): Onyxia 7,061 -> 55.3, spread +-4%.
-- Warder and whelp have no undebuffed split in the logs: their top EG hit x 0.964 (Onyxia's undebuffed median / top) (INFERRED):
-- warder 1,732/1,755/1,778/1,751 at 60-63 -> 13.6, whelp 670/684 at 56/57 -> 5.8; Lair Guard 2,403 at 61 -> 18.8 (Forever path).
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0. Safe to run again (absolute values).
UPDATE `creature_classic_stats` SET `damage_multiplier` = 55.3, `damage_variance` = 0.04 WHERE `entry` = 10184; -- Onyxia
UPDATE `creature_classic_stats` SET `damage_multiplier` = 13.6 WHERE `entry` = 12129;                            -- Onyxian Warder
UPDATE `creature_classic_stats` SET `damage_multiplier` = 5.8 WHERE `entry` = 11262;                             -- Onyxian Whelp
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.8 WHERE `Entry` = 267197 AND `DifficultyID` = 0;   -- Onyxian Lair Guard
UPDATE `creature_template` SET `BaseAttackTime` = 2500 WHERE `entry` = 10184;                                     -- Onyxia swings every 2.5 s
