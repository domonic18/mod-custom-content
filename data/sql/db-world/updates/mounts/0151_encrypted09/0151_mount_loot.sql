-- ============================================================
-- mod-custom-content: 坐骑掉落：狡狐魔使
-- Resource ID: 0151
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166775;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166775;
DELETE FROM `item_loot_template` WHERE `Item` = 166775;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (22930, 166775, 0, 2.0, 0, 1, 0, 1, 1);
