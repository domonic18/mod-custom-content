-- ============================================================
-- mod-custom-content: 坐骑掉落：树栖巨口蟾
-- Resource ID: 0416
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 182650;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 182650;
DELETE FROM `item_loot_template` WHERE `Item` = 182650;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (4829, 182650, 0, 1.0, 0, 1, 0, 1, 1);
