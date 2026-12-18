-- ============================================================
-- mod-custom-content: 坐骑掉落：黑色骑乘山羊
-- Resource ID: 0198
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 89391;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 89391;
DELETE FROM `item_loot_template` WHERE `Item` = 89391;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (7800, 89391, 0, 1.0, 0, 1, 0, 1, 1);
