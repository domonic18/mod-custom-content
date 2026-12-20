-- ============================================================
-- mod-custom-content: 坐骑掉落：大理石暴风之爪
-- Resource ID: 0152
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 207964;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 207964;
DELETE FROM `item_loot_template` WHERE `Item` = 207964;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38296, 207964, 0, 3.0, 0, 1, 0, 1, 1);
