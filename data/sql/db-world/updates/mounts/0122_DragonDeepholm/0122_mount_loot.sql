-- ============================================================
-- mod-custom-content: 坐骑掉落：琉璃石幼龙
-- Resource ID: 0122
-- Job: mount_0122
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 15689 AND `Item` = 63043;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15689, 63043, 0, 3.0, 0, 1, 0, 1, 1);
