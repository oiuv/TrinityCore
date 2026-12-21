-- Follow-up to 2026_12_18_81: that file moved the Mount Hyjal spell focus templates 48186900-48186902 to 8387190-8387192 but
-- re-pointed only spawns 48186000-48186002. Spawn 48186003 (the second Top of Horde Mage Tower focus, 2026_12_11_49) still
-- used the removed 48186902, so the server skipped it and Blind Vengeance could not be completed. This re-points every spawn
-- still on an old entry, whatever its guid. Safe to run again.
UPDATE `gameobject` SET `id` = 8387190 WHERE `id` = 48186900;
UPDATE `gameobject` SET `id` = 8387191 WHERE `id` = 48186901;
UPDATE `gameobject` SET `id` = 8387192 WHERE `id` = 48186902;
