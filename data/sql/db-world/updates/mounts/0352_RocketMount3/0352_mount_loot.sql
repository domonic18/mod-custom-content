-- ============================================================
-- mod-custom-content: 坐骑掉落：衰变凯帕铀火箭
-- Resource ID: 0352
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 87250;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 87250;
DELETE FROM `item_loot_template` WHERE `Item` = 87250;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (22898, 87250, 0, 3.0, 0, 1, 0, 1, 1);
