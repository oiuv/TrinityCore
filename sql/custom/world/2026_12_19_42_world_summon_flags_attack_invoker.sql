-- Book of the Ancients (6027): the Serpent Statue summoned Lord Kragaru as a personal spawn of the statue itself,
-- so no player could ever see him. The rows still use the old layout where action_param5 = 1 meant "attack invoker";
-- in the current layout 1 is PersonalSpawn and attack invoker is 4. Same for the Ashtongue Mystic send event.
UPDATE `smart_scripts` SET `action_param5`=4 WHERE `entryorguid`=17767300 AND `source_type`=9 AND `id`=0 AND `action_type`=12 AND `action_param1`=12369 AND `action_param5`=1;
UPDATE `smart_scripts` SET `action_param5`=4 WHERE `entryorguid`=47548 AND `source_type`=3 AND `action_type`=12 AND `action_param5`=1;
