-- Officer Areyn (12805, Stormwind, outside the Champions' Hall) and Sergeant Ba'sha (12799, Orgrimmar) are no vendors on live:
-- they have no title and sell nothing. Here they were still the vanilla Accessories Quartermasters with 54 items each.
-- Source: the live client's creature cache (build 1.60.1.71542) has Officer Areyn without a title, while Lieutenant Karter next
--   to her has "Mount Vendor"; seen on live, she has no vendor option. Wowhead Forever lists both NPCs without a title and
--   without a Sells tab.
-- Their gossip menus only held the vendor option and are used by nobody else. Safe to run twice.
UPDATE `creature_template` SET `subname`=NULL,`npcflag`=0 WHERE `entry` IN (12805,12799);
UPDATE `creature_template_locale` SET `Title`=NULL WHERE `entry` IN (12805,12799);
DELETE FROM `npc_vendor` WHERE `entry` IN (12805,12799);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (12805,12799);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (91012805,91012799);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (91012805,91012799);
