-- ============================================================
-- mod-custom-content: 坐骑掉落：林地污染者
-- Resource ID: 0011
-- Job: mount_0011
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 639 AND `Item` = 91008;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (639, 91008, 0, 1.0, 0, 1, 0, 1, 1);
