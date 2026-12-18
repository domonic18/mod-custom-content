-- ============================================================
-- mod-custom-content: 坐骑掉落：斯克维里加全地形载具
-- Resource ID: 0232
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 153594;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 153594;
DELETE FROM `item_loot_template` WHERE `Item` = 153594;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (17711, 153594, 0, 2.0, 0, 1, 0, 1, 1);
