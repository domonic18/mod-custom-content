-- ============================================================
-- mod-custom-content: 坐骑掉落：光铸战争机甲
-- Resource ID: 0051
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91048;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91048;
DELETE FROM `item_loot_template` WHERE `Item` = 91048;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (39168, 91048, 0, 100.0, 0, 1, 0, 1, 1);
