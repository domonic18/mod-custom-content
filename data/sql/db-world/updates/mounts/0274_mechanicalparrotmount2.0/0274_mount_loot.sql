-- ============================================================
-- mod-custom-content: 坐骑掉落：奇迹之翼2.0版
-- Resource ID: 0274
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 169162;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 169162;
DELETE FROM `item_loot_template` WHERE `Item` = 169162;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (33955, 169162, 0, 3.0, 0, 1, 0, 1, 1);
