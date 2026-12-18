-- ============================================================
-- mod-custom-content: 坐骑掉落：虚空领主的硫磺愤怒战马
-- Resource ID: 0450
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 143637;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 143637;
DELETE FROM `item_loot_template` WHERE `Item` = 143637;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21764, 143637, 0, 2.0, 0, 1, 0, 1, 1);
