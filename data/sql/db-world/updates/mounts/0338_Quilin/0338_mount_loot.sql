-- ============================================================
-- mod-custom-content: 坐骑掉落：皇家魁麟
-- Resource ID: 0338
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 85870;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 85870;
DELETE FROM `item_loot_template` WHERE `Item` = 85870;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20657, 85870, 0, 2.0, 0, 1, 0, 1, 1);
