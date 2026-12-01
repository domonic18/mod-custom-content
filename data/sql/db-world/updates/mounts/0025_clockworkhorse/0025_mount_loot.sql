-- ============================================================
-- mod-custom-content: 坐骑掉落：战火梦魇兽
-- Resource ID: 0025
-- Job: mount_0025
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 11583 AND `Item` = 91022;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11583, 91022, 0, 3.5, 0, 1, 0, 1, 1);
