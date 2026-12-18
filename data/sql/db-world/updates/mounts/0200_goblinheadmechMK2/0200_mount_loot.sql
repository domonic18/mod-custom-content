-- ============================================================
-- mod-custom-content: 坐骑掉落：机甲大亨MK2型
-- Resource ID: 0200
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 161134;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 161134;
DELETE FROM `item_loot_template` WHERE `Item` = 161134;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (19516, 161134, 0, 3.0, 0, 1, 0, 1, 1);
