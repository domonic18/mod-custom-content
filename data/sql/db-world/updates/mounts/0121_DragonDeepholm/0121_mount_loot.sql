-- ============================================================
-- mod-custom-content: 坐骑掉落：磷光石幼龙
-- Resource ID: 0121
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 63042;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 63042;
DELETE FROM `item_loot_template` WHERE `Item` = 63042;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20531, 63042, 0, 2.0, 0, 1, 0, 1, 1);
