-- ============================================================
-- mod-custom-content: 坐骑掉落：阿坎迪安战龟
-- Resource ID: 0425
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166465;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166465;
DELETE FROM `item_loot_template` WHERE `Item` = 166465;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (3654, 166465, 0, 1.0, 0, 1, 0, 1, 1);
