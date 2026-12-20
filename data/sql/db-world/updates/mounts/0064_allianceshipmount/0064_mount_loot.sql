-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：暴风城逐天战机
-- Resource ID: 0064
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 151618;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 151618;
DELETE FROM `item_loot_template` WHERE `Item` = 151618;
