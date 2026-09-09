-- ============================================================
-- mod-custom-content: 坐骑掉落：黑色骑乘山羊
-- Mount ID: 0198
-- Job: mount_0198
-- Date: 2026-09-08
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 7800 AND `Item` = 89391;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (7800, 89391, 0, 1.0, 0, 1, 0, 1, 1);
