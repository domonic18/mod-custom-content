-- ============================================================
-- mod-custom-content: 坐骑掉落：战斗加尔贡弗雷德尼克
-- Resource ID: 0104
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 180948;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 180948;
DELETE FROM `item_loot_template` WHERE `Item` = 180948;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (18680, 180948, 0, 0.5, 0, 1, 0, 1, 1);
