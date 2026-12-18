-- ============================================================
-- mod-custom-content: 坐骑掉落：火山石幼龙
-- Resource ID: 0120
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 62900;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 62900;
DELETE FROM `item_loot_template` WHERE `Item` = 62900;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20737, 62900, 0, 2.0, 0, 1, 0, 1, 1);
