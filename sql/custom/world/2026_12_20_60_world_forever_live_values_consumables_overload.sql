-- Vanilla classic_spell_value rows that hide live values (they win over the client and hotfix amounts below spell id 1000000):
-- 1. Forever live hotfix of 1 Dec 2026 (push 114504) raised bandages, healing potions, healing draughts, Rejuvenation and Wildvine
--    Potions and conjured/vendor drinks by 25%; the vanilla rows kept them at the old amounts (Heavy Runecloth Bandage 250 a tick,
--    live 313; Major Healing Potion 1400, live 1750). Same rule as 2026_12_09_10: live wins.
-- 2. Drain Life rank 4 (7651) kept a vanilla 41 a tick over live's 34 (push 114738 set every rank).
-- 3. The Lightning Overload copies 408439-408484 carried the full vanilla Lightning Bolt / Chain Lightning amounts from the spell
--    twins (2026_10_11_06), while the bolts themselves use the 1.60 amounts: the "half damage" overload hit harder than its bolt
--    (rank 10: 443 against 353). Without the rows they use their own 1.60 amounts, half of the bolt's, as on live.
-- Safe to run again.
DELETE FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN (
(430,0),(431,0),(432,0),(439,0),(440,0),(441,0),(746,0),(1133,0),(1135,0),(1137,0),(1159,0),(2024,0),(2370,1),(3267,0),(3268,0),
(4042,0),(7926,0),(7927,0),(10250,0),(10838,0),(10839,0),(11387,0),(11387,1),(17534,0),(18608,0),(18610,0),(21393,0),(21394,0),
(22729,1),(22734,0),(23567,0),(23568,0),(23569,0),(23696,0),(24412,0),(24413,0),(24414,0),(29007,0),(29039,0),(30020,0),
(7651,0),
(408439,0),(408440,0),(408441,0),(408442,0),(408443,0),(408472,0),(408473,0),(408474,0),(408475,0),(408477,0),
(408479,0),(408481,0),(408482,0),(408484,0));
