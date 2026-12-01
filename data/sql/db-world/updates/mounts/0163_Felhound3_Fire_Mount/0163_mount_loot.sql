-- ============================================================
-- mod-custom-content: 坐骑掉落：安托兰灼焦恶犬
-- Resource ID: 0163
-- Job: mount_0163
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 17257 AND `Item` = 152816;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (17257, 152816, 0, 3.0, 0, 1, 0, 1, 1);
