-- ============================================================
-- mod-custom-content: 坐骑掉落：铁箍鬼灵战马
-- Resource ID: 0398
-- Job: mount_0398
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 16097 AND `Item` = 129922;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (16097, 129922, 0, 1.0, 0, 1, 0, 1, 1);
