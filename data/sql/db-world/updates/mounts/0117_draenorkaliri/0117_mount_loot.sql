-- ============================================================
-- mod-custom-content: 坐骑掉落：火焰卡利鸟
-- Resource ID: 0117
-- Job: mount_0117
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 23863 AND `Item` = 156563;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (23863, 156563, 0, 2.0, 0, 1, 0, 1, 1);
