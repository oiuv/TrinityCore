-- 5 ruRU creature names that world 2026_12_19_40 missed: the retail name has quote marks, and the list reader took them off, so
-- the guard never matched (PC check 12-19). Classic (VMaNGOS) names; same guard: only the retail name is replaced. Safe to run again.
UPDATE `creature_template_locale` SET `Name`='"Визгун" Шипогрив' WHERE `entry`=3229 AND `locale`='ruRU' AND `Name`='"Визгун" Терновая Мантия';
UPDATE `creature_template_locale` SET `Name`='Толпогон 9-60' WHERE `entry`=6229 AND `locale`='ruRU' AND `Name`='"Толпогон 9-60"';
UPDATE `creature_template_locale` SET `Name`='Электрошокер 6000' WHERE `entry`=6235 AND `locale`='ruRU' AND `Name`='"Электрошокер-6000"';
UPDATE `creature_template_locale` SET `Name`='Торготрон 1000' WHERE `entry`=12245 AND `locale`='ruRU' AND `Name`='"Торготрон 1000"';
UPDATE `creature_template_locale` SET `Name`='Робо-торговец 680' WHERE `entry`=12246 AND `locale`='ruRU' AND `Name`='"Робо-торговец 680"';
