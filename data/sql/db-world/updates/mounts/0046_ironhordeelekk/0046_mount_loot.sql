-- ============================================================
-- mod-custom-content: 坐骑掉落：装甲铁牙践踏者
-- Resource ID: 0046
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91043;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91043;
DELETE FROM `item_loot_template` WHERE `Item` = 91043;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15275, 91043, 0, 3.5, 0, 1, 0, 1, 1);
