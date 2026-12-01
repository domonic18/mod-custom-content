-- ============================================================
-- mod-custom-content: 坐骑掉落：拳手的健壮蜥蜴
-- Resource ID: 0014
-- Job: mount_0014
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 7273 AND `Item` = 91011;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (7273, 91011, 0, 1.0, 0, 1, 0, 1, 1);
