-- ============================================================
-- mod-custom-content: 坐骑掉落：装甲霜狼
-- Resource ID: 0460
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 116781;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 116781;
DELETE FROM `item_loot_template` WHERE `Item` = 116781;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (29991, 116781, 0, 3.0, 0, 1, 0, 1, 1);
