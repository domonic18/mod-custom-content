-- ============================================================
-- mod-custom-content: 坐骑掉落：赤壳三叶虫
-- Resource ID: 0424
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166464;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166464;
DELETE FROM `item_loot_template` WHERE `Item` = 166464;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15509, 166464, 0, 3.0, 0, 1, 0, 1, 1);
