-- ============================================================
-- mod-custom-content: 万圣节南瓜盒挂接 地穴加尔贡（180945）
-- Date: 2026-12-01
-- Author: maintainer
-- Description:
--   万圣节「多发南瓜袋」54516（Headless Horseman 掉落）新增坐骑行：
--   #107 地穴加尔贡 180945 @1%，对齐官方 地穴追猎者缰绳 37012 的行格式
--   （Chance=1、GroupId=0 独立判定，item_loot 管线不表达 → 手写本文件）。
-- Database: db-world
-- ============================================================

DELETE FROM `item_loot_template` WHERE (`Entry` = 54516 AND `Item` = 180945);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`) VALUES
(54516, 180945, 1, 0, 1, 0, 1, 1);
