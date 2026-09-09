-- ============================================================
-- mod-custom-content: 坐骑掉落：烈焰蝎子
-- Mount ID: 0016
-- Job: mount_0016
-- Date: 2026-09-08
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 12264 AND `Item` = 91013;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (12264, 91013, 0, 3.5, 0, 1, 0, 1, 1);
