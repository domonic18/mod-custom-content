-- ============================================================
-- mod-custom-content: 坐骑掉落：沙石幼龙
-- Resource ID: 0123
-- Job: mount_0123
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 25315 AND `Item` = 65891;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (25315, 65891, 0, 2.0, 0, 1, 0, 1, 1);
