-- ============================================================
-- mod-custom-content: 坐骑掉落：铁箍鬼灵战马
-- Resource ID: 0398
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 129922;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 129922;
DELETE FROM `item_loot_template` WHERE `Item` = 129922;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (16097, 129922, 0, 1.0, 0, 1, 0, 1, 1);
