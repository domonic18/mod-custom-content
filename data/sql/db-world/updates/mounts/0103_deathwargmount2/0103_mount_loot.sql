-- ============================================================
-- mod-custom-content: 坐骑掉落：欲望之战斗加尔贡
-- Resource ID: 0103
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 182209;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 182209;
DELETE FROM `item_loot_template` WHERE `Item` = 182209;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (36597, 182209, 0, 2.0, 0, 1, 0, 1, 1);
