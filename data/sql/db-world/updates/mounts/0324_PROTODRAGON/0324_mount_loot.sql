-- ============================================================
-- mod-custom-content: 坐骑掉落：迦拉卡斯的子嗣
-- Resource ID: 0324
-- Job: mount_0324
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 17842 AND `Item` = 104208;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (17842, 104208, 0, 3.0, 0, 1, 0, 1, 1);
