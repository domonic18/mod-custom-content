-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：红色装甲龙鹰
-- Resource ID: 0125
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 98104;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 98104;
DELETE FROM `item_loot_template` WHERE `Item` = 98104;
