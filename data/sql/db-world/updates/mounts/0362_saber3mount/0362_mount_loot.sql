-- ============================================================
-- mod-custom-content: 坐骑掉落：女祭司的月刃豹
-- Resource ID: 0362
-- Job: mount_0362
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 22947 AND `Item` = 166463;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (22947, 166463, 0, 3.0, 0, 1, 0, 1, 1);
