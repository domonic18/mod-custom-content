-- ============================================================
-- mod-custom-content: 坐骑掉落：战缝黑暗犬
-- Resource ID: 0029
-- Job: mount_0029
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 15276 AND `Item` = 91026;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15276, 91026, 0, 3.5, 0, 1, 0, 1, 1);
