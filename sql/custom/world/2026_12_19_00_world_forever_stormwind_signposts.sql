-- Stormwind: five bare posts (180397 PVP HOLIDAY GENERIC SIGNPOST) stood all year round. In the Arathi Basin week they stood
-- next to the Arathi Basin banners, which have a pole of their own, and in the Warsong Gulch week next to that week's own posts.
-- The spawns came in with our 1.60 sniff (2026_10_03_00, build 70170) without an event. Each one stands 0.1 to 0.6 yards from
-- a Darkspear Islands banner (659520, guids 21201404-21201408) of the same build, so they are the posts of those banners.
-- 2026_12_13_45 put the banners on event 122 (Call to Arms: Darkspear Islands) but left the posts out; now they go with them.
-- Source: the sniffed spawns above (positions of 180397 and 659520, build 70170). The other holiday banners and posts all have
-- an event already. Safe to run twice.
DELETE FROM `game_event_gameobject` WHERE `guid` IN (21200701,21200702,21200703,21200704,21200705);
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES
(122,21200701), -- by banner 21201404
(122,21200702), -- by banner 21201405
(122,21200703), -- by banner 21201406
(122,21200704), -- by banner 21201407
(122,21200705); -- by banner 21201408
