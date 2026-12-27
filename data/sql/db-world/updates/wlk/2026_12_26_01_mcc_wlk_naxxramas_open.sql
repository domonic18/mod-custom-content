-- ============================================================
-- mod-custom-content: 开放纳克萨玛斯（80 级副本入口）
-- Date: 2026-12-26
-- Author: maintainer
-- Description:
--   2026-12-21 裁定 ④「地图 533 的 disables 行暂不删除（副本保持关闭）」
--   （见 2026_12_21_03_mcc_wlk_naxxramas_wotlk_restore.sql）现按 2026-12-26
--   裁定推翻：开放 80 级纳克萨玛斯（10/25 人），供变装/坐骑掉落测试与上线。
--   · 删 disables 表中 map 533 禁用行（flags=3 = 10 人 | 25 人 双关），
--     该行是 mod-progression-system 60_3_4 SQL 手工落库遗留，不在上游基线里；
--   · dungeon_access_template 10 人 / 25 人两行 min_level 统一为上游基线 80。
--   Revert 参考：
--     INSERT INTO disables (sourceType, entry, flags, params_0, params_1, comment)
--       VALUES (2, 533, 3, '', '', 'Naxxramas');
--     （min_level 本来就是基线 80，无需回退）
--   mapdifficulty_dbc ID 128（25 人）已由 03 文件改为 25 人，无需重复。
-- ============================================================

DELETE FROM `disables` WHERE `sourceType` = 2 AND `entry` = 533;

UPDATE `dungeon_access_template` SET `min_level` = 80 WHERE `id` IN (30, 31) AND `map_id` = 533;
