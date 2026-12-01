-- ============================================================
-- mod-custom-content: 坐骑掉落：先知小妖
-- Mount ID: 0010
-- Job: mount_0010
-- Date: 2026-09-01
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 179564 AND `Item` = 91007;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (179564, 91007, 0, 1.0, 0, 1, 0, 1, 1);
