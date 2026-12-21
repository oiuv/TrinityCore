-- Temple of the Moon (Darnassus): two guards on the same spot all round the temple (Discord 12-18, theolz, screenshots).
-- Live has Temple Highguards 274757 there (our spawns 46120004-46120024 come from a live sniff, build 70938). The old Darnassus
-- Sentinels 4262 from the restore import (VerifiedBuild 0) were never removed, and 14 of them stand exactly inside a Highguard
-- (0.0 yards apart). Those 14 go; sentinels elsewhere in Darnassus stay. None of them has addon, formation, pool or event rows.
-- Safe to run again.
DELETE FROM `creature` WHERE `id`=4262 AND `guid` IN (20046829,20046835,20046837,20046839,20046840,20046845,20046846,20046847,
  20046848,20046849,20046855,20046880,20046882,20046884);
