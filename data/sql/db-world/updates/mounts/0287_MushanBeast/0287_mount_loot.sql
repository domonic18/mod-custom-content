-- ============================================================
-- mod-custom-content: 坐骑掉落：炮舰之子
-- Resource ID: 0287
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 89783;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 89783;
DELETE FROM `item_loot_template` WHERE `Item` = 89783;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31368, 89783, 0, 1.0, 0, 1, 0, 1, 1);
