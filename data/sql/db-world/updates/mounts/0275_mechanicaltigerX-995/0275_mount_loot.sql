-- ============================================================
-- mod-custom-content: 坐骑掉落：X-995型机械猫
-- Resource ID: 0275
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 167751;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 167751;
DELETE FROM `item_loot_template` WHERE `Item` = 167751;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31538, 167751, 0, 1.0, 0, 1, 0, 1, 1);
