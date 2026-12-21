-- Quests that live hands in straight away (EG Link quest records, every 1.60 build: questType 0 = turn-in) but ours had as
-- normal quests (2). The client then opened an empty accept page first (none of them has accept text), the "first half" with
-- no text that players saw on An Unfortunate End 98372 (aithien, 16 Dec). As turn-ins the giver goes straight to the hand-in
-- page; quests that need an item still need it (Player::CanRewardQuest checks item objectives).
-- Left out: Desperate Prayer 5639 (live and other sources disagree, missing live quests thread), the Darkspear Islands quests
-- 98888/98896 (battleground thread), 78307/78699 (object enders only, no giver here).
UPDATE `quest_template` SET `QuestType` = 0 WHERE `ID` IN (5421,78124,78127,78132,78133,78142,78145,78146,78147,78148,78149,78150,79091,79092,79093,79094,79095,79097,79535,79536,79947,79948,79949,79950,79951,79952,80001,81947,81949,81952,81953,81954,81955,81956,84395,84396,84397,84398,84399,84400,84401,84402,91736,91738,91899,91900,91901,91902,91904,91905,91906,91907,92811,92812,93459,93862,94472,94473,94616,94773,94817,94818,96339,97286,98372) AND `QuestType` = 2;

-- An Unfortunate End 98372: live FlagsEx 3 (keep additional items, no gossip after completion).
UPDATE `quest_template` SET `FlagsEx` = 3 WHERE `ID` = 98372;

-- Night Watch Guard 271866 (Duskwood, gives and takes 98372 for both factions): live is friendly to Alliance AND Horde (EG Link
-- creature reactions 5/5). Ours had faction 12 (Stormwind), hostile to Horde, so Horde players and world bots killed him and the
-- quest could not be handed in until he came back. Faction 35 (friendly to all).
-- The quest text speaks of the dead watchman lying on the ground: he lies as dead now (stand state 7, INFERRED: no live capture
-- of how he is shown). He stays alive and clickable.
UPDATE `creature_template` SET `faction` = 35 WHERE `entry` = 271866;
DELETE FROM `creature_template_addon` WHERE `entry` = 271866;
INSERT INTO `creature_template_addon` (`entry`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(271866, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, '');

-- City of Dalaran: Grindle Firespark 246704 takes the barrier round Fel Ancient down when talked to (dungeon guides). He had a
-- gossip flag but no script (dumpins, 16 Dec). Script in classic_instance_city_of_dalaran.cpp.
UPDATE `creature_template` SET `ScriptName` = 'classic_npc_cod_grindle_firespark' WHERE `entry` = 246704;
