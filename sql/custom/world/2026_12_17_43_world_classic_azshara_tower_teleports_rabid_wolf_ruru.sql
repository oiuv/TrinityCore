-- Two Discord reports (12-18).
-- 1) Meeting with the Master 3503 (Azshara, manutevi): Sanath Lim-yo 8395 should send you up to Archmage Xylem's tower, but
--    nothing happened. The quest's reward spell 12510 "Teleport to Azshara Tower" and 12520 "Teleport from Azshara Tower" go to
--    a database destination (implicit target 17) and had no spell_target_position row, so the cast failed ("unknown target
--    coordinates") and the quest reward with it. Spots: up = the tower ledge at 3778 -4612 228 (Wowhead comments: Sanath at
--    28,50 sends you to 26,46, then you walk up to Xylem); down = next to Sanath at 3641 -4702 121. Each 1 yd above the floor.
-- 2) Rabid Forest Wolf 277730 had no Russian name: "Бешеный лесной волк" (ru.wowhead, WoW Forever).
-- Safe to run again.
DELETE FROM `spell_target_position` WHERE `ID` IN (12510,12520) AND `EffectIndex`=0;
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(12510,0,0,1,3778,-4612,229,0,0),
(12520,0,0,1,3641,-4702,122,0,0);
DELETE FROM `creature_template_locale` WHERE `entry`=277730 AND `locale`='ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES
(277730,'ruRU','Бешеный лесной волк','','',NULL,0);
