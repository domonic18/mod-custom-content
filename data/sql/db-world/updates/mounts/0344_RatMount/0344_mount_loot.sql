-- ============================================================
-- mod-custom-content: 坐骑掉落：骑乘巨鼠
-- Resource ID: 0344
-- Job: mount_0344
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 4842 AND `Item` = 138387;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (4842, 138387, 0, 1.0, 0, 1, 0, 1, 1);
