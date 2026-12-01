-- ============================================================
-- mod-custom-content: 坐骑掉落：灰谷奇美拉
-- Resource ID: 0094
-- Job: mount_0094
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 20303 AND `Item` = 166432;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20303, 166432, 0, 2.0, 0, 1, 0, 1, 1);
