-- ============================================================
-- mod-custom-content: 坐骑掉落：勇猛的战车
-- Resource ID: 0431
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 140354;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 140354;
DELETE FROM `item_loot_template` WHERE `Item` = 140354;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31386, 140354, 0, 1.0, 0, 1, 0, 1, 1);
