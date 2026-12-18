-- ============================================================
-- mod-custom-content: 坐骑掉落：柔光法力鳐
-- Resource ID: 0375
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 152844;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 152844;
DELETE FROM `item_loot_template` WHERE `Item` = 152844;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20266, 152844, 0, 2.0, 0, 1, 0, 1, 1);
