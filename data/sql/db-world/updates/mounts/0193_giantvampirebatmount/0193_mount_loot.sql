-- ============================================================
-- mod-custom-content: 坐骑掉落：嗜血恐翼蝠
-- Resource ID: 0193
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166469;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166469;
DELETE FROM `item_loot_template` WHERE `Item` = 166469;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38435, 166469, 0, 3.0, 0, 1, 0, 1, 1);
