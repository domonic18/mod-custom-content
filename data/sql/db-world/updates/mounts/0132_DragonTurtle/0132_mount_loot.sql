-- ============================================================
-- mod-custom-content: 坐骑掉落：巨型黑色龙龟
-- Resource ID: 0132
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 87802;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 87802;
DELETE FROM `item_loot_template` WHERE `Item` = 87802;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21214, 87802, 0, 3.0, 0, 1, 0, 1, 1);
