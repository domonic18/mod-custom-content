-- ============================================================
-- mod-custom-content: 坐骑掉落：月狼
-- Resource ID: 0031
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91028;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91028;
DELETE FROM `item_loot_template` WHERE `Item` = 91028;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15990, 91028, 0, 3.0, 0, 1, 0, 1, 1);
