-- ============================================================
-- mod-custom-content: 坐骑掉落：棕色骑乘骆驼
-- Resource ID: 0088
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 63044;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 63044;
DELETE FROM `item_loot_template` WHERE `Item` = 63044;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (7358, 63044, 0, 1.0, 0, 1, 0, 1, 1);
