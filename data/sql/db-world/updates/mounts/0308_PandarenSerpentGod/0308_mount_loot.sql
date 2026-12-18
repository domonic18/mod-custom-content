-- ============================================================
-- mod-custom-content: 坐骑掉落：神圣金色云端翔龙
-- Resource ID: 0308
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 87774;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 87774;
DELETE FROM `item_loot_template` WHERE `Item` = 87774;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (25038, 87774, 0, 3.0, 0, 1, 0, 1, 1);
