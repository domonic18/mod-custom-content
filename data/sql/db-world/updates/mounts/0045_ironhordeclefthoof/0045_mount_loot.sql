-- ============================================================
-- mod-custom-content: 坐骑掉落：铁蹄毁灭者
-- Resource ID: 0045
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91042;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91042;
DELETE FROM `item_loot_template` WHERE `Item` = 91042;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (14020, 91042, 0, 2.5, 0, 1, 0, 1, 1);
