-- Kagil 267327, Junior Skinning Trainer (Durotar), stood on the hill on top of The Den. The spawn came from a map pin
-- (2026_11_05_99) with the height of the ground above. Under that spot the server's height data has The Den's floor at
-- 50.46 (indoors, area 364 The Den); the old height 74.34 is the hilltop. No live capture of him exists (INFERRED spot,
-- the x/y of the pin is kept).
UPDATE `creature` SET `position_z` = 50.462 WHERE `guid` = 26732700 AND `id` = 267327;
