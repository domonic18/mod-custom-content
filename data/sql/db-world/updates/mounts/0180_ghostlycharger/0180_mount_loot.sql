-- ============================================================
-- mod-custom-content: 坐骑掉落：幽灵军马
-- Resource ID: 0180
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 93671;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 93671;
DELETE FROM `item_loot_template` WHERE `Item` = 93671;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (36938, 93671, 0, 1.0, 0, 1, 0, 1, 1);
