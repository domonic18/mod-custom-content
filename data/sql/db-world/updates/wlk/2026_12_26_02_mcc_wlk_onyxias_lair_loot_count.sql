-- ============================================================
-- mod-custom-content: 奥妮克希亚巢穴掉落结构修正（10N/25N 各「2 头盔 + 1 武器/饰品」）
-- Date: 2026-12-26
-- Author: maintainer
-- Description:
--   上游 base（azerothcore-wotlk data/sql/base/db_world/creature_loot_template.sql）
--   中 10184（10N）与 36538（25N）各有一行引用 34000 / 34001 的 MinCount=MaxCount=5，
--   引用表是 34 项等概率池（Chance 0 / GroupId 1：19 件 T2 头盔 + 15 件非头盔），
--   引擎按 MaxCount 连抽 5 次（LootMgr.cpp LootTemplate::Process），
--   每次击杀必掉 5 件、常见 3–5 个头盔（2026-12-26 反馈）。
--   2026-12-26 裁定：10N 与 25N 均固定为「2 件 T2 头盔 + 1 件武器/饰品」；
--   两档装等不同（item_template 实测：34000 池 34 件全 232，34001 池 34 件全 245），
--   不可混池。引擎限制：creature_loot_template 的引用行无法指定引用模板内的
--   GroupId（LootGroup::Process 走引用时写死 groupId=0），故按 InventoryType 拆池：
--   · 34000 / 34001 只保留各自 19 件头盔（InventoryType=1），仍作等概率组；
--   · 新建 90500（10N 非头盔 15 件）/ 90501（25N 非头盔 15 件）等概率组；
--   · 10184 / 36538 头盔引用行改为 MinCount=MaxCount=2，并各新增一条
--     非头盔引用行（Item=2，90500/90501）MinCount=MaxCount=1。
--   Revert 参考：
--     （1）删 creature_loot_template 中 10184/36538 的 Item=2 引用行（Reference 90500/90501）；
--     （2）10184/36538 的 Item=1 引用行还原 MinCount=MaxCount=5；
--     （3）把 reference_loot_template 90500/90501 的 15 行拷回 34000/34001，
--         再删 90500/90501 全部行。
--   reload creature_loot_template 后生效。
-- ============================================================

-- ① 拆出 10N / 25N 非头盔 15 件到新引用表 90500 / 90501（等概率组，与 34000/34001 逐行同口径）
INSERT INTO `reference_loot_template`
  (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 90500, r.`Item`, 0, 0, 0, 1, 1, 1, 1, CONCAT('Onyxia 10N - ', t.`name`)
FROM `reference_loot_template` r
JOIN `item_template` t ON t.`entry` = r.`Item`
WHERE r.`Entry` = 34000 AND t.`InventoryType` <> 1
ON DUPLICATE KEY UPDATE
  `Chance` = VALUES(`Chance`), `GroupId` = VALUES(`GroupId`),
  `MinCount` = VALUES(`MinCount`), `MaxCount` = VALUES(`MaxCount`), `Comment` = VALUES(`Comment`);

INSERT INTO `reference_loot_template`
  (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 90501, r.`Item`, 0, 0, 0, 1, 1, 1, 1, CONCAT('Onyxia 25N - ', t.`name`)
FROM `reference_loot_template` r
JOIN `item_template` t ON t.`entry` = r.`Item`
WHERE r.`Entry` = 34001 AND t.`InventoryType` <> 1
ON DUPLICATE KEY UPDATE
  `Chance` = VALUES(`Chance`), `GroupId` = VALUES(`GroupId`),
  `MinCount` = VALUES(`MinCount`), `MaxCount` = VALUES(`MaxCount`), `Comment` = VALUES(`Comment`);

-- ② 34000 / 34001 只留 19 件头盔（InventoryType=1）
DELETE r FROM `reference_loot_template` r
JOIN `item_template` t ON t.`entry` = r.`Item`
WHERE r.`Entry` IN (34000, 34001) AND t.`InventoryType` <> 1;

-- ③ 10N：2 头盔 + 1 武器/饰品
UPDATE `creature_loot_template`
SET `Chance` = 100, `MinCount` = 2, `MaxCount` = 2,
    `Comment` = 'Onyxia - Tier 2 Helm Pool (10N x2)'
WHERE `Entry` = 10184 AND `Item` = 1 AND `Reference` = 34000;

INSERT INTO `creature_loot_template`
  (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
VALUES
  (10184, 2, 90500, 100, 0, 1, 0, 1, 1, 'Onyxia - Weapon/Trinket Pool (10N x1)')
ON DUPLICATE KEY UPDATE
  `Chance` = VALUES(`Chance`), `MinCount` = VALUES(`MinCount`),
  `MaxCount` = VALUES(`MaxCount`), `Comment` = VALUES(`Comment`);

-- ④ 25N：2 头盔 + 1 武器/饰品（装等 245，池 34001 / 90501）
UPDATE `creature_loot_template`
SET `Chance` = 100, `MinCount` = 2, `MaxCount` = 2,
    `Comment` = 'Onyxia (1) - Tier 2 Helm Pool (25N x2)'
WHERE `Entry` = 36538 AND `Item` = 1 AND `Reference` = 34001;

INSERT INTO `creature_loot_template`
  (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
VALUES
  (36538, 2, 90501, 100, 0, 1, 0, 1, 1, 'Onyxia (1) - Weapon/Trinket Pool (25N x1)')
ON DUPLICATE KEY UPDATE
  `Chance` = VALUES(`Chance`), `MinCount` = VALUES(`MinCount`),
  `MaxCount` = VALUES(`MaxCount`), `Comment` = VALUES(`Comment`);
