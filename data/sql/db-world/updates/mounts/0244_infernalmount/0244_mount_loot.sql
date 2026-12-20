-- ============================================================
-- mod-custom-content: 坐骑掉落：邪焰地狱火
-- Resource ID: 0244
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 152413;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 152413;
DELETE FROM `item_loot_template` WHERE `Item` = 152413;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (35490, 152413, 0, 1.0, 0, 1, 0, 1, 1);
