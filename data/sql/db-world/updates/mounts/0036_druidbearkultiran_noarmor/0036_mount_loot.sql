-- ============================================================
-- mod-custom-content: 坐骑掉落：黄鬃熊
-- Resource ID: 0036
-- Job: mount_0036
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 12201 AND `Item` = 91033;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (12201, 91033, 0, 1.0, 0, 1, 0, 1, 1);
