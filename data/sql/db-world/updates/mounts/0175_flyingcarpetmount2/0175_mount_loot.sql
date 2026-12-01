-- ============================================================
-- mod-custom-content: 坐骑掉落：织魔飞毯
-- Resource ID: 0175
-- Job: mount_0175
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 18805 AND `Item` = 143764;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (18805, 143764, 0, 3.0, 0, 1, 0, 1, 1);
