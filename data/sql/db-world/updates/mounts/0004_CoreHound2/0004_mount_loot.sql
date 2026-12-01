-- ============================================================
-- mod-custom-content: 坐骑掉落：熔火恶犬
-- Resource ID: 0004
-- Job: mount_0004
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 11982 AND `Item` = 91001;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11982, 91001, 0, 3.5, 0, 1, 0, 1, 1);
