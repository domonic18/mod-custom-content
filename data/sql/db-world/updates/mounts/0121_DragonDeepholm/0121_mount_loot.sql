-- ============================================================
-- mod-custom-content: 坐骑掉落：磷光石幼龙
-- Resource ID: 0121
-- Job: mount_0121
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 20531 AND `Item` = 63042;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20531, 63042, 0, 2.0, 0, 1, 0, 1, 1);
