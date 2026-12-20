-- ============================================================
-- mod-custom-content: 坐骑掉落：深红原始恐角龙
-- Resource ID: 0423
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 95565;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 95565;
DELETE FROM `item_loot_template` WHERE `Item` = 95565;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38586, 95565, 0, 4.0, 0, 1, 0, 1, 1);
