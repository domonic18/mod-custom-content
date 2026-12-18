-- ============================================================
-- mod-custom-content: 坐骑掉落：生锈的机械爬蛛
-- Resource ID: 0273
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 168823;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 168823;
DELETE FROM `item_loot_template` WHERE `Item` = 168823;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15990, 168823, 0, 2.0, 0, 1, 0, 1, 1);
