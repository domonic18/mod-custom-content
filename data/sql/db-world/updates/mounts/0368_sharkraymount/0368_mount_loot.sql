-- ============================================================
-- mod-custom-content: 坐骑掉落：艾萨莉膨水鳐
-- Resource ID: 0368
-- Job: mount_0368
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 20633 AND `Item` = 167171;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20633, 167171, 0, 2.0, 0, 1, 0, 1, 1);
