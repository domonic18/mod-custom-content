-- ============================================================
-- mod-custom-content: 「幻象大游行」经典奥妮克希亚钥匙任务链整链移除，还原为 WLK 基线
-- Date: 2026-12-21
-- Author: maintainer
-- Description:
--   与奥妮克希亚还原（01）同源：mod-progression-system 60_2_1 阶段的
--   src/Bracket_60_2_1/sql/world/progression_60_2_1_the_masquerade.sql 被手工应用进库，
--   重新接通了 WLK 已移除的经典奥妮克希亚钥匙链（龙群威胁 → 真正的主人 →
--   温莎元帅 → 越狱！→ 暴风城会面 → 幻象大游行 → 龙之眼 → 龙火护符）。
--   本文件按 azerothcore-wotlk/data/sql/base/db_world 逐行还原，对比器漂移清零：
--     · 16 个任务（4182, 4183, 4184, 4185, 4186, 4223, 4224, 4241, 4242, 4264, 4282, 4322, 6402, 6403, 6501, 6502）的 34 条给予者/交付者路由行全部为模块新增，基线无一行
--       （NFU 80 库交叉核对：Helendis Riverhorn 只给「Put Her Down」，不给 4182 龙群威胁），
--       整链删除；01 文件中保留的 (9562,4182) 在此一并移除；
--     · 「真正的主人」4183–4186/4223/4224 的 6 行 Deprecated 禁用恢复；
--     · 暴风城要塞 500800 普雷斯托夫人 / 500801 伯瓦尔·弗塔根刷怪与
--       (30,1748)/(30,1749) 可见性条件删除（WLK 基线 map 0 无此二人，伯瓦尔在龙骨荒野）；
--     · 13 个 NPC 的 93 条模块 creature_text 删除，17804 侍从罗 1 行还原基线占位行；
--     · 模块 gossip：gossip_menu 17 行、gossip_menu_option 19 行删除
--       （基线菜单 7480/2061/2062 未动）；
--     · conditions 13/20358、13/20465、14/51749、15/7480、15/12580、15/51749、15/59563、
--       30/1748、30/1749 共 15 行删除；
--     · 模板字段回退：1749 AIName/gossip_menu_id/npcflag、9563 gossip_menu_id→2061、
--       12580 ScriptName/gossip_menu_id/flags_extra，1756/17804/9022/9023/9679 ScriptName；
--     · 11446「揉皱的纸条」startquest→0；6403 任务 Flags 74→64；
--     · smart_scripts 1749 两行删除、9563 id 3 event_param1→2725；
--     · script_waypoint 9023 越狱护送 58 行删除。
--   模块自带的 Bracket_80_1_1/.../masquerade_down.sql 基于另一套 80 状态，不作依据。
-- Database: db-world
-- ============================================================

-- ---- ① 任务给予者/交付者路由：整链 16 个任务，基线无任何路由行 ----
DELETE FROM `creature_queststarter` WHERE `quest` IN (4182, 4183, 4184, 4185, 4186, 4223, 4224, 4241, 4242, 4264, 4282, 4322, 6402, 6403, 6501, 6502);
DELETE FROM `creature_questender` WHERE `quest` IN (4182, 4183, 4184, 4185, 4186, 4223, 4224, 4241, 4242, 4264, 4282, 4322, 6402, 6403, 6501, 6502);

-- ---- ② 「真正的主人」4183–4186/4223/4224 Deprecated 禁用恢复（基线 6 行）----
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` IN (4183, 4184, 4185, 4186, 4223, 4224);
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 4183, 0, '', '', 'Deprecated quest: The True Masters'),
(1, 4184, 0, '', '', 'Deprecated quest: The True Masters'),
(1, 4185, 0, '', '', 'Deprecated quest: The True Masters'),
(1, 4186, 0, '', '', 'Deprecated quest: The True Masters'),
(1, 4223, 0, '', '', 'Deprecated quest: The True Masters'),
(1, 4224, 0, '', '', 'Deprecated quest: The True Masters');

-- ---- ③ creature_text：删除 13 个 NPC 的 93 条模块台词，17804 侍从罗还原基线占位行 ----
DELETE FROM `creature_text`
WHERE (`CreatureID` IN (68, 1756, 1976) AND `GroupID` = 10)
   OR (`CreatureID` = 466 AND `GroupID` > 0)
   OR `CreatureID` IN (1748, 1749, 9022, 9023, 9679, 9682, 12580, 12756, 17804);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(17804, 0, 0, '', 15, 0, 100, 0, 0, 0, 0, 0, '');

-- ---- ④ creature_template：模块脚本名 / gossip / 标志位回退为基线 ----
UPDATE `creature_template` SET `ScriptName` = '' WHERE `entry` IN (1756, 17804, 9022, 9023, 9679, 12580);
UPDATE `creature_template` SET `AIName` = '', `gossip_menu_id` = 0, `npcflag` = 2 WHERE `entry` = 1749;
UPDATE `creature_template` SET `gossip_menu_id` = 2061 WHERE `entry` = 9563;
UPDATE `creature_template` SET `gossip_menu_id` = 0, `flags_extra` = 2 WHERE `entry` = 12580;

-- ---- ⑤ gossip 菜单与选项：模块新增 17 + 19 行删除（7480 基线文本菜单、2061/2062 未动）----
DELETE FROM `gossip_menu` WHERE `MenuID` IN (12580, 51749, 51750, 51751, 51752) OR `MenuID` BETWEEN 59563 AND 59574;
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (7480, 12580, 51749, 51750, 51751, 51752) OR `MenuID` BETWEEN 59563 AND 59574;

-- ---- ⑥ conditions：模块 15 行删除（基线无行）----
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (20358, 20465);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (14, 15) AND `SourceGroup` IN (7480, 12580, 51749, 59563);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 30 AND `SourceEntry` IN (1748, 1749);

-- ---- ⑦ 暴风城要塞刷怪：普雷斯托夫人 / 伯瓦尔（WLK 基线 map 0 无 1748/1749）----
DELETE FROM `creature_addon` WHERE `guid` IN (500800, 500801);
DELETE FROM `creature` WHERE `guid` IN (500800, 500801) AND `id1` IN (1748, 1749);

-- ---- ⑧ 物品 / 任务标志位 ----
UPDATE `item_template` SET `startquest` = 0 WHERE `entry` = 11446;
UPDATE `quest_template` SET `Flags` = 64 WHERE `ID` = 6403;

-- ---- ⑨ SmartAI：1749 两行删除；9563 破布约翰 gossip 关闭事件回到基线菜单 2725 ----
DELETE FROM `smart_scripts` WHERE `entryorguid` = 1749 AND `source_type` = 0;
UPDATE `smart_scripts` SET `event_param1` = 2725 WHERE `entryorguid` = 9563 AND `source_type` = 0 AND `id` = 3;

-- ---- ⑩ 越狱！护送路径 ----
DELETE FROM `script_waypoint` WHERE `entry` = 9023;
