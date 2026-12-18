-- ============================================================
-- mod-custom-content: 坐骑掉落：艾萨莉膨水鳐
-- Resource ID: 0368
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 167171;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 167171;
DELETE FROM `item_loot_template` WHERE `Item` = 167171;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20633, 167171, 0, 2.0, 0, 1, 0, 1, 1);
