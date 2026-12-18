-- ============================================================
-- mod-custom-content: 坐骑掉落：黑马
-- Resource ID: 0013
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91010;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91010;
DELETE FROM `item_loot_template` WHERE `Item` = 91010;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (3977, 91010, 0, 1.0, 0, 1, 0, 1, 1);
