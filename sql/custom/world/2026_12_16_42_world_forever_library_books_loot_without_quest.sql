-- Library books Baxtan: On Destructive Magics (208800, Goblin Tome 407566 in Ratchet), Secrets of the Dreamers (209846, Scrolls
-- 409692 at the Wailing Caverns) and Ataeric: On Arcane Curiosities (210177, Arcane Secrets 410299 at the Sepulcher): the book
-- object could not be used (Discord 12-16, TERAN). Their loot rows were marked quest-only (QuestRequired 1), so the object only
-- opens while the book quest is in the log, and Baxtan's quest 79097 is only offered with the book in the bags (2026_11_06_80):
-- no way in. The other library books drop with QuestRequired 0 (2026_11_05_99) and work; these three now do the same.
-- Secrets of the Dreamers (78143) and Ataeric (79096) came later (2026_11_25_40) and missed the two rules the other books have:
-- the librarians offer the quest only to a player who carries the book (2026_11_06_80), and the book object is hidden once the
-- quest is turned in (2026_11_14_08). Safe to run again.
UPDATE `gameobject_loot_template` SET `QuestRequired`=0 WHERE `Entry`=119437 AND `ItemType`=0 AND `Item`=208800;
UPDATE `gameobject_loot_template` SET `QuestRequired`=0 WHERE `Entry`=119761 AND `ItemType`=0 AND `Item`=209846;
UPDATE `gameobject_loot_template` SET `QuestRequired`=0 WHERE `Entry`=119849 AND `ItemType`=0 AND `Item`=210177;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `ConditionTypeOrReference`=2 AND `SourceEntry` IN (78143,79096);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(19,0,78143,0,0,2,0,209846,1,0,0,'Secrets of the Dreamers: only with the book'),
(19,0,79096,0,0,2,0,210177,1,0,0,'Ataeric: On Arcane Curiosities: only with the book');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=8 AND `SourceEntry` IN (409692,410299);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(32,8,409692,0,0,8,0,78143,0,0,1,'Library book object 409692: hidden once its book quest 78143 is turned in'),
(32,8,410299,0,0,8,0,79096,0,0,1,'Library book object 410299: hidden once its book quest 79096 is turned in');
