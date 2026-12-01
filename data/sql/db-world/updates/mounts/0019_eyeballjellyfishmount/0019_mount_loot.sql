-- ============================================================
-- mod-custom-content: 坐骑掉落：尼奥罗萨全视者
-- Resource ID: 0019
-- Job: mount_0019
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 15727 AND `Item` = 91016;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15727, 91016, 0, 3.5, 0, 1, 0, 1, 1);
