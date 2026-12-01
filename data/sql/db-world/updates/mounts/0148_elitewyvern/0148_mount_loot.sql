-- ============================================================
-- mod-custom-content: 坐骑掉落：重装双足飞龙
-- Resource ID: 0148
-- Job: mount_0148
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 15688 AND `Item` = 93169;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15688, 93169, 0, 3.0, 0, 1, 0, 1, 1);
