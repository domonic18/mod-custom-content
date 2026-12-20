-- ============================================================
-- mod-custom-content: 坐骑掉落（已移除）：玉蕾，青龙之女
-- Resource ID: 0306
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 87775;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 87775;
DELETE FROM `item_loot_template` WHERE `Item` = 87775;
