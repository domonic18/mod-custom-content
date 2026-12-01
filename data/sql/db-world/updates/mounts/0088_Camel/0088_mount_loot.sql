-- ============================================================
-- mod-custom-content: 坐骑掉落：棕色骑乘骆驼
-- Resource ID: 0088
-- Job: mount_0088
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 7358 AND `Item` = 63044;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (7358, 63044, 0, 1.0, 0, 1, 0, 1, 1);
