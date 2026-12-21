-- Old quest scenes on quest givers that run C++ scripts (fixq10-1219).
-- 268 Sirra Von'Indi, 2610 Shakes O'Breen, 3693 Terenthis, 6172 Henze Faulk and 6177 Narm Faulk run C++ scripts with an
-- empty AIName, so their SmartAI rows from 2026_12_17_18 are skipped at load. Their scenes (401, 670, 985, 986, 993, 1784,
-- 1787) are now in the C++ scripts: drop the dead rows and their lists. Their creature_text rows stay (harmless).
-- 14720 High Overlord Saurfang: the C++ script only takes the Silithus (war effort) Saurfang; elsewhere it hands the
-- creature back to the AIName AI. With SmartAI the Orgrimmar Saurfang runs his combat rows and the 7784 hand-in speech
-- (lists 481980108-481980110, path 810147200).

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (268, 2610, 3693, 6172, 6177);
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` BETWEEN 481980100 AND 481980107;

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 14720;
