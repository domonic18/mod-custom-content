-- ============================================================
-- mod-custom-content: 坐骑掉落：安托兰阴暗恶犬
-- Resource ID: 0164
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 152815;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 152815;
DELETE FROM `item_loot_template` WHERE `Item` = 152815;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (36538, 152815, 0, 4.0, 0, 1, 0, 1, 1);
