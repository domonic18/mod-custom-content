-- ============================================================
-- mod-custom-content: 坐骑掉落：大法师的棱光飞碟
-- Resource ID: 0257
-- Job: mount_0257
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 21212 AND `Item` = 91057;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21212, 91057, 0, 2.0, 0, 1, 0, 1, 1);
