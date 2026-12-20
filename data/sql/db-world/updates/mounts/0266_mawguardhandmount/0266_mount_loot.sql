-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：芭美兹拉之手
-- Resource ID: 0266
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 185973;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 185973;
DELETE FROM `item_loot_template` WHERE `Item` = 185973;
