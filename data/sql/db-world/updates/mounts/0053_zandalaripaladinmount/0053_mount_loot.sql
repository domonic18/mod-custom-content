-- ============================================================
-- mod-custom-content: 坐骑掉落：角龙
-- Resource ID: 0053
-- Job: mount_0053
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 14834 AND `Item` = 91050;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (14834, 91050, 0, 3.5, 0, 1, 0, 1, 1);
