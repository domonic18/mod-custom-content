-- ============================================================
-- mod-custom-content: 坐骑掉落：日舞者
-- Resource ID: 0224
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 180773;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 180773;
DELETE FROM `item_loot_template` WHERE `Item` = 180773;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (34566, 180773, 0, 4.0, 0, 1, 0, 1, 1);
