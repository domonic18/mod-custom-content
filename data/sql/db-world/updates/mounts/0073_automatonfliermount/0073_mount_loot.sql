-- ============================================================
-- mod-custom-content: 坐骑掉落：高风暗鬃狮
-- Resource ID: 0073
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 183618;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 183618;
DELETE FROM `item_loot_template` WHERE `Item` = 183618;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (17225, 183618, 0, 3.0, 0, 1, 0, 1, 1);
