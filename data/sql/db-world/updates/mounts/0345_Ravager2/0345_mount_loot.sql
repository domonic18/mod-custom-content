-- ============================================================
-- mod-custom-content: 坐骑掉落：狞笑掠夺者
-- Resource ID: 0345
-- Job: mount_0345
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 21601 AND `Item` = 112327;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21601, 112327, 0, 2.0, 0, 1, 0, 1, 1);
