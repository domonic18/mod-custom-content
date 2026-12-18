-- ============================================================
-- mod-custom-content: 坐骑掉落：暴风城逐天战机
-- Resource ID: 0064
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 151618;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 151618;
DELETE FROM `item_loot_template` WHERE `Item` = 151618;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39167, 151618, 0, 4.0, 0, 1, 0, 1, 1);
