-- ============================================================
-- mod-custom-content: 坐骑掉落：日光峰林飞鹰
-- Resource ID: 0403
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 116771;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 116771;
DELETE FROM `item_loot_template` WHERE `Item` = 116771;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39166, 116771, 0, 4.0, 0, 1, 0, 1, 1);
