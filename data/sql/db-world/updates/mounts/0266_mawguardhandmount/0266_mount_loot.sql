-- ============================================================
-- mod-custom-content: 坐骑掉落：芭美兹拉之手
-- Resource ID: 0266
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 185973;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 185973;
DELETE FROM `item_loot_template` WHERE `Item` = 185973;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (33288, 185973, 0, 2.0, 0, 1, 0, 1, 1);
