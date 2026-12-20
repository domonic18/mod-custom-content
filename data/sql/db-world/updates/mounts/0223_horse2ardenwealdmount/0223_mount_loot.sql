-- ============================================================
-- mod-custom-content: 坐骑掉落：迅捷厄蹄马
-- Resource ID: 0223
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 180728;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 180728;
DELETE FROM `item_loot_template` WHERE `Item` = 180728;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (34564, 180728, 0, 3.0, 0, 1, 0, 1, 1);
