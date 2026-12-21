-- WoW Forever: 95273 Water of Hyjal r2 (after 2026_12_20_12). The dev test showed two Murkborn Elementals 265026 already stand
-- in Deadwood Den (920012056/57, 2026_11_21_90), so a summoned one proved nothing, and players do meet them there live: Questie's
-- Forever traces see Murkborn Elementals at ten spots around the den. So they stay, and the item does what its objective says
-- ("Secrets of the depths discovered", counted as 265026): using it at the Deadwood Shallows sends event 104020, which now gives
-- that credit to the player and group (like the [DNT] credit events of other Forever quests) instead of calling up an elemental.
-- Killing an elemental also counts, as for any monster objective. The mountain-top spawn removed by 2026_12_20_12 stays removed.
-- INFERRED: credit on the item use (the event has no live script record). Safe to run again.
DELETE FROM `event_scripts` WHERE `id` = 104020;
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`, `Comment`) VALUES
(104020, 0, 8, 265026, 1, 0, 0, 0, 0, 0, '95273: item used at the Deadwood Shallows - secrets of the depths discovered (credit 265026, group)');
