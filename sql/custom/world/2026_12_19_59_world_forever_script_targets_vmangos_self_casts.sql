-- Witch Doctor Jin'Zil (3995), Jin'Zil's Forest Magic 1058 (Discord 12-20): on turn-in his curse (6584) and Death Touch (5) hit the
-- player and the bots around him and killed them, instead of the three caged Prisoners of Jin'Zil (4072).
-- Cause: VMaNGOS script rows that pick a creature (target type 8/9) AND carry data_flags 0x4 "target self" (with or without the
-- swap flags) mean "that creature, on itself". The 2026_09_28_15 port read them as "the script owner on the player". A sweep of
-- every such VMaNGOS row (world dump 14 June 2021) found the same mistake in four more lists; all are put right here:
--   950000092 quest_end_scripts 1058 Jin'Zil      : curse and Death Touch now on each prisoner (guids 20032292-94), as VMaNGOS
--   950001302 generic_scripts 1491001 Exzhal       : Quiet Suicide (3617) is cast by the doomed creature 14912 on itself, not by
--                                                    Exzhal on the player (it killed the player too)
--   950000221 quest_end_scripts 4505 Winna Hazzard : the Corrupted Saber Visual, the change into the Corrupted Kitten (10657) and
--                                                    the 30 s despawn are the kitten's (20039704); Winna turned into it herself
--   950000132 quest_end_scripts 1482 Maurin        : Twin Teleport Visual (26638) is the summoned Jugkar Grim'rod's Image's (5773)
--   950000199 quest_start_scripts 3382 Vanessa     : the crew members (9 guids) fight-emote and turn escortee, not Vanessa 9 times
-- (8277/8278, the same pattern, were already fixed in 2026_12_19_69.) Each row is guarded on its old values. Safe to run again.
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20032292, `target_param2`=4072 WHERE `entryorguid`=950000092 AND `source_type`=9 AND `id`=6 AND `action_type`=86 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20032293, `target_param2`=4072 WHERE `entryorguid`=950000092 AND `source_type`=9 AND `id`=7 AND `action_type`=86 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20032294, `target_param2`=4072 WHERE `entryorguid`=950000092 AND `source_type`=9 AND `id`=8 AND `action_type`=86 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20032292, `target_param2`=4072 WHERE `entryorguid`=950000092 AND `source_type`=9 AND `id`=10 AND `action_type`=86 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20032293, `target_param2`=4072 WHERE `entryorguid`=950000092 AND `source_type`=9 AND `id`=11 AND `action_type`=86 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20032294, `target_param2`=4072 WHERE `entryorguid`=950000092 AND `source_type`=9 AND `id`=12 AND `action_type`=86 AND `target_type`=7;
UPDATE `smart_scripts` SET `action_param3`=10, `action_param4`=20002368, `action_param5`=14912, `target_type`=10, `target_param1`=20002368, `target_param2`=14912 WHERE `entryorguid`=950001302 AND `source_type`=9 AND `id`=53 AND `action_type`=86 AND `action_param1`=3617 AND `target_type`=7;
UPDATE `smart_scripts` SET `action_param3`=10, `action_param4`=20039704, `action_param5`=10658, `target_type`=10, `target_param1`=20039704, `target_param2`=10658 WHERE `entryorguid`=950000221 AND `source_type`=9 AND `id`=4 AND `action_type`=86 AND `action_param1`=16510 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20039704, `target_param2`=0 WHERE `entryorguid`=950000221 AND `source_type`=9 AND `id`=5 AND `action_type`=41 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20039704, `target_param2`=0 WHERE `entryorguid`=950000221 AND `source_type`=9 AND `id`=6 AND `action_type`=36 AND `action_param1`=10657 AND `target_type`=1;
UPDATE `smart_scripts` SET `action_param3`=19, `action_param4`=5773, `action_param5`=20, `target_type`=19, `target_param1`=5773, `target_param2`=20 WHERE `entryorguid`=950000132 AND `source_type`=9 AND `id`=5 AND `action_type`=86 AND `action_param1`=26638 AND `target_type`=7;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035906, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=2 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035906, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=11 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035900, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=3 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035900, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=12 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035890, `target_param2`=8381 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=4 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035890, `target_param2`=8381 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=13 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035884, `target_param2`=8378 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=5 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035884, `target_param2`=8378 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=14 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035891, `target_param2`=8382 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=6 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035891, `target_param2`=8382 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=15 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035904, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=7 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035904, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=16 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035903, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=8 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035903, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=17 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035899, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=9 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035899, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=18 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035905, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=10 AND `action_type`=5 AND `action_param1`=27 AND `target_type`=1;
UPDATE `smart_scripts` SET `target_type`=10, `target_param1`=20035905, `target_param2`=8386 WHERE `entryorguid`=950000199 AND `source_type`=9 AND `id`=19 AND `action_type`=2 AND `action_param1`=250 AND `target_type`=1;
