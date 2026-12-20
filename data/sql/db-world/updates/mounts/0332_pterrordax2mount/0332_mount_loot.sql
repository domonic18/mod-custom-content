-- ============================================================
-- mod-custom-content: 坐骑掉落：钴蓝翼手龙
-- Resource ID: 0332
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 161665;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 161665;
DELETE FROM `item_loot_template` WHERE `Item` = 161665;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (36597, 161665, 0, 3.0, 0, 1, 0, 1, 1);
