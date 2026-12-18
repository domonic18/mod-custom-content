-- ============================================================
-- mod-custom-content: 坐骑掉落：红色筋斗云
-- Resource ID: 0095
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 89363;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 89363;
DELETE FROM `item_loot_template` WHERE `Item` = 89363;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21537, 89363, 0, 2.0, 0, 1, 0, 1, 1);
