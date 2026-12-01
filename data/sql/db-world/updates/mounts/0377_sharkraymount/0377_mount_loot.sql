-- ============================================================
-- mod-custom-content: 坐骑掉落：荧光法力鳐
-- Resource ID: 0377
-- Job: mount_0377
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 20184 AND `Item` = 152840;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20184, 152840, 0, 2.0, 0, 1, 0, 1, 1);
