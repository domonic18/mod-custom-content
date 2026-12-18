-- ============================================================
-- mod-custom-content: 坐骑掉落：尼奥罗萨全视者
-- Resource ID: 0019
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91016;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91016;
DELETE FROM `item_loot_template` WHERE `Item` = 91016;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15727, 91016, 0, 3.5, 0, 1, 0, 1, 1);
