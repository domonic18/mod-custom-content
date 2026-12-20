-- ============================================================
-- mod-custom-content: 冰封远征补给包（90008）新增 雄壮商队雷龙 0.01%
-- Date: 2026-12-20
-- Author: maintainer
-- Description:
--   用户裁定（2026-12-20）：盲盒 90008 新增五星三人载具 #24 雄壮商队雷龙
--   （物品 163042）独立掷骰 0.01%（GroupId 0，与既有三档坐骑同层各自独立判定，
--   保底与药水行不动）。坐骑合计概率 0.33% → 0.34%。
-- Database: db-world
-- ============================================================

DELETE FROM `item_loot_template` WHERE (`Entry` = 90008 AND `Item` = 163042);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`) VALUES
(90008, 163042, 0.01, 0, 1, 0, 1, 1);
