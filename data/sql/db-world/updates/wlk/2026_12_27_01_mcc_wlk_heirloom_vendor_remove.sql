-- ============================================================
-- mod-custom-content: 传家宝退出 NPC 商人货架（统一改由 portal 积分购买）
-- Date: 2026-12-27
-- Author: maintainer
-- Description:
--   需求（2026-12-27）：WLK 传家宝已通过 portal 以积分方式出售，游戏内 NPC 不再出售。
--   传家宝判定 = item_template.Quality = 7（Heirloom）AND class IN (2 武器, 4 护具)
--   AND Flags 含 0x08000000（账号绑定）。
--   注意 Quality 7 还覆盖一批**不是传家宝**的物品，必须保留：
--   肩部附魔 Arcanum / Greater Inscription（class 12，各阵营军需官）、
--   Wintergrasp Commendation 44115、Tome of Cold Weather Flight 49177（Hira Snowdawn）、
--   自定义 BoA 坐骑 90005 / 142225（本就不在 npc_vendor）。
--   当前库命中 122 行 / 37 件，分布于 7 个商人（全部来自 base/db_world/npc_vendor.sql）：
--     31582 Magistrix Lambriesse  英雄纹章军需官（达拉然）    14 行
--     32294 Knight Dameron        冬拥湖军需官（联盟）        14 行（本无刷怪）
--     32296 Stone Guard Mukar     冬拥湖军需官（部落）        14 行（本无刷怪）
--     32509 Brammold Deepmine     古董与传家宝（K3）          14 行
--     34885 Dame Evniki Kapsalis  十字军军需官（银色比武场）  22 行
--     35507 Enchanter Isian       传家宝商人（达拉然·联盟）   22 行
--     35508 Enchanter Erodin      传家宝商人（达拉然·部落）   22 行
--   32509 / 35507 / 35508 货架只有传家宝，删后点开为空列表（NPC 保留；
--   本 fork disables 无生物类型，不隐藏 NPC）；其余商人还有别的货，不受影响。
--   Revert 参考：
--     从 azerothcore-wotlk/data/sql/base/db_world/npc_vendor.sql 重新导入上述 7 个 entry 的行，
--     或导入备份 /tmp/heirloom_vendor_backup_20261227.sql（2026-12-27 测试库快照）。
--   reload npc_vendor 后生效（无需重启）。
-- ============================================================

-- ① 下架全部传家宝货架行（按物品属性匹配，幂等：重跑影响 0 行）
DELETE v FROM `npc_vendor` v
JOIN `item_template` it ON it.`entry` = v.`item`
WHERE it.`Quality` = 7
  AND it.`class` IN (2, 4)
  AND (it.`Flags` & 0x08000000) <> 0;
