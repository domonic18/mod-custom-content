-- ============================================================
-- mod-custom-content: 坐骑掉落：联盟狮虎战车
-- Resource ID: 0074
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91069;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91069;
DELETE FROM `item_loot_template` WHERE `Item` = 91069;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38433, 91069, 0, 3.0, 0, 1, 0, 1, 1);
