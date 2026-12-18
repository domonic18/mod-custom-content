-- ============================================================
-- mod-custom-content: 坐骑掉落：翡翠角鹰兽
-- Resource ID: 0145
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 106246;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 106246;
DELETE FROM `item_loot_template` WHERE `Item` = 106246;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (23577, 106246, 0, 3.0, 0, 1, 0, 1, 1);
