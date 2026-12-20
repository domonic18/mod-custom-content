-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：地精挖掘机
-- Resource ID: 0196
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 91191;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 91191;
DELETE FROM `item_loot_template` WHERE `Item` = 91191;
