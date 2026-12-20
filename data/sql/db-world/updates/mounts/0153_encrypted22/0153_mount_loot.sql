-- ============================================================
-- mod-custom-content: 坐骑掉落：大理石雷霆之翼
-- Resource ID: 0153
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 207963;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 207963;
DELETE FROM `item_loot_template` WHERE `Item` = 207963;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38297, 207963, 0, 4.0, 0, 1, 0, 1, 1);
