-- ============================================================
-- mod-custom-content: 坐骑掉落：战火梦魇兽
-- Resource ID: 0025
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91022;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91022;
DELETE FROM `item_loot_template` WHERE `Item` = 91022;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11583, 91022, 0, 3.5, 0, 1, 0, 1, 1);
