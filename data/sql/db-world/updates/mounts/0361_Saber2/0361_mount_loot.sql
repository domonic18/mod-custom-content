-- ============================================================
-- mod-custom-content: 坐骑掉落：秘魔刃豹
-- Resource ID: 0361
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 122469;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 122469;
DELETE FROM `item_loot_template` WHERE `Item` = 122469;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39944, 122469, 0, 4.0, 0, 1, 0, 1, 1);
