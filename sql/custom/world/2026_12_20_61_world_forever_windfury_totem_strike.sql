-- Windfury Totem's strike (8516, 10608, 10610) gives rage like a white hit of its damage (WoW Forever hotfix of 17 Nov 2026):
-- classic_spell_sha_windfury_totem_attack. Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_sha_windfury_totem_attack';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(8516, 'classic_spell_sha_windfury_totem_attack'),
(10608, 'classic_spell_sha_windfury_totem_attack'),
(10610, 'classic_spell_sha_windfury_totem_attack');
