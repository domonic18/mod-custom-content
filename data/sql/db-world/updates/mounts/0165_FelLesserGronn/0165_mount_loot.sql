-- ============================================================
-- mod-custom-content: 坐骑掉落：踏血小戈隆
-- Resource ID: 0165
-- Job: mount_0165
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 19044 AND `Item` = 116383;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (19044, 116383, 0, 3.0, 0, 1, 0, 1, 1);
