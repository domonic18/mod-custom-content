-- ============================================================
-- mod-custom-content: 坐骑掉落：布鲁斯
-- Resource ID: 0099
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 166724;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 166724;
DELETE FROM `item_loot_template` WHERE `Item` = 166724;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38462, 166724, 0, 4.0, 0, 1, 0, 1, 1);
