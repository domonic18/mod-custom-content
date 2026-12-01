-- ============================================================
-- mod-custom-content: 坐骑掉落：翡翠角鹰兽
-- Resource ID: 0145
-- Job: mount_0145
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 23577 AND `Item` = 106246;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (23577, 106246, 0, 3.0, 0, 1, 0, 1, 1);
