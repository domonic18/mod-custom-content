-- ============================================================
-- mod-custom-content: 坐骑掉落：机轮车W型
-- Resource ID: 0269
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 168329;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 168329;
DELETE FROM `item_loot_template` WHERE `Item` = 168329;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15989, 168329, 0, 2.0, 0, 1, 0, 1, 1);
