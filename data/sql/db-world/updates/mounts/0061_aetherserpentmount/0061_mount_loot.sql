-- ============================================================
-- mod-custom-content: 坐骑掉落：咒缚恒龙
-- Resource ID: 0061
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91056;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91056;
DELETE FROM `item_loot_template` WHERE `Item` = 91056;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (30540, 91056, 0, 1.0, 0, 1, 0, 1, 1);
