-- The Rethban Gauntlet 1699 (Redridge): taking the quest gave no drunk debuff (Discord 12-18, Mansen). Yorus Barleybrew 6166's
-- quest-start script (converted from VMaNGOS quest_start_scripts 1699) cast Barleybrew Scalder 8554 on himself; the spell is an
-- aura on its target that keeps triggering 8553, so the player never got it. It now goes on the player who took the quest.
-- Safe to run again.
UPDATE `smart_scripts` SET `target_type`=7, `target_param1`=0 WHERE `entryorguid`=950000139 AND `source_type`=9 AND `id`=0 AND `action_type`=11 AND `action_param1`=8554;
