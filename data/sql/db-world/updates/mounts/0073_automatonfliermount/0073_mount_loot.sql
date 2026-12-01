-- ============================================================
-- mod-custom-content: 坐骑掉落：高风暗鬃狮
-- Resource ID: 0073
-- Job: mount_0073
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 17225 AND `Item` = 183618;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (17225, 183618, 0, 3.0, 0, 1, 0, 1, 1);
