-- ============================================================
-- mod-custom-content: 坐骑掉落：浴火角鹰兽
-- Resource ID: 0337
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 69213;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 69213;
DELETE FROM `item_loot_template` WHERE `Item` = 69213;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39863, 69213, 0, 2.0, 0, 1, 0, 1, 1);
