-- ============================================================
-- mod-custom-content: 坐骑掉落：帝王骑乘仙鹤
-- Resource ID: 0096
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 87783;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 87783;
DELETE FROM `item_loot_template` WHERE `Item` = 87783;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (24664, 87783, 0, 2.0, 0, 1, 0, 1, 1);
