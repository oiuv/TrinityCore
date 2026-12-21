-- WoW Forever: Marcy Baker's (Inventory Intake, Three Corners, Redridge) live quests You're Hired! 100360 and Special Deliveries
-- 100362, and the live reward spells that count for them: the Sealed Crate deliveries cast 1334675 (credit 280673), every
-- Craftsman's Writ casts 1334692 (credit 280676). Our writs lost that spell in 2026_12_11_55 because it was not on the server;
-- hotfixes 2026_12_13_55 now brings it.
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf (build 1.60.1.71427):
-- quests.enUS (100360/100362: title, details and objective text, level 60 / min 10, Alliance race mask, zone 44, flags,
-- objectives with ids and credit entries, rewards Merchant Favor 3402 x25/x30, item 262888 / choice 262888-262890, faction 2586
-- override 300000/400000 (as the writs: 30000 = 300 rep), 100360 leads to 100362; the reward spell of 150 writs (the 138 we have) and 8 Sealed Crates), npcs.json
-- (Marcy Baker 256390 offers and takes both). Changed: converted to our tables.
-- INFERRED: the request and reward texts (live's are not known), the two credit templates (live ids, invisible like our other
-- [DNT] credits), and 91903/91908 (the two Sealed Crates no live sample shows; same series as the other eight).
-- Safe to run again.

-- 1) reward spells
UPDATE `quest_template` SET `RewardSpell`=1334692 WHERE `ID` IN (94004,94212,94213,94214,94215,94216,94217,94218,94219,94220,94221,94222,94223,94224,94225,94226,94227,94228,94229,94230,94231,94232,94233,94234,94235,94236,94237,94238,94239,94240,94241,94242,94243,94244,94245,94246,94247,94248,94249,94250,94251,94252,94253,94254,94255,94256,94257,94258,94259,94260,94261,94262,94263,94264,94265,94266,94267,94268,94269,94270,94271,94272,94273,94274,94275,94276,94277,94278,94279,94280,94281,94282,94283,94284,94285,94286,94287,94288,94289,94290,94291,94292,94293,94294,94295,94296,94297,94298,94299,94300,94301,94302,94303,94304,94305,94306,94307,94308,94309,94310,94311,94312,94313,94314,94315,94316,94317,94318,94319,94320,94321,94322,94323,94324,94326,94327,94328,94329,94333,94334,94335,94336,94337,94338,94340,94341,94346,94347,94348,94350,94351,94352,94353,94354,94355,94356,94358,94360);
UPDATE `quest_template` SET `RewardSpell`=1334675 WHERE `ID` IN (91899,91900,91901,91902,91903,91904,91905,91906,91907,91908);

-- 2) the two credit entries the objectives count (live ids; copies of our invisible credit template 268220)
DELETE FROM `creature_template` WHERE `entry` IN (280673,280676);
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID`=0 AND `Entry` IN (280673,280676);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (280673,280676);
DELETE FROM `creature_classic_level` WHERE `entry` IN (280673,280676);
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template` WHERE `entry`=268220;
UPDATE `tmp_c` SET `entry`=280673, `name`='[DNT] Kill Credit: Waylaid Crates delivered';
INSERT INTO `creature_template` SELECT * FROM `tmp_c`;
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry`=268220 AND `DifficultyID`=0;
UPDATE `tmp_c` SET `Entry`=280673;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_c`;
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template_model` WHERE `CreatureID`=268220;
UPDATE `tmp_c` SET `CreatureID`=280673;
INSERT INTO `creature_template_model` SELECT * FROM `tmp_c`;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (280673,60,60);
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template` WHERE `entry`=268220;
UPDATE `tmp_c` SET `entry`=280676, `name`='[DNT] Kill Credit: Craftsman''s Writs fulfilled';
INSERT INTO `creature_template` SELECT * FROM `tmp_c`;
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template_difficulty` WHERE `Entry`=268220 AND `DifficultyID`=0;
UPDATE `tmp_c` SET `Entry`=280676;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_c`;
DROP TEMPORARY TABLE IF EXISTS `tmp_c`;
CREATE TEMPORARY TABLE `tmp_c` AS SELECT * FROM `creature_template_model` WHERE `CreatureID`=268220;
UPDATE `tmp_c` SET `CreatureID`=280676;
INSERT INTO `creature_template_model` SELECT * FROM `tmp_c`;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (280676,60,60);

-- 3) You're Hired! 100360 and Special Deliveries 100362 (Alliance; Marcy gives and takes both)
DELETE FROM `quest_template` WHERE `ID`=100360;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=95926;
UPDATE `tmp_q` SET `ID`=100360, `QuestType`=2, `QuestSortID`=44, `QuestInfoID`=0, `RewardXPDifficulty`=0, `RewardXPMultiplier`=1, `RewardNextQuest`=100362,
    `Flags`=3145728, `FlagsEx`=0, `FlagsEx2`=0, `StartItem`=0, `AllowableRaces`=6130900294268439629,
    `RewardItem1`=262888, `RewardAmount1`=1,
    `RewardChoiceItemID1`=0, `RewardChoiceItemQuantity1`=0, `RewardChoiceItemID2`=0, `RewardChoiceItemQuantity2`=0,
    `RewardChoiceItemID3`=0, `RewardChoiceItemQuantity3`=0,
    `RewardFactionID1`=2586, `RewardFactionValue1`=0, `RewardFactionOverride1`=300000, `RewardFactionID2`=0, `RewardFactionValue2`=0,
    `RewardCurrencyID1`=3402, `RewardCurrencyQty1`=25,
    `LogTitle`='You''re Hired!', `LogDescription`='Complete $1oa shipments by delivering stocked crates to Marcy Baker at Three Corners in Redridge Mountains.', `QuestDescription`='You know, we have fallen a bit behind schedule as of late and could use some focused assistance to get back on track. Normally we only pay per delivery, but I think we can afford to spare a bit of extra currency to someone who can put in the leg work.$B$BIf you could round off a few more deliveries, that would be a tremendous help. I''ll make sure you are properly recognized for your contributions, too.', `VerifiedBuild`=71427;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_classic_level` WHERE `ID`=100360;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (100360,60,10,0);
DELETE FROM `quest_classic_money` WHERE `ID`=100360;
DELETE FROM `creature_queststarter` WHERE `quest`=100360;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (256390,100360);
DELETE FROM `creature_questender` WHERE `quest`=100360;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (256390,100360);
DELETE FROM `quest_template` WHERE `ID`=100362;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=95926;
UPDATE `tmp_q` SET `ID`=100362, `QuestType`=2, `QuestSortID`=44, `QuestInfoID`=0, `RewardXPDifficulty`=0, `RewardXPMultiplier`=1, `RewardNextQuest`=0,
    `Flags`=3145728, `FlagsEx`=0, `FlagsEx2`=0, `StartItem`=0, `AllowableRaces`=6130900294268439629,
    `RewardItem1`=0, `RewardAmount1`=0,
    `RewardChoiceItemID1`=262888, `RewardChoiceItemQuantity1`=1, `RewardChoiceItemID2`=262889, `RewardChoiceItemQuantity2`=1,
    `RewardChoiceItemID3`=262890, `RewardChoiceItemQuantity3`=1,
    `RewardFactionID1`=2586, `RewardFactionValue1`=0, `RewardFactionOverride1`=400000, `RewardFactionID2`=0, `RewardFactionValue2`=0,
    `RewardCurrencyID1`=3402, `RewardCurrencyQty1`=30,
    `LogTitle`='Special Deliveries', `LogDescription`='Fulfill $1oa Craftsman''s Writs for customers across the world, then return to Marcy Baker at Three Corners in Redridge Mountains.', `QuestDescription`='Since you have been eager to help, have you considered fulfilling crafting orders? You do not necessarily need to know how to craft the items yourself, just procure them somehow, ensure they are of a reasonable quality, and deliver them to the customer. You may have noticed I slipped you one a moment ago.$B$BUnlike the deliveries to us, customers typically pay in gold. This work is nonetheless documented and serve as a great way to build esteem among our humble trade group.', `VerifiedBuild`=71427;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_classic_level` WHERE `ID`=100362;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (100362,60,10,0);
DELETE FROM `quest_classic_money` WHERE `ID`=100362;
DELETE FROM `creature_queststarter` WHERE `quest`=100362;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (256390,100362);
DELETE FROM `creature_questender` WHERE `quest`=100362;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (256390,100362);
DELETE FROM `quest_template_addon` WHERE `ID` IN (100360,100362);
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`) VALUES (100360,0),(100362,100360);
DELETE FROM `quest_objectives` WHERE `QuestID` IN (100360,100362);
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(481841,100360,0,0,0,280673,3,0,0,0,0,0,1,'Waylaid Crates delivered',71427),
(481846,100362,0,0,0,280676,3,0,0,0,0,0,1,'Craftsman''s Writs fulfilled',71427);
DELETE FROM `quest_request_items` WHERE `ID` IN (100360,100362);
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES
(100360,'How are those deliveries coming along?',0),
(100362,'Have you fulfilled those orders?',0);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (100360,100362);
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES
(100360,'Well done, $n. That puts us right back on schedule.',0),
(100362,'Well done, $n. Our customers will be pleased.',0);
