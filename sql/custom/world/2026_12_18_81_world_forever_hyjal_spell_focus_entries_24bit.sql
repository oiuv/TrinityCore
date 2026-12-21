-- Mount Hyjal quest spell focus objects (world 2026_12_11_43 and 2026_12_11_47) move to entries the client can see. An object
-- GUID holds only 23 bits of entry (largest 8388607), so entries 48186900-48186902 reached the client as other entries.
-- New entries 8387190-8387192 (Hyjal Summit thread's entry block 8387100-8387199); spawns 48186000-48186002 keep their
-- guids and spots. Rows are unchanged otherwise. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry` IN (48186900,48186901,48186902,8387190,8387191,8387192);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`Data0`,`Data1`) VALUES
(8387190,8,299,'Defiler''s Remains (spell focus)',2293,10),
(8387191,8,299,'Tranquility Falls (spell focus)',2301,10),
(8387192,8,299,'Top of Horde Mage Tower (spell focus)',2302,10);
UPDATE `gameobject` SET `id` = 8387190 WHERE `guid` = 48186000;
UPDATE `gameobject` SET `id` = 8387191 WHERE `guid` = 48186001;
UPDATE `gameobject` SET `id` = 8387192 WHERE `guid` = 48186002;
