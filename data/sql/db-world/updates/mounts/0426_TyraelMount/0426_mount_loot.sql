-- ============================================================
-- mod-custom-content: 坐骑掉落：泰瑞尔的天使战马
-- Resource ID: 0426
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 76755;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 76755;
DELETE FROM `item_loot_template` WHERE `Item` = 76755;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39944, 76755, 0, 4.0, 0, 1, 0, 1, 1);
