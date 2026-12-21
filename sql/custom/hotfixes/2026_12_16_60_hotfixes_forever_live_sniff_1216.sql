-- WoW Forever: Berdun Cliffbrew's live greeting (for world 2026_12_16_60, menu 38540).
-- Text as live players' games showed it: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf broadcast_text.enUS
-- (build 1.60.1.71346). Changed: converted to our table. EG gives only the words: the text goes in both text fields;
-- Flags 256 and VoiceOverPriorityID 4 are INFERRED (as live's other greeting records). hotfix_data id 2138000
-- (block 2138000-2138009). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID`=285285;
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES (285285,'Greetings, $c! What brings ye all the way out here?','Greetings, $c! What brings ye all the way out here?',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71427);
DELETE FROM `hotfix_data` WHERE `Id`=2138000 OR (`TableHash`=35137211 AND `RecordId`=285285);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES (2138000,1397858000,35137211,285285,1,71427);
