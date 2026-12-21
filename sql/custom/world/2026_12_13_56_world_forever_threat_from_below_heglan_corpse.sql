-- WoW Forever: Threat from Below (Durotar, north of Tiragarde Keep). Discord: Heglan Shadeeye 275657 stands alive although the
-- quests say she lies dead ("Heglan's body lies cold within the wreckage of the hut", reward text of 99048), and the gather
-- objects of 99049 show twice.
-- 1) Heglan lies dead: the Permanent Feign Death aura 1239173 our other Forever corpses use (Zephras corpses 253357/253787; the
--    stun AuraScript of 2026_11_14_10 / dq5-1211 keeps them down), and live's type flags (EG Link creature_details 71346:
--    0x20000000 "do not target on interaction", TypeFlags2 0x04000000). She keeps her quests (corpse quest giver).
-- 2) The 2026_11_05_99 restore placed the Abandoned Dagger 693674 and the Strange Debris 693670 twice each (two map
--    coordinates 3.5 and 7 yards apart for one object). Live players found one dagger (EG Link approached 71091: 243.5,-5072.3)
--    and one debris pile (71139: 303.2-305.1,-5135.2--5137.7); the spawns nearer those spots stay.
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/), github.com/JIVESCORP/eg-link-output-wowf. Changed: converted to our tables.
-- INFERRED: the aura (live's corpse look is seen, its source is not). Safe to run again.
DELETE FROM `creature_template_addon` WHERE `entry`=275657;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(275657,0,0,0,0,0,0,1,0,0,0,0,0,0,'1239173');
UPDATE `creature_template_difficulty` SET `TypeFlags`=0x20000000, `TypeFlags2`=0x04000000 WHERE `Entry`=275657 AND `DifficultyID`=0;
DELETE FROM `gameobject` WHERE `guid` IN (69367401,69367000);
