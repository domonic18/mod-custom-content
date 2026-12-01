-- ============================================================
-- mod-custom-content: 坐骑掉落：暗色凤凰
-- Resource ID: 0100
-- Job: mount_0100
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 19514 AND `Item` = 63125;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (19514, 63125, 0, 2.0, 0, 1, 0, 1, 1);
