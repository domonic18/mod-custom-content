-- ============================================================
-- mod-custom-content: 坐骑掉落：女祭司的月刃豹
-- Resource ID: 0362
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166463;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166463;
DELETE FROM `item_loot_template` WHERE `Item` = 166463;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (22947, 166463, 0, 3.0, 0, 1, 0, 1, 1);
