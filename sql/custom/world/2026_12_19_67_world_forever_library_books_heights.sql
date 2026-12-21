-- Library books under the floor (Discord teran 12-19, fourth book Manual): two book objects sat just below the floor they
-- stand on, so players next to them could not see or loot them. Heights from the dev server's ground check (all surfaces):
-- Manual 423896 (Alterac tower): was 167.68 = terrain under the tower; the tower floor is 171.19 (the live player spots
-- next to the book and the Crushridge Brute inside agree). Book 423899 (Badlands): was 291.32, the lowest floor there is
-- 292.68 (nothing below it). The other library books 423895/423897/423898/423900 were checked and are fine. Safe to run again.
UPDATE `gameobject` SET `position_z` = 171.19 WHERE `guid` = 42389600 AND `id` = 423896;
UPDATE `gameobject` SET `position_z` = 292.68 WHERE `id` = 423899 AND ABS(`position_x` + 6551.26) < 0.1 AND ABS(`position_y` + 3489.58) < 0.1;
