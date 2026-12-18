-- ============================================================
-- mod-custom-content: 坐骑掉落：幽影镰角虫
-- Resource ID: 0112
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 183053;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 183053;
DELETE FROM `item_loot_template` WHERE `Item` = 183053;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11518, 183053, 0, 1.0, 0, 1, 0, 1, 1);
