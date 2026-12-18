-- ============================================================
-- mod-custom-content: 坐骑掉落：墓穴猎手
-- Resource ID: 0009
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91006;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91006;
DELETE FROM `item_loot_template` WHERE `Item` = 91006;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (5709, 91006, 0, 1.0, 0, 1, 0, 1, 1);
