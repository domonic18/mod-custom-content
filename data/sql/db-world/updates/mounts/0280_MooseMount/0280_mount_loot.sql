-- ============================================================
-- mod-custom-content: 坐骑掉落：林地守卫者
-- Resource ID: 0280
-- Job: mount_0280
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 21582 AND `Item` = 128422;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21582, 128422, 0, 2.0, 0, 1, 0, 1, 1);
