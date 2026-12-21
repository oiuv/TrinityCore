-- Barrow Deeps: Sonya Darkhallow's loot moves into the Cache of the Warden, the chest her death leaves on live (Wowhead Forever
-- object 651023, display 124896; library cache-of-the-warden-wowhead-1219.txt; loot list wowsims 3b298016f, MIT, credit in
-- NOTICE.md). Wowhead's 22 looted chests held about one Corrupted Leggings token (279037/279038/279039) and one other item each,
-- so the chest gives one token (group 1) and one of the seven items (group 2): 269027, 278957, 278976, 278977, 278979, 278980,
-- 278981. Equal chances inside each group (the sample is too small for rates). 278978 Bracers of Unending Watch and 279503 Talons
-- of the Iron Raven (16 Dec best guesses) are not in the chest and leave her loot. Chest template as Cache of the Firelord 179703
-- (lock 57, consumable, line of sight, not in combat) with group loot rules (Data20 0x20, world 2026_11_22_90). Wowhead has no
-- spot for it, so her death summons it where she falls (1 hour). Her body keeps only her gold. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry`=651023;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(651023, 3, 124896, 'Cache of the Warden', '', '', '', 1, 57, 651023, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 71542);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=651023;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(651023,0,279037,0,0,1,1,1,1,'Cache of the Warden: Corrupted Leggings of the Warden (Wowhead, wowsims)'),
(651023,0,279038,0,0,1,1,1,1,'Cache of the Warden: Corrupted Leggings of the Sentinel (Wowhead, wowsims)'),
(651023,0,279039,0,0,1,1,1,1,'Cache of the Warden: Corrupted Leggings of the Harbinger (Wowhead, wowsims)'),
(651023,0,269027,0,0,1,2,1,1,'Cache of the Warden: Sonya''s Darkened Glaive (Wowhead, wowsims)'),
(651023,0,278957,0,0,1,2,1,1,'Cache of the Warden: Buriza-Do Kyanon (Wowhead, wowsims)'),
(651023,0,278976,0,0,1,2,1,1,'Cache of the Warden: Footpads of Final Judgment (Wowhead, wowsims)'),
(651023,0,278977,0,0,1,2,1,1,'Cache of the Warden: Nightwarden Bindings (Wowhead, wowsims)'),
(651023,0,278979,0,0,1,2,1,1,'Cache of the Warden: Warden''s Resolve (Wowhead, wowsims)'),
(651023,0,278980,0,0,1,2,1,1,'Cache of the Warden: Hunter''s Trophy (Wowhead, wowsims)'),
(651023,0,278981,0,0,1,2,1,1,'Cache of the Warden: Signet of Darkhallow (Wowhead, wowsims)');
-- her body: gold only
DELETE FROM `creature_loot_template` WHERE `Entry`=259912;
UPDATE `creature_template_difficulty` SET `LootID`=0 WHERE `Entry`=259912 AND `DifficultyID`=0;
DELETE FROM `reference_loot_template` WHERE `Entry`=48181821;
-- the chest appears where she dies
DELETE FROM `smart_scripts` WHERE `entryorguid`=259912 AND `source_type`=0 AND `id`=34;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259912,0,34,0,6,0,100,0,0,0,0,0,0,50,651023,3600,1,0,0,0,1,0,0,0,0,0,0,0,'Sonya Darkhallow - on death: Cache of the Warden where she falls (1 hour)');
