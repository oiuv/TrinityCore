-- Neeru Fireblade 3216 (Orgrimmar, Cleft of Shadow) showed his later retail name "Арнак Огненный Клинок" on Russian clients
-- (Discord 12-18, confirmed on dev). The VMaNGOS ruRU names file (2026_10_24_40) only fills empty or English names, so the
-- retail Russian name from the base database stayed. Classic ruRU (VMaNGOS): "Нииру Огненный Клинок". Safe to run again.
UPDATE `creature_template_locale` SET `Name`='Нииру Огненный Клинок' WHERE `entry`=3216 AND `locale`='ruRU';
