-- ============================================================
-- mod-custom-content: 坐骑掉落：金色骑乘牦牛
-- Mount ID: 0351
-- Job: mount_0351
-- Date: 2026-09-08
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 11501 AND `Item` = 87789;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11501, 87789, 0, 1.0, 0, 1, 0, 1, 1);
