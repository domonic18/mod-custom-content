-- ============================================================
-- mod-custom-content: 坐骑掉落：蜜背收割者
-- Resource ID: 0079
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 170069;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 170069;
DELETE FROM `item_loot_template` WHERE `Item` = 170069;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (18831, 170069, 0, 3.0, 0, 1, 0, 1, 1);
