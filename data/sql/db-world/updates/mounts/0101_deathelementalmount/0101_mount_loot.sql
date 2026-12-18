-- ============================================================
-- mod-custom-content: 坐骑掉落：罪触死亡行者
-- Resource ID: 0101
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 182717;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 182717;
DELETE FROM `item_loot_template` WHERE `Item` = 182717;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (462, 182717, 0, 0.5, 0, 1, 0, 1, 1);
