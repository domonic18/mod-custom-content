-- ============================================================
-- mod-custom-content: 坐骑掉落：先知的狂怒风暴
-- Resource ID: 0059
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 143489;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 143489;
DELETE FROM `item_loot_template` WHERE `Item` = 143489;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38266, 143489, 0, 3.0, 0, 1, 0, 1, 1);
