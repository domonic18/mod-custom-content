-- ============================================================
-- mod-custom-content: 坐骑掉落：红色装甲龙鹰
-- Resource ID: 0125
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 98104;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 98104;
DELETE FROM `item_loot_template` WHERE `Item` = 98104;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31368, 98104, 0, 1.0, 0, 1, 0, 1, 1);
