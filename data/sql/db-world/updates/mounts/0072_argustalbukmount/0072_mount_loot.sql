-- ============================================================
-- mod-custom-content: 坐骑掉落：棕色废墟游荡者
-- Resource ID: 0072
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 152796;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 152796;
DELETE FROM `item_loot_template` WHERE `Item` = 152796;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (32517, 152796, 0, 0.5, 0, 1, 0, 1, 1);
