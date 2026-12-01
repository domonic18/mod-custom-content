-- ============================================================
-- mod-custom-content: 坐骑掉落：红虫
-- Resource ID: 0017
-- Job: mount_0017
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 15370 AND `Item` = 91014;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15370, 91014, 0, 3.5, 0, 1, 0, 1, 1);
