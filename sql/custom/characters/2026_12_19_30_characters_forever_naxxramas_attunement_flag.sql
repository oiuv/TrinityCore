-- Characters who handed in The Dread Citadel - Naxxramas (9121/9122/9123) before the attunement flag worked get the hidden flag
-- quest 9378 that the Naxxramas entrance checks.
INSERT IGNORE INTO `character_queststatus_rewarded` (`guid`,`quest`,`active`)
SELECT DISTINCT `guid`, 9378, 1 FROM `character_queststatus_rewarded` WHERE `quest` IN (9121,9122,9123);
