-- BEST GUESS (Karrz 16 Dec: "Can you make the raids to your best guess?"). Loot lists for the Barrow Deeps bosses no source has
-- loot for yet, filled with the live raid epics that live sent with no boss (hotfixes 2026_12_13_86 .. 2026_12_15_86). Each item
-- goes to the boss its name and theme point at (Darlissa / Sayaad / desire -> Torment of the Sayaad; Songwood / time /
-- elsewhere -> Del'lynar Songwood; Darkhallow / warden / hunter -> Sonya Darkhallow; Umbrinoth / Legion / empires -> Umbrinoth).
-- Every row is a guess: listed in RAID-GUESSES-1216.md, replace with live data when it appears. 2 items per kill (later bosses;
-- Chillhowl gives 1), equal chance. Torment of the Sayaad's list is on Darlissa (Ravus keeps the gold). Umbrinoth's list
-- 48181822 waits for his creature (next batch). Safe to run again.
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 48181819 AND 48181822;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181819,0,278964,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Darlissa''s Embrace (BEST GUESS)'),
(48181819,0,278556,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Sayaadstep Sandals (BEST GUESS)'),
(48181819,0,278965,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Lover''s Guile (BEST GUESS)'),
(48181819,0,278966,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Footpads of Secret Trysts (BEST GUESS)'),
(48181819,0,278967,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Kilt of Eternal Devotion (BEST GUESS)'),
(48181819,0,278968,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Mantle of Desire (BEST GUESS)'),
(48181819,0,278969,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Idol of Primal Attraction (BEST GUESS)'),
(48181819,0,278916,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Waistguard of Hidden Splendor (BEST GUESS)'),
(48181819,0,278670,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Edge of Obsession (BEST GUESS)'),
(48181819,0,279498,0,0,1,1,1,1,'Torment of the Sayaad (Ravus and Darlissa): Locket of Forbidden Love (BEST GUESS)'),
(48181820,0,278941,0,0,1,1,1,1,'Del''lynar Songwood: Songwood Grasps (BEST GUESS)'),
(48181820,0,278945,0,0,1,1,1,1,'Del''lynar Songwood: The Uncertain Circle (BEST GUESS)'),
(48181820,0,278971,0,0,1,1,1,1,'Del''lynar Songwood: Gloves of Distant Self (BEST GUESS)'),
(48181820,0,278975,0,0,1,1,1,1,'Del''lynar Songwood: Inverted Stopwatch (BEST GUESS)'),
(48181820,0,278943,0,0,1,1,1,1,'Del''lynar Songwood: Bracers of Elsewhere (BEST GUESS)'),
(48181820,0,278937,0,0,1,1,1,1,'Del''lynar Songwood: Flickerstep Treads (BEST GUESS)'),
(48181820,0,278940,0,0,1,1,1,1,'Del''lynar Songwood: Circlet of Preserved Moments (BEST GUESS)'),
(48181820,0,278665,0,0,1,1,1,1,'Del''lynar Songwood: Riftbite (BEST GUESS)'),
(48181820,0,278671,0,0,1,1,1,1,'Del''lynar Songwood: Parallax (BEST GUESS)'),
(48181820,0,279499,0,0,1,1,1,1,'Del''lynar Songwood: Paradox Band (BEST GUESS)'),
(48181821,0,269027,0,0,1,1,1,1,'Sonya Darkhallow: Sonya''s Darkened Glaive (BEST GUESS)'),
(48181821,0,278981,0,0,1,1,1,1,'Sonya Darkhallow: Signet of Darkhallow (BEST GUESS)'),
(48181821,0,278978,0,0,1,1,1,1,'Sonya Darkhallow: Bracers of Unending Watch (BEST GUESS)'),
(48181821,0,278979,0,0,1,1,1,1,'Sonya Darkhallow: Warden''s Resolve (BEST GUESS)'),
(48181821,0,278977,0,0,1,1,1,1,'Sonya Darkhallow: Nightwarden Bindings (BEST GUESS)'),
(48181821,0,278976,0,0,1,1,1,1,'Sonya Darkhallow: Footpads of Final Judgment (BEST GUESS)'),
(48181821,0,278980,0,0,1,1,1,1,'Sonya Darkhallow: Hunter''s Trophy (BEST GUESS)'),
(48181821,0,278957,0,0,1,1,1,1,'Sonya Darkhallow: Buriza-Do Kyanon (BEST GUESS)'),
(48181821,0,279503,0,0,1,1,1,1,'Sonya Darkhallow: Talons of the Iron Raven (BEST GUESS)'),
(48181822,0,278913,0,0,1,1,1,1,'Umbrinoth: Umbrinoth''s Heart (BEST GUESS)'),
(48181822,0,278925,0,0,1,1,1,1,'Umbrinoth: Skullforged Pauldrons (BEST GUESS)'),
(48181822,0,278944,0,0,1,1,1,1,'Umbrinoth: Waistguard of the Inexorable (BEST GUESS)'),
(48181822,0,278946,0,0,1,1,1,1,'Umbrinoth: Deepburn Mantle (BEST GUESS)'),
(48181822,0,278970,0,0,1,1,1,1,'Umbrinoth: Legwraps of Gathering Flame (BEST GUESS)'),
(48181822,0,278988,0,0,1,1,1,1,'Umbrinoth: Legionmaster''s Handgrips (BEST GUESS)'),
(48181822,0,280212,0,0,1,1,1,1,'Umbrinoth: Band of Fallen Ambition (BEST GUESS)'),
(48181822,0,278678,0,0,1,1,1,1,'Umbrinoth: Drazhuul, Harvester of Empires (BEST GUESS)');
DELETE FROM `creature_loot_template` WHERE `Entry` IN (8387024,8387025,8387026);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387024,1,48181819,100,0,1,0,2,2,'Darlissa: 2 item(s) from the Torment of the Sayaad list each kill (BEST GUESS)'),
(8387025,1,48181820,100,0,1,0,2,2,'Del''lynar Songwood: 2 item(s) from the list each kill (BEST GUESS)'),
(8387026,1,48181821,100,0,1,0,2,2,'Sonya Darkhallow: 2 item(s) from the list each kill (BEST GUESS)');
UPDATE `creature_template_difficulty` SET `LootID` = `Entry` WHERE `Entry` IN (8387024,8387025,8387026) AND `DifficultyID` = 0;
