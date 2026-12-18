-- ============================================================
-- mod-custom-content: 坐骑掉落：地精三轮摩托涡轮增压型
-- Resource ID: 0205
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91200;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91200;
DELETE FROM `item_loot_template` WHERE `Item` = 91200;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (13602, 91200, 0, 2.0, 0, 1, 0, 1, 1);
