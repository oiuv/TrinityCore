-- Hillsbrad Foothills: the Southshore Assassins raid (game event 127) as it is meant to run; the assassins stop living in the town.
--
-- 2026_12_01_56 made 13 Shadowy Assassins (2434) permanent spawns, 300 s respawn, from a live capture. That capture was made during the
-- raid: the two assassins of the 29 November capture stood at (-915.3, -416.5) and (-915.7, -418.4), which are two of the raid's own
-- summon points in VMaNGOS (-915.314, -416.524 / -915.724, -418.445). Between raids live's town has none (Wowhead Forever and Classic
-- comments on 2434 and quest 522: they come after the Southshore Crier, in pairs, for about half an hour). As permanent spawns they
-- never went for the Magistrate and killed low level players all day. The crier's own script (243500) put 13 in the middle of the town
-- for 15 seconds and nothing else happened.
--
-- Source: VMaNGOS sql/migrations/20211212152302 and 20220106223654 (spots, paths, times, texts):
--   * the crier (2435) runs into the town yelling, warns the guards, and dies;
--   * 12 more Southshore Guards (2386) run to posts around the town (their paths were already here, unused);
--   * 28 stealthed assassins in 14 pairs: 4 pairs stay about their spots, 10 pairs set out for Magistrate Maleb (2276), one every 3 min;
--   * after 34 minutes the ones left say how it went (Magistrate alive or dead) and are gone.
-- All of them belong to event 127, so they exist only while it runs. The crier, guards and assassins spawn together when it starts; guards
-- and assassins stay unseen until the crier has arrived (50 s / 65 s). A waiting or sneaking assassin has faction 108 (VMaNGOS), which guards
-- leave alone, and takes 97 (live's, 2026_12_04_30) as soon as it fights or comes to
-- the hall's entrance (the entrance is INFERRED: without it the Magistrate killed them all alone, while players tell of guards bringing
-- them down): with 97 from the start the level 55 guards saw the waiting
-- pairs through stealth and had killed nearly all of them within two minutes (tested). All of them are active objects from the start: a
-- creature nobody is near gets no updates, and the crier starts 280 yards from the town. The schedule (35 minutes every 2 hours) is
-- VMaNGOS's and unchanged. Safe to run again.

DELETE FROM `creature` WHERE `guid` BETWEEN 48167001 AND 48167013 AND `id` = 2434;

-- Spawns
DELETE FROM `creature` WHERE `guid` BETWEEN 48167101 AND 48167128 OR `guid` BETWEEN 48167201 AND 48167212;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48167101,2434,0,267,271,'0',0,0,0,-1,0,1,-774.61,-682.655,10.2871,0.20944,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167102,2434,0,267,271,'0',0,0,0,-1,0,1,-775.028,-681.441,10.5779,0.763972,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167103,2434,0,267,271,'0',0,0,0,-1,0,1,-874.686,-543.904,8.11303,2.65715,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167104,2434,0,267,271,'0',0,0,0,-1,0,1,-874.898,-543.902,8.1009,2.6314,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167105,2434,0,267,271,'0',0,0,0,-1,0,1,-722.225,-627.343,21.2852,5.99603,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167106,2434,0,267,271,'0',0,0,0,-1,0,1,-722.296,-626.843,21.2373,4.2949,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167107,2434,0,267,271,'0',0,0,0,-1,0,1,-862.454,-416.289,12.1807,3.79291,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167108,2434,0,267,271,'0',0,0,0,-1,0,1,-863.397,-420.184,12.1807,5.33287,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167109,2434,0,267,271,'0',0,0,0,-1,0,1,-757.291,-425,20.5991,4.43955,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167110,2434,0,267,271,'0',0,0,0,-1,0,1,-759.857,-421.127,20.7913,3.24438,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167111,2434,0,267,271,'0',0,0,0,-1,0,1,-830.498,-675.663,11.4526,1.83392,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167112,2434,0,267,271,'0',0,0,0,-1,0,1,-832.882,-666.844,12.3942,1.82468,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167113,2434,0,267,271,'0',0,0,0,-1,0,1,-775.546,-441.894,21.8413,0.456332,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167114,2434,0,267,271,'0',0,0,0,-1,0,1,-781.113,-441.065,21.0467,2.06222,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167115,2434,0,267,271,'0',0,0,0,-1,0,1,-879.434,-507.08,12.0944,1.861,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167116,2434,0,267,271,'0',0,0,0,-1,0,1,-879.583,-506.974,12.0944,4.32519,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167117,2434,0,267,271,'0',0,0,0,-1,0,1,-860.799,-537.438,9.01221,0.313721,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167118,2434,0,267,271,'0',0,0,0,-1,0,1,-863.649,-538.335,8.72452,0.311862,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167119,2434,0,267,271,'0',0,0,0,-1,0,1,-862.443,-418.923,12.1787,5.51524,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167120,2434,0,267,271,'0',0,0,0,-1,0,1,-864.073,-420.33,12.208,5.61996,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167121,2434,0,267,271,'0',0,0,0,-1,0,1,-826.355,-514.603,13.2019,3.24146,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167122,2434,0,267,271,'0',0,0,0,-1,0,1,-826.566,-514.741,13.1909,3.22376,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167123,2434,0,267,271,'0',0,0,0,-1,0,1,-772.994,-529.219,20.8964,5.34041,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167124,2434,0,267,271,'0',0,0,0,-1,0,1,-773.472,-526.871,21.3032,4.91285,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167125,2434,0,267,271,'0',0,0,0,-1,0,1,-915.314,-416.524,8.04292,5.74213,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167126,2434,0,267,271,'0',0,0,0,-1,0,1,-915.724,-418.445,7.44239,4.92183,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167127,2434,0,267,271,'0',0,0,0,-1,0,1,-769.896,-676.539,11.8627,0.92749,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167128,2434,0,267,271,'0',0,0,0,-1,0,1,-776.995,-681.734,10.645,1.14385,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167201,2386,0,267,271,'0',0,0,0,-1,0,1,-852.268,-560.181,11.6908,3.82227,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167202,2386,0,267,271,'0',0,0,0,-1,0,1,-850.748,-561.89,11.6908,3.14159,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167203,2386,0,267,271,'0',0,0,0,-1,0,1,-874.746,-573.897,11.6758,2.28638,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167204,2386,0,267,271,'0',0,0,0,-1,0,1,-877.416,-574.223,11.5033,1.0821,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167205,2386,0,267,271,'0',0,0,0,-1,0,1,-863.81,-496.398,13.4382,5.34071,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167206,2386,0,267,271,'0',0,0,0,-1,0,1,-863.394,-494.436,13.4375,5.53269,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167207,2386,0,267,271,'0',0,0,0,-1,0,1,-818.436,-503.501,15.3768,3.71755,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167208,2386,0,267,271,'0',0,0,0,-1,0,1,-817.583,-505.381,15.2609,3.03687,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167209,2386,0,267,271,'0',0,0,0,-1,0,1,-787.598,-505.655,18.9435,6.05629,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167210,2386,0,267,271,'0',0,0,0,-1,0,1,-787.574,-504.358,18.9435,5.79449,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167211,2386,0,267,271,'0',0,0,0,-1,0,1,-726.371,-574.912,25.5261,4.16828,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0),
(48167212,2386,0,267,271,'0',0,0,0,-1,0,1,-726.914,-575.805,25.4761,4.03917,2100,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0);
DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 48167001 AND 48167013 OR `guid` BETWEEN 48167101 AND 48167128 OR `guid` BETWEEN 48167201 AND 48167212;
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) SELECT 127, `guid` FROM `creature` WHERE `guid` BETWEEN 48167101 AND 48167128 OR `guid` BETWEEN 48167201 AND 48167212;

-- Paths: the crier and the guards run, and a guard's last point no longer holds it for 35 minutes (it wanders about its post)
UPDATE `waypoint_path` SET `MoveType` = 1 WHERE `PathId` IN (810024350,822435020,822435030,822435040,822435050,822435060,822435070,822435080,822435090,822435100,822435110);
UPDATE `waypoint_path_node` SET `Delay` = 0 WHERE `PathId` IN (822435020,822435030,822435040,822435050,822435060,822435070,822435080,822435090,822435100,822435110);
DELETE FROM `waypoint_path` WHERE `PathId` = 822434000;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (822434000,0,0,NULL,'Shadowy Assassin - to Magistrate Maleb (VMaNGOS)');
DELETE FROM `waypoint_path_node` WHERE `PathId` = 822434000;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(822434000,1,-856.004,-529.716,10.1312,NULL,0),
(822434000,2,-860.056,-516.084,11.1381,NULL,0),
(822434000,3,-861.821,-497.294,13.3546,NULL,0),
(822434000,4,-863.06,-492.887,13.3547,NULL,0),
(822434000,5,-875.937,-484.004,13.3554,NULL,0),
(822434000,6,-864.933,-476.367,13.3554,NULL,0);

-- Texts
DELETE FROM `creature_text` WHERE `CreatureID` = 2434 OR (`CreatureID` = 2386 AND `GroupID` = 0);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(2386,0,0,'Get to your posts! Let no invader reach Southshore!',12,7,0,0,0,0,0,611,0,'VMaNGOS'),
(2386,0,1,'Anyone suspicious is to be taken down quickly. Get to your posts as quickly as possible!',12,7,0,0,0,0,0,612,0,'VMaNGOS'),
(2434,0,0,'The meddlers shall pay for their interference. Retreat to the shadows!',12,0,0,0,0,0,0,633,0,'VMaNGOS, Magistrate alive'),
(2434,0,1,'The Magistrate is too well protected. Retreat!',12,0,0,0,0,0,0,634,0,'VMaNGOS, Magistrate alive'),
(2434,0,2,'You may have succeeded in stopping us this time, but we shall return-- this we assure you!',12,0,0,0,0,0,0,635,0,'VMaNGOS, Magistrate alive'),
(2434,1,0,'The deed is done! The Magistrate is dead-- to the shadows, my brethren.',12,0,0,0,0,0,0,630,0,'VMaNGOS, Magistrate dead'),
(2434,1,1,'The Magistrate has fallen! Make your escape, my brothers.',12,0,0,0,0,0,0,631,0,'VMaNGOS, Magistrate dead'),
(2434,1,2,'Haha! Alterac and Hillsbrad shall come under our rightful rule once again now that the Magistrate has fallen. Retreat!',12,0,0,0,0,0,0,632,0,'VMaNGOS, Magistrate dead');

-- The crier: yells, runs his path into the town, warns the guards, dies
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` = 20301755 AND `id` = 2435;
DELETE FROM `smart_scripts` WHERE (`entryorguid` = 2435 AND `source_type` = 0) OR (`entryorguid` = 243500 AND `source_type` = 9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(2435,0,0,0,37,0,100,0,0,0,0,0,48,1,0,0,1,'Southshore Crier - On Initialize - Set Active'),
(2435,0,1,2,11,0,100,0,0,0,0,0,59,1,0,0,1,'Southshore Crier - On Respawn - Set Run'),
(2435,0,2,0,61,0,100,0,0,0,0,0,53,1,810024350,0,1,'Southshore Crier - On Respawn - Run into Southshore'),
(2435,0,3,0,60,0,100,257,2000,2000,0,0,1,1,0,0,1,'Southshore Crier - 2 s after Respawn - Yell (No Repeat)'),
(2435,0,4,0,40,0,100,0,14,810024350,0,0,80,243500,2,0,1,'Southshore Crier - On Last Waypoint - Run Script'),
(243500,9,0,0,0,0,100,0,0,0,0,0,1,0,0,0,1,'Southshore Crier - Script - Warn the Citizens'),
(243500,9,1,0,0,0,100,0,7000,7000,0,0,1,2,0,0,1,'Southshore Crier - Script - Call the Guards'),
(243500,9,2,0,0,0,100,0,14000,14000,0,0,1,3,0,0,1,'Southshore Crier - Script - Grab Neck'),
(243500,9,3,0,0,0,100,0,2000,2000,0,0,1,4,0,0,1,'Southshore Crier - Script - Last Words'),
(243500,9,4,0,0,0,100,0,4000,4000,0,0,11,2596,2,0,1,'Southshore Crier - Script - Cast Touch of the Black Claw on Self (it kills him)'),
(243500,9,5,0,0,0,100,0,1000,1000,0,0,51,0,0,0,1,'Southshore Crier - Script - Die if still Alive');

-- The guards
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` BETWEEN -48167212 AND -48167201;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`)
SELECT -CAST(c.`guid` AS SIGNED),0,s.`id`,s.`link`,s.`ev`,0,100,s.`fl`,s.`p1`,s.`p2`,0,0,s.`act`,s.`a1`,0,0,1,s.`txt` FROM `creature` c JOIN (
          SELECT 0 AS `id`,0 AS `link`,2 AS `ev`,1 AS `fl`,0 AS `p1`,15 AS `p2`,25 AS `act`,0 AS `a1`,'Southshore Guard - Between 0-15% Health - Flee for Assist (No Repeat)' AS `txt`
UNION ALL SELECT 1,2,11,0,0,0,47,0,'Southshore Guard (raid) - On Respawn - Set Invisible'
UNION ALL SELECT 2,3,61,0,0,0,8,0,'Southshore Guard (raid) - On Respawn - Set Passive'
UNION ALL SELECT 3,0,61,0,0,0,59,1,'Southshore Guard (raid) - On Respawn - Set Run'
UNION ALL SELECT 9,0,37,0,0,0,48,1,'Southshore Guard (raid) - On Initialize - Set Active'
UNION ALL SELECT 4,5,60,257,50000,50000,47,1,'Southshore Guard (raid) - 50 s after Respawn - Set Visible (No Repeat)'
UNION ALL SELECT 5,6,61,0,0,0,8,2,'Southshore Guard (raid) - 50 s after Respawn - Set Aggressive'
) s WHERE c.`guid` BETWEEN 48167201 AND 48167212;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`)
SELECT -CAST(p.g AS SIGNED),0,6,0,61,0,100,0,0,0,0,0,53,1,p.p,0,1,'Southshore Guard (raid) - 50 s after Respawn - Run to Post' FROM (SELECT 48167201 AS g, 822435020 AS p UNION ALL SELECT 48167202 AS g, 822435030 AS p UNION ALL SELECT 48167203 AS g, 822435040 AS p UNION ALL SELECT 48167204 AS g, 822435050 AS p UNION ALL SELECT 48167205 AS g, 822435060 AS p UNION ALL SELECT 48167206 AS g, 822435070 AS p UNION ALL SELECT 48167207 AS g, 822435080 AS p UNION ALL SELECT 48167208 AS g, 822435090 AS p UNION ALL SELECT 48167209 AS g, 822435100 AS p UNION ALL SELECT 48167210 AS g, 822435110 AS p) p
UNION ALL SELECT -CAST(p.g AS SIGNED),0,7,0,58,0,100,0,0,p.p,0,0,89,3,0,0,1,'Southshore Guard (raid) - On Path Ended - Wander at Post' FROM (SELECT 48167201 AS g, 822435020 AS p UNION ALL SELECT 48167202 AS g, 822435030 AS p UNION ALL SELECT 48167203 AS g, 822435040 AS p UNION ALL SELECT 48167204 AS g, 822435050 AS p UNION ALL SELECT 48167205 AS g, 822435060 AS p UNION ALL SELECT 48167206 AS g, 822435070 AS p UNION ALL SELECT 48167207 AS g, 822435080 AS p UNION ALL SELECT 48167208 AS g, 822435090 AS p UNION ALL SELECT 48167209 AS g, 822435100 AS p UNION ALL SELECT 48167210 AS g, 822435110 AS p) p;
UPDATE `smart_scripts` SET `link` = 0 WHERE `source_type` = 0 AND `id` = 5 AND `entryorguid` IN (-48167211,-48167212);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(-48167201,0,8,0,60,0,100,257,51000,51000,0,0,1,0,0,0,1,'Southshore Guard (raid) - 51 s after Respawn - Say Line 0 (No Repeat)'),
(-48167205,0,8,0,60,0,100,257,51000,51000,0,0,1,0,0,0,1,'Southshore Guard (raid) - 51 s after Respawn - Say Line 0 (No Repeat)');

-- The assassins
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` BETWEEN -48167128 AND -48167101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`)
SELECT -CAST(c.`guid` AS SIGNED),0,s.`id`,s.`link`,s.`ev`,0,100,s.`fl`,s.`p1`,s.`p2`,s.`p3`,s.`p4`,s.`act`,s.`a1`,s.`a2`,0,1,s.`txt` FROM `creature` c JOIN (
          SELECT 0 AS `id`,1 AS `link`,11 AS `ev`,0 AS `fl`,0 AS `p1`,0 AS `p2`,0 AS `p3`,0 AS `p4`,47 AS `act`,0 AS `a1`,0 AS `a2`,'Shadowy Assassin (raid) - On Respawn - Set Invisible' AS `txt`
UNION ALL SELECT 1,2,61,0,0,0,0,0,8,0,0,'Shadowy Assassin (raid) - On Respawn - Set Passive'
UNION ALL SELECT 2,0,61,0,0,0,0,0,2,108,0,'Shadowy Assassin (raid) - On Respawn - Set Faction 108 (guards leave it alone)'
UNION ALL SELECT 11,0,37,0,0,0,0,0,48,1,0,'Shadowy Assassin (raid) - On Initialize - Set Active'
UNION ALL SELECT 12,0,4,0,0,0,0,0,2,97,0,'Shadowy Assassin (raid) - On Aggro - Set Faction 97 (guards attack it)'
UNION ALL SELECT 3,4,60,257,65000,65000,0,0,47,1,0,'Shadowy Assassin (raid) - 65 s after Respawn - Set Visible (No Repeat)'
UNION ALL SELECT 4,0,61,0,0,0,0,0,8,2,0,'Shadowy Assassin (raid) - 65 s after Respawn - Set Aggressive'
UNION ALL SELECT 5,0,1,0,1000,5000,5000,5000,11,1785,32,'Shadowy Assassin (raid) - Out of Combat - Cast Stealth on Self (if not present)'
UNION ALL SELECT 7,0,60,257,2080000,2080000,0,0,1,0,0,'Shadowy Assassin (raid) - Raid over, Magistrate Alive - Say Line 0 (No Repeat)'
UNION ALL SELECT 8,0,60,257,2080000,2080000,0,0,1,1,0,'Shadowy Assassin (raid) - Raid over, Magistrate Dead - Say Line 1 (No Repeat)'
UNION ALL SELECT 9,0,60,257,2088000,2088000,0,0,41,0,0,'Shadowy Assassin (raid) - Raid over - Despawn (No Repeat)'
) s WHERE c.`guid` BETWEEN 48167101 AND 48167128;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`)
SELECT -CAST(m.g AS SIGNED),0,6,0,1,0,100,257,m.ms,m.ms,0,0,53,0,822434000,0,1,'Shadowy Assassin (raid) - Out of Combat - Set out for the Magistrate (No Repeat)' FROM (SELECT 48167109 AS g, 245000 AS ms UNION ALL SELECT 48167110 AS g, 245000 AS ms UNION ALL SELECT 48167111 AS g, 425000 AS ms UNION ALL SELECT 48167112 AS g, 425000 AS ms UNION ALL SELECT 48167113 AS g, 605000 AS ms UNION ALL SELECT 48167114 AS g, 605000 AS ms UNION ALL SELECT 48167115 AS g, 785000 AS ms UNION ALL SELECT 48167116 AS g, 785000 AS ms UNION ALL SELECT 48167117 AS g, 965000 AS ms UNION ALL SELECT 48167118 AS g, 965000 AS ms UNION ALL SELECT 48167119 AS g, 1145000 AS ms UNION ALL SELECT 48167120 AS g, 1145000 AS ms UNION ALL SELECT 48167121 AS g, 1325000 AS ms UNION ALL SELECT 48167122 AS g, 1325000 AS ms UNION ALL SELECT 48167123 AS g, 1505000 AS ms UNION ALL SELECT 48167124 AS g, 1505000 AS ms UNION ALL SELECT 48167125 AS g, 1685000 AS ms UNION ALL SELECT 48167126 AS g, 1685000 AS ms UNION ALL SELECT 48167127 AS g, 1865000 AS ms UNION ALL SELECT 48167128 AS g, 1865000 AS ms) m
UNION ALL SELECT -CAST(m.g AS SIGNED),0,13,0,40,0,100,0,3,822434000,0,0,2,97,0,0,1,'Shadowy Assassin (raid) - On Waypoint 3 (the hall''s entrance) - Set Faction 97 (guards attack it)' FROM (SELECT 48167109 AS g, 245000 AS ms UNION ALL SELECT 48167110 AS g, 245000 AS ms UNION ALL SELECT 48167111 AS g, 425000 AS ms UNION ALL SELECT 48167112 AS g, 425000 AS ms UNION ALL SELECT 48167113 AS g, 605000 AS ms UNION ALL SELECT 48167114 AS g, 605000 AS ms UNION ALL SELECT 48167115 AS g, 785000 AS ms UNION ALL SELECT 48167116 AS g, 785000 AS ms UNION ALL SELECT 48167117 AS g, 965000 AS ms UNION ALL SELECT 48167118 AS g, 965000 AS ms UNION ALL SELECT 48167119 AS g, 1145000 AS ms UNION ALL SELECT 48167120 AS g, 1145000 AS ms UNION ALL SELECT 48167121 AS g, 1325000 AS ms UNION ALL SELECT 48167122 AS g, 1325000 AS ms UNION ALL SELECT 48167123 AS g, 1505000 AS ms UNION ALL SELECT 48167124 AS g, 1505000 AS ms UNION ALL SELECT 48167125 AS g, 1685000 AS ms UNION ALL SELECT 48167126 AS g, 1685000 AS ms UNION ALL SELECT 48167127 AS g, 1865000 AS ms UNION ALL SELECT 48167128 AS g, 1865000 AS ms) m
UNION ALL SELECT -CAST(m.g AS SIGNED),0,10,0,58,0,100,0,0,822434000,0,0,89,3,0,0,1,'Shadowy Assassin (raid) - On Path Ended - Wander' FROM (SELECT 48167109 AS g, 245000 AS ms UNION ALL SELECT 48167110 AS g, 245000 AS ms UNION ALL SELECT 48167111 AS g, 425000 AS ms UNION ALL SELECT 48167112 AS g, 425000 AS ms UNION ALL SELECT 48167113 AS g, 605000 AS ms UNION ALL SELECT 48167114 AS g, 605000 AS ms UNION ALL SELECT 48167115 AS g, 785000 AS ms UNION ALL SELECT 48167116 AS g, 785000 AS ms UNION ALL SELECT 48167117 AS g, 965000 AS ms UNION ALL SELECT 48167118 AS g, 965000 AS ms UNION ALL SELECT 48167119 AS g, 1145000 AS ms UNION ALL SELECT 48167120 AS g, 1145000 AS ms UNION ALL SELECT 48167121 AS g, 1325000 AS ms UNION ALL SELECT 48167122 AS g, 1325000 AS ms UNION ALL SELECT 48167123 AS g, 1505000 AS ms UNION ALL SELECT 48167124 AS g, 1505000 AS ms UNION ALL SELECT 48167125 AS g, 1685000 AS ms UNION ALL SELECT 48167126 AS g, 1685000 AS ms UNION ALL SELECT 48167127 AS g, 1865000 AS ms UNION ALL SELECT 48167128 AS g, 1865000 AS ms) m;

-- What they say at the end depends on the Magistrate (a living / a dead 2276 within 300 yd)
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceId` = 0 AND `SourceEntry` BETWEEN -48167128 AND -48167101;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`Comment`)
SELECT 22,8,-CAST(`guid` AS SIGNED),0,0,29,1,2276,300,0,'',0,'Shadowy Assassin (raid) - Say Line 0 if the Magistrate is alive' FROM `creature` WHERE `guid` BETWEEN 48167101 AND 48167128
UNION ALL SELECT 22,9,-CAST(`guid` AS SIGNED),0,0,29,1,2276,300,0,'',1,'Shadowy Assassin (raid) - Say Line 1 if he is not' FROM `creature` WHERE `guid` BETWEEN 48167101 AND 48167128;
