-- ============================================================
-- mod-custom-content: 坐骑掉落：暗皮珠齿象
-- Resource ID: 0044
-- Job: mount_0044
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `Item` = 91041;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (10184, 91041, 0, 2.5, 0, 1, 0, 1, 1);
