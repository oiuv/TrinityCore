-- Classic 1.60 (WoW Forever): Blackmaw Hold, Withermaw's Flesh Maggots 268878 (follow-up to 2026_12_16_72).
-- A maggot dies of its own Dying Throes 1302787 (9 % of its health every 1 s, Spell.db2 aura 89). Out of combat our creatures
-- regenerate a third of their health every tick, so a maggot that lands with nobody fighting it healed the damage back and never
-- died: on dev 1218 they piled up next to Withermaw (16 alive after he was dead). EG Link (Efficient Games, CC BY 4.0) has
-- about 240 maggot deaths a run on live. The maggot does not regenerate health, so Dying Throes runs its course. Safe to run again.
UPDATE `creature_template` SET `RegenHealth` = 0 WHERE `entry` = 268878;
