-- ============================================================
-- mod-custom-content: 坐骑掉落：暴怒的重殴者
-- Resource ID: 0114
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 187183;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 187183;
DELETE FROM `item_loot_template` WHERE `Item` = 187183;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (37677, 187183, 0, 1.0, 0, 1, 0, 1, 1);
