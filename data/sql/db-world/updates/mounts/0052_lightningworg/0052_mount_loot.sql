-- ============================================================
-- mod-custom-content: 坐骑掉落：雷电狼
-- Resource ID: 0052
-- Job: mount_0052
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 9019 AND `Item` = 91049;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (9019, 91049, 0, 1.0, 0, 1, 0, 1, 1);
