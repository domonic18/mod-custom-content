-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：鬼灵座狼
-- Resource ID: 0347
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 64999;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 64999;
DELETE FROM `item_loot_template` WHERE `Item` = 64999;
