-- ============================================================
-- mod-custom-content: 坐骑掉落：鬼灵战马
-- Resource ID: 0348
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 64998;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 64998;
DELETE FROM `item_loot_template` WHERE `Item` = 64998;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11486, 64998, 0, 1.0, 0, 1, 0, 1, 1);
