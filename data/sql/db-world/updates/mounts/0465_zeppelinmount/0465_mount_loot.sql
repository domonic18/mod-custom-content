-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：暗月飞船
-- Resource ID: 0465
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 153485;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 153485;
DELETE FROM `item_loot_template` WHERE `Item` = 153485;
