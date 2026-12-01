-- ============================================================
-- mod-custom-content: 坐骑掉落：巨型黑色龙龟
-- Resource ID: 0132
-- Job: mount_0132
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 21214 AND `Item` = 87802;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21214, 87802, 0, 3.0, 0, 1, 0, 1, 1);
