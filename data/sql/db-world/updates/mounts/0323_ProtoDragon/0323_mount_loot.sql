-- ============================================================
-- mod-custom-content: 坐骑掉落：地狱咆哮战龙
-- Resource ID: 0323
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91319;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91319;
DELETE FROM `item_loot_template` WHERE `Item` = 91319;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38585, 91319, 0, 3.0, 0, 1, 0, 1, 1);
