-- ============================================================
-- mod-custom-content: 坐骑掉落：烈焰蝎子
-- Resource ID: 0016
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91013;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91013;
DELETE FROM `item_loot_template` WHERE `Item` = 91013;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (12264, 91013, 0, 3.5, 0, 1, 0, 1, 1);
