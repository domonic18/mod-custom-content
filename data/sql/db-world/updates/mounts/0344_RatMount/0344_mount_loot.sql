-- ============================================================
-- mod-custom-content: 坐骑掉落：骑乘巨鼠
-- Resource ID: 0344
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 138387;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 138387;
DELETE FROM `item_loot_template` WHERE `Item` = 138387;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (4842, 138387, 0, 1.0, 0, 1, 0, 1, 1);
