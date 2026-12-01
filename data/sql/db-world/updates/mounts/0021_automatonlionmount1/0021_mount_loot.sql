-- ============================================================
-- mod-custom-content: 坐骑掉落：勇气灵豹
-- Resource ID: 0021
-- Job: mount_0021
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 4275 AND `Item` = 91018;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (4275, 91018, 0, 1.0, 0, 1, 0, 1, 1);
