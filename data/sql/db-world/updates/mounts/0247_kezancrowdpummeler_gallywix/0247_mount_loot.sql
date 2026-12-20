-- ============================================================
-- mod-custom-content: 坐骑掉落：加氏灭世机甲
-- Resource ID: 0247
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166518;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166518;
DELETE FROM `item_loot_template` WHERE `Item` = 166518;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39167, 166518, 0, 4.0, 0, 1, 0, 1, 1);
