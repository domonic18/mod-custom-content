-- ============================================================
-- mod-custom-content: 坐骑掉落：地精岩石挖掘机
-- Resource ID: 0008
-- Job: mount_0008
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 2748 AND `Item` = 91005;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (2748, 91005, 0, 1.0, 0, 1, 0, 1, 1);
