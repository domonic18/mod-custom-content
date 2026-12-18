-- ============================================================
-- mod-custom-content: 坐骑掉落：夜之子魔刃豹
-- Resource ID: 0288
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 156487;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 156487;
DELETE FROM `item_loot_template` WHERE `Item` = 156487;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39945, 156487, 0, 5.0, 0, 1, 0, 1, 1);
