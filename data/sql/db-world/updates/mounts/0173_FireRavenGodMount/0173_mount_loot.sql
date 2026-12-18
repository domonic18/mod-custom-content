-- ============================================================
-- mod-custom-content: 坐骑掉落：奥利瑟拉佐尔的烈焰之爪
-- Resource ID: 0173
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 71665;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 71665;
DELETE FROM `item_loot_template` WHERE `Item` = 71665;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (20706, 71665, 0, 2.0, 0, 1, 0, 1, 1);
