-- ============================================================
-- mod-custom-content: 坐骑掉落：先知的狂怒风暴
-- Resource ID: 0057
-- Job: mount_0057
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 11502 AND `Item` = 91054;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (11502, 91054, 0, 3.5, 0, 1, 0, 1, 1);
