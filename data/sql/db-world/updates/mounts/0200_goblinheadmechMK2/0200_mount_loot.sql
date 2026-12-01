-- ============================================================
-- mod-custom-content: 坐骑掉落：机甲大亨MK2型
-- Resource ID: 0200
-- Job: mount_0200
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 19516 AND `Item` = 161134;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (19516, 161134, 0, 3.0, 0, 1, 0, 1, 1);
