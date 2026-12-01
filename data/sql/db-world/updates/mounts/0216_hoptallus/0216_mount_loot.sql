-- ============================================================
-- mod-custom-content: 坐骑掉落：骑乘巨鼠
-- Resource ID: 0216
-- Job: mount_0216
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 1663 AND `Item` = 153593;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (1663, 153593, 0, 1.0, 0, 1, 0, 1, 1);
