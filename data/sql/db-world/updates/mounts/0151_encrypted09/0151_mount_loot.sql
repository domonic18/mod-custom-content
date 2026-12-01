-- ============================================================
-- mod-custom-content: 坐骑掉落：狡狐魔使
-- Resource ID: 0151
-- Job: mount_0151
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 22930 AND `Item` = 166775;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (22930, 166775, 0, 2.0, 0, 1, 0, 1, 1);
