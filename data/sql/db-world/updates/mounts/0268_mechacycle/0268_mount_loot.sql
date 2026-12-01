-- ============================================================
-- mod-custom-content: 坐骑掉落：锈废漂移者
-- Resource ID: 0268
-- Job: mount_0268
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 18728 AND `Item` = 168370;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (18728, 168370, 0, 2.0, 0, 1, 0, 1, 1);
