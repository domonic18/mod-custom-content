-- ============================================================
-- mod-custom-content: 坐骑掉落：琉璃石幼龙
-- Resource ID: 0122
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 63043;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 63043;
DELETE FROM `item_loot_template` WHERE `Item` = 63043;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15689, 63043, 0, 3.0, 0, 1, 0, 1, 1);
