-- Mason's Note (274077, provided by More Valuable Than Gold 96337) could not be read (Discord 12-21, TheOlz): the client's item
-- record points at page 10636 and we had no such page. Text and material as live players read it (EG Link texts, build 71139:
-- "WF 43.4, 67.8", Parchment; the spot is the Loose Floorboard 653847 in Moonbrook).
DELETE FROM `page_text` WHERE `ID`=10636;
INSERT INTO `page_text` (`ID`,`Text`,`NextPageID`,`PlayerConditionID`,`Flags`,`VerifiedBuild`) VALUES
(10636,'WF 43.4, 67.8',0,0,0,71139);
