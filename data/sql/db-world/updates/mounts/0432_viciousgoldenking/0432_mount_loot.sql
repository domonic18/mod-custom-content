-- ============================================================
-- mod-custom-content: 坐骑掉落：邪恶战狮
-- Resource ID: 0432
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 142237;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 142237;
DELETE FROM `item_loot_template` WHERE `Item` = 142237;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (38603, 142237, 0, 1.0, 0, 1, 0, 1, 1);
