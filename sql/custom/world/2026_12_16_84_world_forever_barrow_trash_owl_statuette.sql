-- Barrow Deeps trash: the Unsullied Owl Statuette 275985 (starts quest 97267, which the missing live quests thread adds in
-- world 2026_12_13_55) drops from almost every Barrow trash type on live. Rates per creature from Wowhead Forever (count / kills,
-- online sweep 17 Dec, library wowhead-raid-npcs-1217.tsv). None from spiderlings, Fel Pollutants or Blackmaw Screechers (no
-- live drops listed). No quest condition: on live it is the item that starts the quest. Trash with no loot list gets LootID =
-- its entry. Safe to run again.
-- left without the owl (no live drop listed): 260574 Deathvenom Spiderling, 266607 Deepfrost Spiderling, 271408 Fel Pollutant, 271419 Blackmaw Screecher
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `DifficultyID`=0 AND `LootID`=0 AND `Entry` IN (260151,260152,260154,260433,260451,260452,260455,260456,260575,265694,265713,266586,266590,266592,266595,266598,266605,266749,267527,267528,267530,267531,267532,267533,267535,267799,267834,271356,271381,271405,271411,271412);
DELETE FROM `creature_loot_template` WHERE `Item`=275985 AND `ItemType`=0 AND `Entry` IN (260151,260152,260154,260433,260451,260452,260455,260456,260575,265694,265713,266586,266590,266592,266595,266598,266605,266749,267527,267528,267530,267531,267532,267533,267535,267799,267834,271356,271381,271405,271411,271412);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(260151,0,275985,10.2,0,1,0,1,1,'Hoarfrost Revenant: Unsullied Owl Statuette (Wowhead live 64/627 kills)'),
(260152,0,275985,9.4,0,1,0,1,1,'Frost Elemental: Unsullied Owl Statuette (Wowhead live 1406/14995 kills)'),
(260154,0,275985,5.4,0,1,0,1,1,'Frost Giant: Unsullied Owl Statuette (Wowhead live 72/1327 kills)'),
(260433,0,275985,18.0,0,1,0,1,1,'Fungal Abomination: Unsullied Owl Statuette (Wowhead live 74/410 kills)'),
(260451,0,275985,17.4,0,1,0,1,1,'Forlorn Sentinel: Unsullied Owl Statuette (Wowhead live 158/909 kills)'),
(260452,0,275985,21.0,0,1,0,1,1,'Phantom Druid: Unsullied Owl Statuette (Wowhead live 30/143 kills)'),
(260455,0,275985,19.6,0,1,0,1,1,'Doomed Naturalist: Unsullied Owl Statuette (Wowhead live 135/688 kills)'),
(260456,0,275985,30.0,0,1,0,1,1,'Spectral Wildkin: Unsullied Owl Statuette (Wowhead live 18/60 kills)'),
(260575,0,275985,18.9,0,1,0,1,1,'Deathvenom Spider: Unsullied Owl Statuette (Wowhead live 50/265 kills)'),
(265694,0,275985,17.6,0,1,0,1,1,'Deathvenom Crawler: Unsullied Owl Statuette (Wowhead live 66/376 kills)'),
(265713,0,275985,13.8,0,1,0,1,1,'Fungal Brute: Unsullied Owl Statuette (Wowhead live 24/174 kills)'),
(266586,0,275985,19.0,0,1,0,1,1,'Deepfrost Weaver: Unsullied Owl Statuette (Wowhead live 78/410 kills)'),
(266590,0,275985,13.4,0,1,0,1,1,'Deepscar Yeti: Unsullied Owl Statuette (Wowhead live 96/717 kills)'),
(266592,0,275985,14.1,0,1,0,1,1,'Deepscar Wendigo: Unsullied Owl Statuette (Wowhead live 169/1198 kills)'),
(266595,0,275985,14.4,0,1,0,1,1,'Deepscar Seer: Unsullied Owl Statuette (Wowhead live 69/478 kills)'),
(266598,0,275985,15.3,0,1,0,1,1,'Deepscar Brute: Unsullied Owl Statuette (Wowhead live 142/930 kills)'),
(266605,0,275985,14.3,0,1,0,1,1,'Deepfrost Matriarch: Unsullied Owl Statuette (Wowhead live 28/196 kills)'),
(266749,0,275985,7.8,0,1,0,1,1,'Ice Elemental: Unsullied Owl Statuette (Wowhead live 99/1266 kills)'),
(267527,0,275985,15.5,0,1,0,1,1,'Blackmaw Totemic: Unsullied Owl Statuette (Wowhead live 39/251 kills)'),
(267528,0,275985,18.8,0,1,0,1,1,'Blackmaw Avenger: Unsullied Owl Statuette (Wowhead live 22/117 kills)'),
(267530,0,275985,16.0,0,1,0,1,1,'Blackmaw Augur: Unsullied Owl Statuette (Wowhead live 93/580 kills)'),
(267531,0,275985,17.0,0,1,0,1,1,'Blackmaw Defender: Unsullied Owl Statuette (Wowhead live 74/435 kills)'),
(267532,0,275985,15.8,0,1,0,1,1,'Blackmaw Shaman: Unsullied Owl Statuette (Wowhead live 174/1103 kills)'),
(267533,0,275985,14.3,0,1,0,1,1,'Blackmaw Warrior: Unsullied Owl Statuette (Wowhead live 139/969 kills)'),
(267535,0,275985,16.4,0,1,0,1,1,'Blackmaw Ursa: Unsullied Owl Statuette (Wowhead live 95/580 kills)'),
(267799,0,275985,12.8,0,1,0,1,1,'Blackmaw Hunter: Unsullied Owl Statuette (Wowhead live 34/266 kills)'),
(267834,0,275985,20.8,0,1,0,1,1,'Crystal Revenant: Unsullied Owl Statuette (Wowhead live 87/419 kills)'),
(271356,0,275985,3.4,0,1,0,1,1,'Stone Giant: Unsullied Owl Statuette (Wowhead live 48/1422 kills)'),
(271381,0,275985,8.9,0,1,0,1,1,'Rime Elemental: Unsullied Owl Statuette (Wowhead live 50/559 kills)'),
(271405,0,275985,12.1,0,1,0,1,1,'Legashi Spiritcaller: Unsullied Owl Statuette (Wowhead live 129/1066 kills)'),
(271411,0,275985,9.9,0,1,0,1,1,'Legashi Warlock: Unsullied Owl Statuette (Wowhead live 73/734 kills)'),
(271412,0,275985,10.7,0,1,0,1,1,'Legashi Slayer: Unsullied Owl Statuette (Wowhead live 66/614 kills)');
