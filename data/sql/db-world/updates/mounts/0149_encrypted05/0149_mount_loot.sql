-- ============================================================
-- mod-custom-content: 坐骑掉落：清道夫
-- Resource ID: 0149
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 164571;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 164571;
DELETE FROM `item_loot_template` WHERE `Item` = 164571;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (31673, 164571, 0, 1.0, 0, 1, 0, 1, 1);
