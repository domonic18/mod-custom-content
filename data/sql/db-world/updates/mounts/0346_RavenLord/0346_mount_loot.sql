-- ============================================================
-- mod-custom-content: 坐骑掉落：恐惧渡鸦
-- Resource ID: 0346
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 109013;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 109013;
DELETE FROM `item_loot_template` WHERE `Item` = 109013;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38267, 109013, 0, 4.0, 0, 1, 0, 1, 1);
