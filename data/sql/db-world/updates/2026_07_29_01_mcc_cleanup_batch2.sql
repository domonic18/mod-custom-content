-- ============================================================
-- mod-custom-content: 清理已废弃的 batch2 坐骑数据
-- Date: 2026-07-29
-- Author: acore-resouces cleanup
-- Database: db-world
--
-- 背景：
--   原 2023_08_26_01_mcc_custom_mounts_batch2.sql 与
--   2023_08_27_01_mcc_custom_mount_loot_batch2.sql 已废弃。
--   其中 7 个坐骑因模型显示异常已从 acore-resouces 系统删除；
--   6 个坐骑迁移至 mounts/{id:04d}_{slug}/ 新结构（item_entry 以 YAML 为准）。
--   该批坐骑无任何玩家使用（测试账号除外），可安全清理。
-- ============================================================

-- --------------------------------------------------------
-- 1. creature_template：13 个坐骑 creature
-- --------------------------------------------------------
DELETE FROM `creature_template` WHERE `entry` IN (
    9140009,  -- 石牙斗猪
    9140013,  -- 烈焰蝎子
    9140017,  -- 茉莉
    9140020,  -- 跃泽吮血蛛
    9140021,  -- 雄壮商队雷龙
    9140025,  -- 熔岩蝎子坐骑（已废弃）
    9140027,  -- 好狗（已废弃）
    9140029,  -- 粘够
    9140034,  -- 迷彩熊（已废弃）
    9140036,  -- 恐角熊（已废弃）
    9140037,  -- 武装熊（已废弃）
    9140038,  -- 绿皮豹（已废弃）
    9140040   -- 暗月豹子（已废弃）
);

-- --------------------------------------------------------
-- 2. creature_template_model：同 13 个 CreatureID
-- --------------------------------------------------------
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (
    9140009, 9140013, 9140017, 9140020, 9140021,
    9140025, 9140027, 9140029, 9140034, 9140036,
    9140037, 9140038, 9140040
);

-- --------------------------------------------------------
-- 3. creature_model_info：13 个 DisplayID
-- --------------------------------------------------------
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (
    140009, 140013, 140017, 140020, 140021,
    140025, 140027, 140029, 140034, 140036,
    140037, 140038, 140040
);

-- --------------------------------------------------------
-- 4. item_template：batch2 写入的 11 个 item entry（小 ID 段）
--    YAML 中对应坐骑将改用 Blizzard 原版大数字 item entry
-- --------------------------------------------------------
DELETE FROM `item_template` WHERE `entry` IN (
    91009,   -- 石牙斗猪      → YAML 改用 116667
    91017,   -- 茉莉          → YAML 改用 90659
    91020,   -- 跃泽吮血蛛    → YAML 改用 163575
    91021,   -- 雄壮商队雷龙  → YAML 改用 163042
    91025,   -- 熔岩蝎子坐骑（已废弃）
    91029,   -- 粘够          → YAML 改用 70910
    91034,   -- 迷彩熊（已废弃）
    91036,   -- 恐角熊（已废弃）
    91037,   -- 武装熊（已废弃）
    91038,   -- 绿皮豹（已废弃）
    91040    -- 暗月豹子（已废弃）
);

-- --------------------------------------------------------
-- 5. creature_loot_template：原 loot_batch2 的 19 条掉落记录
--    其中 16 条对应坐骑已迁移到 mounts/{id:04d}_*/ 重新生成
--    仅 (Entry=12264, Item=91013) 对应的烈焰蝎子 #16 在 YAML 中
--    无 DropInfo，按"以 YAML 为准"原则一并清理。
-- --------------------------------------------------------
DELETE FROM `creature_loot_template` WHERE `Entry` = 639    AND `Item` = 91008;
DELETE FROM `creature_loot_template` WHERE `Entry` = 2748   AND `Item` = 91005;
DELETE FROM `creature_loot_template` WHERE `Entry` = 3977   AND `Item` = 91010;
DELETE FROM `creature_loot_template` WHERE `Entry` = 4275   AND `Item` = 91018;
DELETE FROM `creature_loot_template` WHERE `Entry` = 5709   AND `Item` = 91006;
DELETE FROM `creature_loot_template` WHERE `Entry` = 7273   AND `Item` = 91011;
DELETE FROM `creature_loot_template` WHERE `Entry` = 9019   AND `Item` = 91049;
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184  AND `Item` = 91041;
DELETE FROM `creature_loot_template` WHERE `Entry` = 11502  AND `Item` = 91054;
DELETE FROM `creature_loot_template` WHERE `Entry` = 11583  AND `Item` = 91022;
DELETE FROM `creature_loot_template` WHERE `Entry` = 11982  AND `Item` = 91001;
DELETE FROM `creature_loot_template` WHERE `Entry` = 12201  AND `Item` = 91033;
DELETE FROM `creature_loot_template` WHERE `Entry` = 12264  AND `Item` = 91013;
DELETE FROM `creature_loot_template` WHERE `Entry` = 14020  AND `Item` = 91042;
DELETE FROM `creature_loot_template` WHERE `Entry` = 14834  AND `Item` = 91050;
DELETE FROM `creature_loot_template` WHERE `Entry` = 15275  AND `Item` = 91043;
DELETE FROM `creature_loot_template` WHERE `Entry` = 15276  AND `Item` = 91026;
DELETE FROM `creature_loot_template` WHERE `Entry` = 15370  AND `Item` = 91014;
DELETE FROM `creature_loot_template` WHERE `Entry` = 15727  AND `Item` = 91016;

-- --------------------------------------------------------
-- 6. updates：清除 batch2 文件的加载记录，避免孤儿记录
-- --------------------------------------------------------
DELETE FROM `updates` WHERE `name` IN (
    '2023_08_26_01_mcc_custom_mounts_batch2.sql',
    '2023_08_27_01_mcc_custom_mount_loot_batch2.sql'
);
