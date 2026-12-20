-- ============================================================
-- mod-custom-content: 坐骑掉落：丝柔烁光蛾
-- Resource ID: 0281
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 180748;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 180748;
DELETE FROM `item_loot_template` WHERE `Item` = 180748;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38436, 180748, 0, 4.0, 0, 1, 0, 1, 1);
