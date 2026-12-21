-- Confront Lorthuna (92646): Archmage Ansirem's blast (1269457, school damage) and the storm hold (1269433, root) use the area "entry"
-- target, which needs conditions; with none they hit everyone, so the blast killed the player, Elaadrin and nearly Ayessa.
-- They are meant for Baron Anvillaxx (256617) and the Malevolent Storms (255830) only.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (1269457,1269433);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1269457,0,0,31,0,3,255830,0,0,0,0,'','Ansirem blast - only Malevolent Storm'),
(13,1,1269457,0,1,31,0,3,256617,0,0,0,0,'','Ansirem blast - or Baron Anvillaxx'),
(13,1,1269433,0,0,31,0,3,255830,0,0,0,0,'','Muln storm hold - only Malevolent Storm'),
(13,1,1269433,0,1,31,0,3,256617,0,0,0,0,'','Muln storm hold - or Baron Anvillaxx');
