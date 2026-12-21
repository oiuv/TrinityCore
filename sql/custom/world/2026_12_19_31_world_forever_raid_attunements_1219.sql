-- Raid attunements for Instance.IgnoreAttunement = 0 (the shipped "attunements ON" setting). The access_requirement rows for the
-- classic raids were all zeros, so turning attunements on changed nothing. Requirements follow 1.12 (VMaNGOS areatrigger
-- conditions, cMaNGOS areatrigger_teleport): Onyxia's Lair needs the Drakefire Amulet in the bags, Blackwing Lair needs
-- Blackhand's Command (Drakkisath's Brand), Naxxramas needs the hidden flag quest set by The Dread Citadel - Naxxramas.
-- Molten Core stays open (the window entrance only skips the walk). GMs and Instance.IgnoreAttunement = 1 skip all of this in
-- the core (Map::PlayerCannotEnter, Player::Satisfy). Classic raids use difficulty 9 (40 player).
DELETE FROM `access_requirement` WHERE (`mapId`,`difficulty`) IN ((249,9),(469,9),(533,9));
INSERT INTO `access_requirement` (`mapId`,`difficulty`,`level_min`,`level_max`,`item`,`item2`,`quest_done_A`,`quest_done_H`,`completed_achievement`,`quest_failed_text`,`comment`) VALUES
(249,9,0,0,16309,0,0,0,0,'You must have the Drakefire Amulet in your bags to enter Onyxia''s Lair.','Onyxia''s Lair (Entrance) - 40N'),
(469,9,0,0,0,0,7761,7761,0,'You must be attuned to Blackwing Lair to enter. Touch Drakkisath''s Brand in Upper Blackrock Spire.','Blackwing Lair (Entrance) - 40N'),
(533,9,0,0,0,0,9378,9378,0,'You must be attuned to Naxxramas to enter.','Naxxramas (Entrance) - 40N');

-- 9378 DND FLAG The Dread Citadel - Naxxramas is a server-side flag (1.12 QuestFlags 1024). With Flags 2 (completion event) the
-- quest complete effect only works while the quest is in the log, and it never is, so the flag could not be set.
UPDATE `quest_template` SET `Flags`=1024 WHERE `ID`=9378;

-- 28006 Arcane Cloaking (reward spell of 9121/9122/9123) casts the flag spell on the player.
DELETE FROM `spell_script_names` WHERE `spell_id`=28006 AND `ScriptName`='classic_spell_quest_arcane_cloaking';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(28006,'classic_spell_quest_arcane_cloaking');
