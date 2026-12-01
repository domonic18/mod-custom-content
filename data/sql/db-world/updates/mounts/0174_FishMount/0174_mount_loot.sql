-- ============================================================
-- mod-custom-content: 坐骑掉落：深海喂食者
-- Resource ID: 0174
-- Job: mount_0174
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 21217 AND `Item` = 138811;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21217, 138811, 0, 3.0, 0, 1, 0, 1, 1);
