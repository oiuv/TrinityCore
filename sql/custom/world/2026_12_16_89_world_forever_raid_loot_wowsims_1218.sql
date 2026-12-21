-- Raid boss drops from wowsims/forever c0ee17347 (18 Dec, tools/database/overrides/raid_boss_drops.go, MIT, credit in NOTICE.md).
-- Darlissa 259906: all ten wowsims items (278556, 278670, 278916, 278964-278969, 279498) were already on her list 48181819 as best
-- guesses (world 2026_12_14_89); her list now matches wowsims exactly, so only the comments change. 280212 Band of Fallen Ambition
-- now has a real source (Valdrus Blackthorne, world 2026_12_18_82), so it leaves the best-guess Umbrinoth list 48181822, which keeps
-- 11 items and 2 drops per kill. Safe to run again.
UPDATE `reference_loot_template` SET `Comment`=REPLACE(`Comment`,'Torment of the Sayaad (Ravus and Darlissa): ','Darlissa: ') WHERE `Entry`=48181819 AND `ItemType`=0 AND `Item` IN (278556,278670,278965,278966,278967,278968,278969,279498);
UPDATE `reference_loot_template` SET `Comment`=REPLACE(`Comment`,'(BEST GUESS)','(wowsims)') WHERE `Entry`=48181819 AND `ItemType`=0 AND `Item` IN (278556,278670,278965,278966,278967,278968,278969,279498);
DELETE FROM `reference_loot_template` WHERE `Entry`=48181822 AND `ItemType`=0 AND `Item`=280212;
