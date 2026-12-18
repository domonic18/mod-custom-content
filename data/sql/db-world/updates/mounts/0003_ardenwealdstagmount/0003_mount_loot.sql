-- ============================================================
-- mod-custom-content: 坐骑掉落：梦光符文牡鹿
-- Resource ID: 0003
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91000;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91000;
DELETE FROM `item_loot_template` WHERE `Item` = 91000;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (1853, 91000, 0, 1.0, 0, 1, 0, 1, 1);
