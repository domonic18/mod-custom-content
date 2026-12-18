-- ============================================================
-- mod-custom-content: 坐骑掉落：荧光法力鳐
-- Resource ID: 0377
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 152840;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 152840;
DELETE FROM `item_loot_template` WHERE `Item` = 152840;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20184, 152840, 0, 2.0, 0, 1, 0, 1, 1);
