-- ============================================================
-- mod-custom-content: WLK 达拉然坐骑商贩（NPC 90000）与新商栈币档位
-- Date: 2026-12-01
-- Author: maintainer
-- Description:
--   1) 新增达拉然坐骑商贩 NPC 90000（人形 vendor，位于达拉然魔法商业区
--      梅·弗朗西斯旁），兼任务接引人（史诗任务链见 2026_12_01_06）。
--   2) npc_vendor 8 行，按商栈币 90100 档位销售 WLK 坐骑：
--      20000(×500)：勇士的践踏之刃 116789、地火恐狼 127140
--      20001(×300)：神圣碧蓝云端翔龙 87776
--      20002(×750)：地精改装车 91197
--      20003(×150)：白色/褐色/灰色骑乘骆驼 72575/63045/63046
--      20005(×1000)：木坦克 91214
--   3) itemextendedcost_dbc 服务器侧补 20002/20005 两行。AC LoadDBC 语义为
--      「DBC 文件加载后按本表逐行覆盖/追加」（DBCStores.cpp LoadFromDB），
--      客户端侧对应行已在 wow-dbc 子模块 ItemExtendedCost.dbc
--      （分支 dbc-wlk-mount-channels-20261201，含 20004 即 issue #41 修复），
--      经补丁分发进客户端；两侧行值保持一致。
-- Database: db-world
-- ============================================================

-- ---- 商栈币新档位（服务器侧）----
DELETE FROM `itemextendedcost_dbc` WHERE (`ID` IN (20002, 20005));
INSERT INTO `itemextendedcost_dbc` (`ID`, `HonorPoints`, `ArenaPoints`, `ArenaBracket`, `ItemID_1`, `ItemID_2`, `ItemID_3`, `ItemID_4`, `ItemID_5`, `ItemCount_1`, `ItemCount_2`, `ItemCount_3`, `ItemCount_4`, `ItemCount_5`, `RequiredArenaRating`, `ItemPurchaseGroup`) VALUES
(20002, 0, 0, 0, 90100, 0, 0, 0, 0, 750, 0, 0, 0, 0, 0, 0),
(20005, 0, 0, 0, 90100, 0, 0, 0, 0, 1000, 0, 0, 0, 0, 0, 0);

-- ---- 坐骑商贩 NPC 模板（参照梅·弗朗西斯 32216：faction 2007、display 27822）----
DELETE FROM `creature_template` WHERE (`entry` = 90000);
INSERT INTO `creature_template` (`entry`, `difficulty_entry_1`, `difficulty_entry_2`, `difficulty_entry_3`, `KillCredit1`, `KillCredit2`, `name`, `subname`, `IconName`, `gossip_menu_id`, `minlevel`, `maxlevel`, `exp`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `speed_swim`, `speed_flight`, `detection_range`, `rank`, `dmgschool`, `DamageModifier`, `BaseAttackTime`, `RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `dynamicflags`, `family`, `type`, `type_flags`, `lootid`, `pickpocketloot`, `skinloot`, `PetSpellDataId`, `VehicleId`, `mingold`, `maxgold`, `AIName`, `MovementType`, `HoverHeight`, `HealthModifier`, `ManaModifier`, `ArmorModifier`, `ExperienceModifier`, `RacialLeader`, `movementId`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `VerifiedBuild`) VALUES
(90000, 0, 0, 0, 0, 0, '坐骑商贩', '达拉然坐骑行', '', 0, 60, 60, 2, 2007, 131, 1, 1.14286, 1, 1, 20, 0, 0, 1, 2000, 2000, 1, 1, 1, 32768, 2048, 0, 0, 7, 4096, 0, 0, 0, 0, 0, 0, 0, '', 0, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, '', 12340);

DELETE FROM `creature_template_model` WHERE (`CreatureID` = 90000);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(90000, 0, 27822, 1, 1, 12340);

-- ---- 达拉然魔法商业区刷怪（梅·弗朗西斯旁，同层平台）----
DELETE FROM `creature` WHERE (`guid` = 5302000);
INSERT INTO `creature` (`guid`, `id1`, `id2`, `id3`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`, `ScriptName`, `CreateObject`, `Comment`) VALUES
(5302000, 90000, 0, 0, 571, 0, 0, 1, 1, 0, 5838.2, 565.0, 652.045, 2.9, 25, 0, 0, 1, 0, 0, 0, 0, 0, '', 0, '达拉然坐骑商贩（WLK坐骑获取方案）');

-- ---- 货架（slot 0-7）----
DELETE FROM `npc_vendor` WHERE (`entry` = 90000);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES
(90000, 0, 72575, 0, 0, 20003, 0),
(90000, 1, 63045, 0, 0, 20003, 0),
(90000, 2, 63046, 0, 0, 20003, 0),
(90000, 3, 87776, 0, 0, 20001, 0),
(90000, 4, 116789, 0, 0, 20000, 0),
(90000, 5, 127140, 0, 0, 20000, 0),
(90000, 6, 91197, 0, 0, 20002, 0),
(90000, 7, 91214, 0, 0, 20005, 0);
