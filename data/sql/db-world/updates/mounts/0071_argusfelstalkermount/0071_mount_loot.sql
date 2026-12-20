-- ============================================================
-- mod-custom-content: 坐骑掉落：酸液喷射者
-- Resource ID: 0071
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 152904;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 152904;
DELETE FROM `item_loot_template` WHERE `Item` = 152904;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31360, 152904, 0, 1.0, 0, 1, 0, 1, 1);
