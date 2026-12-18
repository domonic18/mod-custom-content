-- ============================================================
-- mod-custom-content: 坐骑掉落：勇气灵豹
-- Resource ID: 0021
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91018;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91018;
DELETE FROM `item_loot_template` WHERE `Item` = 91018;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (4275, 91018, 0, 1.0, 0, 1, 0, 1, 1);
