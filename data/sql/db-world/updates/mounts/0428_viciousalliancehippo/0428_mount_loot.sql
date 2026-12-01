-- ============================================================
-- mod-custom-content: 坐骑掉落：勇猛的作战淡水兽
-- Resource ID: 0428
-- Job: mount_0428
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 19894 AND `Item` = 163123;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (19894, 163123, 0, 2.0, 0, 1, 0, 1, 1);
