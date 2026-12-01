-- ============================================================
-- mod-custom-content: 坐骑掉落：装甲铁牙践踏者
-- Resource ID: 0046
-- Job: mount_0046
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 15275 AND `Item` = 91043;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15275, 91043, 0, 3.5, 0, 1, 0, 1, 1);
