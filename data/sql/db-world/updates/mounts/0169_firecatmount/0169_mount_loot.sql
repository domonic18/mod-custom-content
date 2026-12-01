-- ============================================================
-- mod-custom-content: 坐骑掉落：原始火刃豹
-- Resource ID: 0169
-- Job: mount_0169
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 23574 AND `Item` = 143631;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (23574, 143631, 0, 3.0, 0, 1, 0, 1, 1);
