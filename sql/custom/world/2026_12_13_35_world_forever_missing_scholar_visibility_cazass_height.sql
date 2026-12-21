-- 1) The Missing Scholar (92849, Zephras Isle), follow-up to 2026_12_13_33. Dev check 12-14: the safe Fillion Flamebreeze
--    (253284) was still seen before "Find Fillion Flamebreeze" was done, so phase 27610 did not hide him (not a phase the server
--    loads; the core then drops a spawn's phase to 0). Hide him with a visibility condition instead: a player sees him once
--    "Find Fillion Flamebreeze" (objective 465686) is done, or with 92849 complete or rewarded (he gives the next quest 92850).
--    The phase rows of _33 are taken back out.
UPDATE `creature` SET `PhaseId` = 0 WHERE `guid` = 21101250 AND `id` = 253284;
UPDATE `creature` SET `PhaseUseFlags` = 0 WHERE `guid` = 21101207 AND `id` = 253002;
DELETE FROM `phase_area` WHERE `AreaId` = 16593 AND `PhaseId` = 27610;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 26 AND `SourceGroup` = 27610 AND `SourceEntry` = 16593;
DELETE FROM `quest_objectives_completion_effect` WHERE `ObjectiveID` = 465686;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 32 AND `SourceGroup` = 5 AND `SourceEntry` = 253284;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(32,5,253284,0,0,48,0,465686,0,1,'',0,0,0,'','Fillion Flamebreeze (safe) visible - The Missing Scholar: Find Fillion Flamebreeze done'),
(32,5,253284,0,1,47,0,92849,66,0,'',0,0,0,'','Fillion Flamebreeze (safe) visible - The Missing Scholar complete or rewarded');

-- 2) Alcaz Prison: Tidemistress Ca'zass (2026_12_13_34) stood 1.3 y above her walkway; dev floor probe 12-14 there: 17.36.
UPDATE `creature` SET `position_z` = 17.36 WHERE `guid` = 48186004 AND `id` = 255997;
