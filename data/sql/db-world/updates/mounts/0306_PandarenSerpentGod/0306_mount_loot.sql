-- ============================================================
-- mod-custom-content: 坐骑掉落：玉蕾，青龙之女
-- Resource ID: 0306
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 87775;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 87775;
DELETE FROM `item_loot_template` WHERE `Item` = 87775;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31561, 87775, 0, 1.0, 0, 1, 0, 1, 1);
