-- ============================================================
-- mod-custom-content: 坐骑掉落：雄壮双足飞龙
-- Resource ID: 0147
-- Job: mount_0147
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 18607 AND `Item` = 93386;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (18607, 93386, 0, 2.0, 0, 1, 0, 1, 1);
