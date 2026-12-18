-- ============================================================
-- mod-custom-content: 坐骑掉落：邪刃豹
-- Resource ID: 0006
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91003;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91003;
DELETE FROM `item_loot_template` WHERE `Item` = 91003;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (10363, 91003, 0, 1.0, 0, 1, 0, 1, 1);
