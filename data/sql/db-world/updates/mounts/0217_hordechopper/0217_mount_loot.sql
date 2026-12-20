-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：督军的死亡之轮
-- Resource ID: 0217
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 116788;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 116788;
DELETE FROM `item_loot_template` WHERE `Item` = 116788;
