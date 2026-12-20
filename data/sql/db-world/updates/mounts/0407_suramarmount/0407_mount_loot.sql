-- ============================================================
-- mod-custom-content: 坐骑掉落：奥术师的魔刃豹
-- Resource ID: 0407
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 142436;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 142436;
DELETE FROM `item_loot_template` WHERE `Item` = 142436;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39864, 142436, 0, 4.0, 0, 1, 0, 1, 1);
