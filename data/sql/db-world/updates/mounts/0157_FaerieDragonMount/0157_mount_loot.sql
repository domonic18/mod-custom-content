-- ============================================================
-- mod-custom-content: 坐骑掉落：魔法灵龙
-- Resource ID: 0157
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 97989;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 97989;
DELETE FROM `item_loot_template` WHERE `Item` = 97989;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (17968, 97989, 0, 2.0, 0, 1, 0, 1, 1);
