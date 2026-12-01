-- ============================================================
-- mod-custom-content: 坐骑掉落：鬼灵战马
-- Resource ID: 0348
-- Job: mount_0348
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 11486 AND `Item` = 64998;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11486, 64998, 0, 1.0, 0, 1, 0, 1, 1);
