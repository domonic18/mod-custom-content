-- ============================================================
-- mod-custom-content: 奥妮克希亚的巢穴还原为 WLK 80 级版本（10/25 人）
-- Date: 2026-12-21
-- Author: maintainer
-- Description:
--   生产库的奥妮克希亚整套是 mod-progression-system 60 级渐进阶段
--   （Bracket_60_2_1/sql/world/progression_60_2_1_onyxia.sql）手工应用后的
--   经典 40 人版：10184 为 63 级/exp0/难度自引用/lootid 54003（经典掉落）、
--   守卫与小龙 60 级且无掉落/剥皮、额外 7 只 12739 精英守卫、10 人门槛 60 级 +
--   烧焦的龙火护符、地图/10 人成就/LK 统计被禁用、mapdifficulty_dbc ID 26 覆盖为
--   40 人。本文件按上游 azerothcore-wotlk/data/sql/base/db_world 基线逐行还原，
--   并用 NFU 80 级库（db.nfuwow.com/80）交叉核对：
--     · 等级/血量：10184 83 级 ×350=4,880,750、36538 ×1600=22,312,000，
--       12129/36572/11262/36566/36561 80 级，系数与 NFU 一致；
--     · 掉落：10N/25N 均为 34 件引用表 34000/34001（5 次）+ 凯旋纹章×3 +
--       宝石袋 + 背包 + 奥妮克希亚幼龙（10N 1% / 25N 2%）+ 双阵营头 +
--       黑龙肌腱（任务）+ Draconic for Dummies（10N 条件 8620 / 25N QR）；
--     · 副本 NPC：仅 10184 与 4 只 12129（25 人由难度条目 36538/36572 刷出），
--       无 12739；
--     · 任务链：WLK 头 49643/49644 起始 24428/24429，7493/7497 前置为
--       24429/24428；经典 60 级链 7490/7491/7495/7496 与 Quel'Serrar
--       7507–7509（NFU 标注 Not available to players）不再给予。
--   MCC 坐骑掉落行保留不动：10184→91041（3%，mounts/0044）、
--   36538→152815（4%，mounts/0164）；36538 整表已与基线一致。
-- Database: db-world
-- ============================================================

-- ---- ① creature_template：10184/11262/12129 整行还原为上游基线 ----
-- 10184：83 级 / exp 2 / difficulty_entry_1 36538 / lootid 10184 / DamageModifier 35
-- 11262：80 级 / skinloot 100001；12129：80 级 / lootid & skinloot 12129
DELETE FROM `creature_template` WHERE `entry` IN (10184, 11262, 12129);
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `minlevel`, `maxlevel`, `exp`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `speed_swim`, `speed_flight`, `detection_range`, `rank`, `dmgschool`, `DamageModifier`, `BaseAttackTime`, `RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `dynamicflags`, `type`, `type_flags`, `family`, `HoverHeight`, `HealthModifier`, `ManaModifier`, `ArmorModifier`, `ExperienceModifier`, `RacialLeader`, `movementId`, `RegenHealth`, `CreatureImmunitiesId`, `PetSpellDataId`, `VehicleId`, `mingold`, `maxgold`, `gossip_menu_id`, `lootid`, `pickpocketloot`, `skinloot`, `difficulty_entry_1`, `difficulty_entry_2`, `difficulty_entry_3`, `KillCredit1`, `KillCredit2`, `AIName`, `MovementType`, `ScriptName`, `flags_extra`, `IconName`, `VerifiedBuild`) VALUES
(10184, 'Onyxia', '', 83, 83, 2, 103, 0, 1, 1.28571, 1, 1, 20, 3, 0, 35, 2000, 2000, 1, 1, 1, 64, 2048, 8, 2, 108, 0, 1, 350, 1, 1, 2.5, 0, 0, 1, -327, 0, 0, 93755, 122438, 0, 10184, 0, 10184, 36538, 0, 0, 0, 0, '', 1, 'boss_onyxia', 524801, '', 11723),
(11262, 'Onyxian Whelp', '', 80, 80, 2, 16, 0, 1.11111, 1.14286, 1, 1, 18, 0, 0, 1, 2000, 2000, 1, 1, 1, 0, 2048, 8, 2, 8, 0, 1, 5, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 100001, 36566, 0, 0, 0, 0, '', 1, '', 0, '', 11723),
(12129, 'Onyxian Warder', NULL, 80, 80, 2, 103, 0, 0.888888, 1.14286, 1, 1, 20, 1, 0, 7.5, 2000, 2000, 1, 1, 1, 64, 2048, 0, 2, 8, 0, 1, 70, 1, 1, 2.5, 0, 0, 1, -273, 0, 0, 1185, 4741, 0, 12129, 0, 12129, 36572, 0, 0, 0, 0, 'SmartAI', 1, '', 0, NULL, 12340);

-- ---- ② 删除 7 只旧世 12739「奥妮克希亚精英守卫」刷怪（WLK 副本无此怪）----
-- 10184（47572）与 4 只 12129（12550–12553）刷怪与基线一致，不动
DELETE FROM `creature_addon` WHERE `guid` IN (3110506, 3110619, 3110679, 3110792);
DELETE FROM `creature` WHERE `id1` = 12739 AND `map` = 249
  AND `guid` IN (3110434, 3110435, 3110506, 3110619, 3110679, 3110792, 3110793);

-- ---- ③ creature_loot_template 10184（10N）按基线重建 ----
-- 删除：2023 自定义引用 900000/900001/900002、经典头 18422/18423、经典背包 17966
-- 与基线旧行；MCC 91041 行不在此列、原样保留
DELETE FROM `creature_loot_template`
WHERE `Entry` = 10184 AND `Item` IN (0, 1, 2, 17966, 18422, 18423, 18705, 21108, 47241, 49294, 49295, 49636, 49643, 49644);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(10184, 1, 34000, 100, 0, 1, 0, 5, 5, 'Onyxia - (ReferenceTable)'),
(10184, 18705, 0, 100, 1, 1, 0, 1, 1, 'Onyxia - Mature Black Dragon Sinew'),
(10184, 21108, 0, 100, 0, 1, 0, 1, 1, 'Onyxia - Draconic for Dummies'),
(10184, 47241, 0, 100, 0, 1, 0, 3, 3, 'Onyxia - Emblem of Triumph'),
(10184, 49294, 0, 100, 0, 1, 0, 1, 1, 'Onyxia - Ashen Sack of Gems'),
(10184, 49295, 0, 100, 0, 1, 0, 1, 1, 'Onyxia - Enlarged Onyxia Hide Backpack'),
(10184, 49636, 0, 1, 0, 1, 0, 1, 1, 'Onyxia - Reins of the Onyxian Drake'),
(10184, 49643, 0, 100, 0, 1, 0, 1, 1, 'Onyxia - Head of Onyxia'),
(10184, 49644, 0, 100, 0, 1, 0, 1, 1, 'Onyxia - Head of Onyxia');

-- ---- ④ 经典掉落 54003 与引用表 54000/54001、其 conditions、2023 自定义引用表 ----
DELETE FROM `creature_loot_template` WHERE `Entry` = 54003;
DELETE FROM `reference_loot_template` WHERE `Entry` IN (54000, 54001);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 1 AND `SourceGroup` = 54003;
-- 2023 自定义引用表 900000（T2 头×9）/900001（经典宝石袋×5）/900002（旧世物品×30）
-- 还原后无人引用（2026-12-21 裁定：随旧世掉落一并移除）
DELETE FROM `reference_loot_template` WHERE `Entry` IN (900000, 900001, 900002);

-- ---- ⑤ 进本门槛 / 禁用表 / 成就 ----
UPDATE `dungeon_access_template` SET `min_level` = 80 WHERE `id` = 15 AND `map_id` = 249 AND `difficulty` = 0;
DELETE FROM `dungeon_access_requirements` WHERE `dungeon_access_id` = 15 AND `requirement_type` = 2 AND `requirement_id` = 16309;
-- 地图 249 禁用、10 人成就 12558/12564/12565/12566、LK 统计 13276
DELETE FROM `disables`
WHERE (`sourceType` = 2 AND `entry` = 249)
   OR (`sourceType` = 4 AND `entry` IN (12558, 12559, 12564, 12565, 12566, 13276));
UPDATE `achievement_criteria_data` SET `value1` = 1 WHERE `criteria_id` IN (12567, 12568, 12569) AND `type` = 12;

-- ---- ⑥ mapdifficulty_dbc：删 ID 26 覆盖行（40 人），让 MapDifficulty.dbc 生效 ----
-- wow-dbc MapDifficulty.dbc ID 26 已改为 MaxPlayers 10 / RAID_DIFFICULTY_10PLAYER
DELETE FROM `mapdifficulty_dbc` WHERE `ID` = 26 AND `MapID` = 249;

-- ---- ⑦ 任务侧：经典 60 级头任务链路由与 Foror's Compendium 脚本链 ----
-- 保留基线行：(14392,7493)、(14394,7497) 给予者；(9562,4182) 龙群威胁属幻象大游行链，
-- 在 02 文件中随链移除
DELETE FROM `creature_queststarter` WHERE (`id`, `quest`) IN ((4949, 7491), (1748, 7496), (14368, 7509));
DELETE FROM `creature_questender`
WHERE (`id`, `quest`) IN ((4949, 7490), (29611, 7495), (14392, 7491), (14394, 7496), (14368, 7507), (14368, 7508), (14368, 7509));
UPDATE `quest_template_addon` SET `PrevQuestID` = 24429 WHERE `ID` = 7493;
UPDATE `quest_template_addon` SET `PrevQuestID` = 24428 WHERE `ID` = 7497;
UPDATE `quest_template_addon` SET `SpecialFlags` = 1 WHERE `ID` = 7509;
UPDATE `item_template` SET `startquest` = 0 WHERE `entry` IN (18401, 18513);
UPDATE `item_template` SET `spellid_1` = -1 WHERE `entry` = 18489;
-- Lorekeeper Lydros（14368）60 级 gossip 链
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (14, 15) AND `SourceGroup` = 5747;
DELETE FROM `gossip_menu`
WHERE (`MenuID`, `TextID`) IN ((5747, 60040), (60041, 60041), (60042, 60042), (60043, 60043), (60044, 60044), (60045, 60045), (60046, 60046));
DELETE FROM `npc_text` WHERE `ID` BETWEEN 60040 AND 60046;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 5747 OR `MenuID` BETWEEN 60041 AND 60046;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 14368 AND `source_type` = 0 AND `id` IN (1, 2);
-- 未淬火的古剑放置（22905）
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 17 AND `SourceEntry` = 22905;
DELETE FROM `spell_linked_spell` WHERE `spell_trigger` = 22905 AND `spell_effect` = 22906;
