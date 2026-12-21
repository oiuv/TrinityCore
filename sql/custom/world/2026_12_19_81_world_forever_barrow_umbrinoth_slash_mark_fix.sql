-- Barrow Deeps, Umbrinoth (259913) fixes after the r62 dev check (14 of 15 checks). Live facts from wowsims/forever
-- docs/evidence/EV-0317-umbrinoth-tank-encounter.md (MIT, credit in NOTICE.md).
-- Mark of Doom 1295704: its splash 1295713 was cast by the marked player and hit Umbrinoth. Script
-- classic_aura_barrow_umbrinoth_mark_of_doom makes Umbrinoth cast it at the player's spot (BUILD).
-- Infernal Slash 1295687: live splits 10,048 damage between everyone in the cone (share damage, attribute 0x8), and each
-- player's stack bonus is +50% divided by the soak size. Script classic_spell_barrow_umbrinoth_infernal_slash scales the
-- stack bonus (BUILD). A solo soak is unchanged: +50% per stack, as live and as the r62 check saw. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1295687,1295704) AND `ScriptName` IN ('classic_spell_barrow_umbrinoth_infernal_slash','classic_aura_barrow_umbrinoth_mark_of_doom');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1295687,'classic_spell_barrow_umbrinoth_infernal_slash'),
(1295704,'classic_aura_barrow_umbrinoth_mark_of_doom');
DELETE FROM `spell_custom_attr` WHERE `entry`=1295687;
INSERT INTO `spell_custom_attr` (`entry`,`attributes`) VALUES (1295687,8);
