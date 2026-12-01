-- ============================================================
-- mod-custom-content: 坐骑掉落：梦光符文牡鹿
-- Resource ID: 0003
-- Job: mount_0003
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 1853 AND `Item` = 91000;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (1853, 91000, 0, 1.0, 0, 1, 0, 1, 1);
