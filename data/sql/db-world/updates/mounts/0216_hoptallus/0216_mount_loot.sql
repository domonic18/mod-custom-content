-- ============================================================
-- mod-custom-content: 坐骑掉落：骑乘巨鼠
-- Resource ID: 0216
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 153593;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 153593;
DELETE FROM `item_loot_template` WHERE `Item` = 153593;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (1663, 153593, 0, 1.0, 0, 1, 0, 1, 1);
