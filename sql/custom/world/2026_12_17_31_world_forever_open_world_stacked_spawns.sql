-- Open-world creatures stacked inside each other (not patrols, not named NPCs or rares). Safe to run again.
-- Found by a sweep of every open-world spawn within 1 yd of another on the same phase, after the quest mobs (fixq14-1219).
-- Left alone: patrol formations (members share the leader's spawn spot by design), patrol start points, deer + fawn and
-- other natural pairs, named NPCs, and the Forever sniffed pairs on map 2991 (Skyhopper, High Order Mage/Windshaper) whose
-- two entries stand on one spot in the live capture too.

-- 1) Two or more different mobs on one spot: each spot becomes a pool that spawns one of them (as fixq14-1219 did).
--    Spots fixq14-1219 already pools (Ridgeshade, Deadwood, Bristleback Snortsnout) are left to it; ids 48200010-16/20 unused.
DELETE FROM `pool_members` WHERE `poolSpawnId` BETWEEN 48200000 AND 48200029;
DELETE FROM `pool_template` WHERE `entry` BETWEEN 48200000 AND 48200029;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES
(48200000,1,'Stacked spawn: Defias Enchanter / Defias Night Blade'),
(48200001,1,'Stacked spawn: Elder Mottled Boar / Venomtail Scorpid'),
(48200002,1,'Stacked spawn: Bloodfen Raptor / Darkfang Venomspitter'),
(48200003,1,'Stacked spawn: Barrens Giraffe / Hecklefang Hyena'),
(48200004,1,'Stacked spawn: Bloodfen Raptor / Darkfang Venomspitter'),
(48200005,1,'Stacked spawn: Ashenvale Outrunner / Rotting Slime'),
(48200006,1,'Stacked spawn: Blackmaw Shaman / Timbermaw Shaman'),
(48200007,1,'Stacked spawn: Zukk''ash Stinger / Zukk''ash Tunneler'),
(48200008,1,'Stacked spawn: Mature Paletusk / Twilight Mauler'),
(48200009,1,'Stacked spawn: Farholde Steed / Meadowsbrook Farmhand'),
(48200017,1,'Stacked spawn: Twilight Corrupter / Twilight Fanatic'),
(48200018,1,'Stacked spawn: Farholde Scout / Freshwater Crocolisk'),
(48200019,1,'Stacked spawn: Bristleback Nomad / Bristleback Thornweaver'),
(48200021,1,'Stacked spawn: Bristleback Skullcrusher / Desolace Bone Worm'),
(48200022,1,'Stacked spawn: Eastsea Buccaneer / Eastsea Musketeer'),
(48200023,1,'Stacked spawn: Eastsea Buccaneer / Eastsea Musketeer'),
(48200024,1,'Stacked spawn: Murloc Oracle / Murloc Tideskimmer'),
(48200025,1,'Stacked spawn: Empowered Brute (exact double)'),
(48200026,1,'Stacked spawn: Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(48200027,1,'Stacked spawn: Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(48200028,1,'Stacked spawn: Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(48200029,1,'Stacked spawn: Belfry Bat (Hallow''s End, classic + sniff copy on one spot)');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(0,20004267,48200000,0,'Defias Enchanter / Defias Night Blade'),
(0,20004320,48200000,0,'Defias Enchanter / Defias Night Blade'),
(0,20006667,48200001,0,'Elder Mottled Boar / Venomtail Scorpid'),
(0,20007538,48200001,0,'Elder Mottled Boar / Venomtail Scorpid'),
(0,20007887,48200002,0,'Bloodfen Raptor / Darkfang Venomspitter'),
(0,20073432,48200002,0,'Bloodfen Raptor / Darkfang Venomspitter'),
(0,20013460,48200003,0,'Barrens Giraffe / Hecklefang Hyena'),
(0,20019689,48200003,0,'Barrens Giraffe / Hecklefang Hyena'),
(0,20018622,48200004,0,'Bloodfen Raptor / Darkfang Venomspitter'),
(0,20073595,48200004,0,'Bloodfen Raptor / Darkfang Venomspitter'),
(0,20032356,48200005,0,'Ashenvale Outrunner / Rotting Slime'),
(0,20032549,48200005,0,'Ashenvale Outrunner / Rotting Slime'),
(0,20035266,48200006,0,'Blackmaw Shaman / Timbermaw Shaman'),
(0,48171304,48200006,0,'Blackmaw Shaman / Timbermaw Shaman'),
(0,20050330,48200007,0,'Zukk''ash Stinger / Zukk''ash Tunneler'),
(0,20050378,48200007,0,'Zukk''ash Stinger / Zukk''ash Tunneler'),
(0,25585101,48200008,0,'Mature Paletusk / Twilight Mauler'),
(0,920004883,48200008,0,'Mature Paletusk / Twilight Mauler'),
(0,25638300,48200009,0,'Farholde Steed / Meadowsbrook Farmhand'),
(0,27031000,48200009,0,'Farholde Steed / Meadowsbrook Farmhand'),
(0,48164037,48200017,0,'Twilight Corrupter / Twilight Fanatic'),
(0,987601310,48200017,0,'Twilight Corrupter / Twilight Fanatic'),
(0,48169644,48200018,0,'Farholde Scout / Freshwater Crocolisk'),
(0,987603314,48200018,0,'Farholde Scout / Freshwater Crocolisk'),
(0,920004585,48200019,0,'Bristleback Nomad / Bristleback Thornweaver'),
(0,920010009,48200019,0,'Bristleback Nomad / Bristleback Thornweaver'),
(0,920004635,48200021,0,'Bristleback Skullcrusher / Desolace Bone Worm'),
(0,920095173,48200021,0,'Bristleback Skullcrusher / Desolace Bone Worm'),
(0,987600307,48200022,0,'Eastsea Buccaneer / Eastsea Musketeer'),
(0,987600406,48200022,0,'Eastsea Buccaneer / Eastsea Musketeer'),
(0,987600314,48200023,0,'Eastsea Buccaneer / Eastsea Musketeer'),
(0,987600413,48200023,0,'Eastsea Buccaneer / Eastsea Musketeer'),
(0,987600506,48200024,0,'Murloc Oracle / Murloc Tideskimmer'),
(0,987600604,48200024,0,'Murloc Oracle / Murloc Tideskimmer'),
(0,48169164,48200025,0,'Empowered Brute (exact double)'),
(0,48169165,48200025,0,'Empowered Brute (exact double)'),
(0,20008493,48200026,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,21200029,48200026,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,20008498,48200027,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,21200026,48200027,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,20008501,48200028,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,21200027,48200028,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,20008503,48200029,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)'),
(0,21200028,48200029,0,'Belfry Bat (Hallow''s End, classic + sniff copy on one spot)');

-- 2) Ironforge Mountaineers standing three/two in one body: spread like the classic guard posts (CMaNGOS ClassicDB layout
--    of the same guids, kept at our post; heights as the post).
UPDATE `creature` SET `position_x`=-5505.06,`position_y`=-2034.03 WHERE `guid`=4479;
UPDATE `creature` SET `position_x`=-5508.77,`position_y`=-2032.88 WHERE `guid`=4480;
UPDATE `creature` SET `position_x`=-5507.13,`position_y`=-2034.37 WHERE `guid`=4481;
UPDATE `creature` SET `position_x`=-5249.16 WHERE `guid`=2283; -- the pair stood 1.9 yd apart in classic
UPDATE `creature` SET `position_x`=-5247.26 WHERE `guid`=2284;
UPDATE `creature` SET `position_x`=-5262.68 WHERE `guid`=4089; -- same spacing (INFERRED)
UPDATE `creature` SET `position_x`=-5260.78 WHERE `guid`=4090;

-- 3) A second copy standing in a mob or a patrol start: moved to its own classic spot (ClassicDB, same mob, nobody there).
UPDATE `creature` SET `position_x`=3789.55,`position_y`=-153.04,`position_z`=0.80 WHERE `guid`=20032906; -- Forsaken Thug (ClassicDB 32906)
UPDATE `creature` SET `position_x`=-6366.48,`position_y`=541.94,`position_z`=6.91 WHERE `guid`=20301237; -- Twilight Marauder (ClassicDB 43203)
UPDATE `creature` SET `position_x`=-5990.98,`position_y`=-3532.76,`position_z`=-58.62 WHERE `guid`=20088114; -- Salt Flats Scavenger (ClassicDB 21545)

-- 4) Frostmane camp (Dun Morogh): the second patrol's Novice 20190221 stood still inside the first patrol's Novice; it now
--    walks with its own leader 20190218 (same place in the group as 20190217 has with 20190214).
DELETE FROM `creature_formations` WHERE `memberGUID`=20190221;
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20190218,20190221,4,174.93,512,0,0);
DELETE FROM `creature_formations` WHERE `memberGUID`=20190218 AND `leaderGUID`<>20190218;
INSERT IGNORE INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES (20190218,20190218,0,0,512,0,0);
