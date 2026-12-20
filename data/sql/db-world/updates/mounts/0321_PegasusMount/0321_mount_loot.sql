-- ============================================================
-- mod-custom-content: 坐骑掉落：炉石天马
-- Resource ID: 0321
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 98618;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 98618;
DELETE FROM `item_loot_template` WHERE `Item` = 98618;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (30061, 98618, 0, 4.0, 0, 1, 0, 1, 1);
