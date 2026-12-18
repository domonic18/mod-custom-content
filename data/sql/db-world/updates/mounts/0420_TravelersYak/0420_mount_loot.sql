-- ============================================================
-- mod-custom-content: 坐骑掉落：雄壮远足牦牛
-- Resource ID: 0420
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_loot_template` WHERE `Item` = 84101;
DELETE FROM `gameobject_loot_template` WHERE `Item` = 84101;
DELETE FROM `item_loot_template` WHERE `Item` = 84101;

INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
VALUES (15690, 84101, 0, 3.0, 0, 1, 0, 1, 1);
