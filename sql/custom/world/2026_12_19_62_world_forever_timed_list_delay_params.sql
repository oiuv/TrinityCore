-- Timed action lists of fixq7-1219 (481980100-481980110, Afrasiabi's 950000270) and fixq9-1219 (481980111) had the delay in
-- event_param1 only. A timed list row needs a min/max pair (event_param2 >= event_param1), or the server skips the row at load
-- ("uses min/max params wrong"), so 35 rows (talks, the Rallying Cry casts, the 95198 credit) never ran. Max = min, as in the
-- other ported lists. Safe to run again.
UPDATE `smart_scripts` SET `event_param2` = `event_param1`
WHERE `source_type` = 9 AND (`entryorguid` BETWEEN 481980100 AND 481980111 OR `entryorguid` = 950000270)
  AND `event_param1` > 0 AND `event_param2` = 0;
