-- ============================================================
-- mod-custom-content: 坐骑掉落：鬼灵座狼
-- Resource ID: 0347
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 64999;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 64999;
DELETE FROM `item_loot_template` WHERE `Item` = 64999;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31673, 64999, 0, 1.0, 0, 1, 0, 1, 1);
