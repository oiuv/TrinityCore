-- Stepping Stones (79192) gave a Sturdy Lunchbox 1652 as well as the Old Toolbox 221498 (Discord 12-20: "live gives only the
-- toolbox"). The 2026_11_05_99 restore carried the Season of Discovery rewards (lunchbox, 1 Simple Wood, Flint and Tinder) and
-- added the toolbox on top. Live Forever (foreverdb.net quest 79192, checked 12-21) gives Flint and Tinder 4471, 3 Simple Wood
-- 4470 and the Old Toolbox 221498, plus a choice of Mining Pick 2901 or Farmer's Shovel 3334 (unchanged here).
-- The lunchbox goes and the wood goes up to 3. Guarded on the old values, so later live data wins. Safe to run again.
UPDATE `quest_template` SET
    `RewardItem1`=4471, `RewardAmount1`=1,
    `RewardItem2`=4470, `RewardAmount2`=3,
    `RewardItem3`=221498, `RewardAmount3`=1,
    `RewardItem4`=0, `RewardAmount4`=0
WHERE `ID`=79192 AND `RewardItem1`=1652 AND `RewardItem4`=221498;
