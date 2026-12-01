-- ============================================================
-- mod-custom-content: 坐骑掉落：洛希恩徘徊者
-- Resource ID: 0007
-- Job: mount_0007
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Entry` = 9568 AND `Item` = 91004;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (9568, 91004, 0, 1.0, 0, 1, 0, 1, 1);
