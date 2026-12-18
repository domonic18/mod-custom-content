-- ============================================================
-- mod-custom-content: 坐骑掉落：炎狱地狱火
-- Resource ID: 0242
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 137575;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 137575;
DELETE FROM `item_loot_template` WHERE `Item` = 137575;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (37613, 137575, 0, 1.0, 0, 1, 0, 1, 1);
