-- ============================================================
-- mod-custom-content: 坐骑掉落：希尔维安神游者
-- Resource ID: 0150
-- Job: mount_0150
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 24892 AND `Item` = 166776;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (24892, 166776, 0, 2.0, 0, 1, 0, 1, 1);
