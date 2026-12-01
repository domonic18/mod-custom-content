-- ============================================================
-- mod-custom-content: 坐骑掉落：腐化恐翼鸦
-- Resource ID: 0141
-- Job: mount_0141
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 22917 AND `Item` = 123974;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (22917, 123974, 0, 2.0, 0, 1, 0, 1, 1);
