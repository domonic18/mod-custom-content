-- ============================================================
-- mod-custom-content: 坐骑掉落：暗月飞船
-- Resource ID: 0465
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 153485;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 153485;
DELETE FROM `item_loot_template` WHERE `Item` = 153485;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39166, 153485, 0, 3.0, 0, 1, 0, 1, 1);
