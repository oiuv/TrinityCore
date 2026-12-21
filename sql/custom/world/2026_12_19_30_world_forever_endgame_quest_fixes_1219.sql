-- WoW Forever: level 50-60 and dungeon quests that could not be picked up, done or handed in (12-19 sweep against live data).
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
-- Source: github.com/JIVESCORP/eg-link-output-wowf (npcs offers/takes, vendors, quests). Changed: picked and converted to our tables.
-- Safe to run again.

-- 1) Deliana (Ironforge, Tier 0.5 chain). Live has only the new Deliana 230319 there: she gives 8922 A Supernatural Device and
--    8929 In Search of Anthion, takes 8977 Return to Deliana, and runs the new 84147/84163/84179/84195/97447-97450 quests,
--    with the merchant option "I have regrets about the items you gave me..." (live builds 71346-71542).
--    We still spawned the old Deliana 16013, so none of the 230319 quests (An Earnest Proposition, Just Compensation,
--    Anthion's Parting Words, Saving the Best for Last) could be taken, and her replacement shop was empty.
--    Same move as Mokvar 16012 -> 230317 on the Horde side (2026_12_06_30): spawn swap, old quests copied, shop and
--    "sold once quest X is done" rules copied from Mokvar (live Deliana and Mokvar sell the same Feralheart items).
UPDATE `creature` SET `id` = 230319 WHERE `guid` = 20302422 AND `id` = 16013;
INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) SELECT 230319, `quest`, 71542 FROM `creature_queststarter` WHERE `id` = 16013;
INSERT IGNORE INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) SELECT 230319, `quest`, 71542 FROM `creature_questender` WHERE `id` = 16013;
DELETE FROM `creature_queststarter` WHERE `id` = 16013;
DELETE FROM `creature_questender` WHERE `id` = 16013;
UPDATE `creature_template` SET `npcflag` = (`npcflag` | 128) WHERE `entry` = 230319;
DELETE FROM `npc_vendor` WHERE `entry` = 230319;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`)
SELECT 230319,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,71542 FROM `npc_vendor` WHERE `entry` = 230317;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 23 AND `SourceGroup` = 230319;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 23,230319,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,REPLACE(`Comment`,'Mokvar','Deliana')
FROM `conditions` WHERE `SourceTypeOrReferenceId` = 23 AND `SourceGroup` = 230317;
-- Her old greeting (menu 7071) with live's merchant option, in place of the placeholder menu 2998006.
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 230319;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (230319,7071,71542);
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 7071 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(7071,123616,0,1,'I have regrets about the items you gave me. Maybe I could buy replacements?',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71542);

-- 2) Mount Hyjal: 96302 Arch Absolution (Marn Euhorn 264795) and 96979 Sacred Refreshment (Galvinquam Leafsyre 267109).
--    2026_11_25_56 took their givers away until the spell focus objects existed; 2026_12_11_43 placed both focus objects
--    but never gave the quests back, so nobody could pick them up. Live offers both at these NPCs.
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((264795,96302),(267109,96979));
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,96302,71542),(267109,96979,71542);

-- 3) Pristine Hide of the Beast 12731 (Lorax's 5063 Cap of the Scarlet Savant, 5067 Leggings of Arcana, 5068 Breastplate of
--    Bloodthirst; live offers them, the item is still in live's item data). Our skinning list for The Beast 10430 lost it,
--    so the three quests could never be done. Back at the VMaNGOS 1.12 rate, in the same group as the other skins.
DELETE FROM `skinning_loot_template` WHERE `Entry` = 10430 AND `Item` = 12731;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(10430,0,12731,1.8957,0,1,1,1,1,'VMaNGOS 1.12: Pristine Hide of the Beast (quests 5063/5067/5068)');

-- 4) Blood Red Key 13140 starts 5202 A Strange Red Key (live turned in). Ur'dan 14522 only dropped it to players already on a
--    quest that needs it, and no quest needs it before 5202 starts. Same as the Jaedenar drops: no quest needed.
UPDATE `creature_loot_template` SET `QuestRequired` = 0 WHERE `Entry` = 14522 AND `Item` = 13140 AND `ItemType` = 0;

-- 5) 99212 An Epic Ride (Milli Featherwhistle, gnomes, live build 71427): inspect the White, Yellow and Green Swift
--    Mechanostriders. 2026_12_08_29 removed our only Swift Green Mechanostrider 276736 (it stood on the old Yellow spot), so
--    the third objective could never be done. Spot INFERRED: the old AnoCore spot, now free (Yellow stands 6 yd away).
DELETE FROM `creature` WHERE `guid` = 48199500;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48199500,276736,0,0,0,'0',0,0,0,-1,0,0,-5446.52,-611.167,394.257,4.2935,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71427);
