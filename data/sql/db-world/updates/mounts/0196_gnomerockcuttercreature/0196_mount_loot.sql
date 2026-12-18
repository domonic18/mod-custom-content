-- ============================================================
-- mod-custom-content: 坐骑掉落：地精挖掘机
-- Resource ID: 0196
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91191;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91191;
DELETE FROM `item_loot_template` WHERE `Item` = 91191;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31386, 91191, 0, 1.0, 0, 1, 0, 1, 1);
