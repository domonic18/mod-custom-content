-- ============================================================
-- mod-custom-content: 坐骑掉落：林地守卫者
-- Resource ID: 0280
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 128422;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 128422;
DELETE FROM `item_loot_template` WHERE `Item` = 128422;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (21582, 128422, 0, 2.0, 0, 1, 0, 1, 1);
