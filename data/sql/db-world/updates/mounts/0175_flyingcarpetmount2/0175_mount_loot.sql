-- ============================================================
-- mod-custom-content: 坐骑掉落：织魔飞毯
-- Resource ID: 0175
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 143764;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 143764;
DELETE FROM `item_loot_template` WHERE `Item` = 143764;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (18805, 143764, 0, 3.0, 0, 1, 0, 1, 1);
