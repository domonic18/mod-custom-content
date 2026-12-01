-- ============================================================
-- mod-custom-content: 禁用黑暗之门（命运阶梯）恶魔进攻事件
-- Date: 2026-08-20
-- Author: maintainer
-- Description:
--   内核升级合入上游 CombatManager/威胁系统重构后，命运阶梯的恶魔与守卫
--   无法自动交战（上游 issue azerothcore/azerothcore-wotlk#25493，仍 OPEN），
--   恶魔堆积在黑暗之门出口直接攻击进入外域的玩家，硬核玩家必死。
--   在上游修复该回归前，临时禁用向传送门区域汇聚的三处恶魔生成逻辑：
--     1. Infernal Relay（19215，guid 68744）的恶魔波次召唤
--        （2x Wrath Master 19005 + 7x Fel Soldier 18944）；
--     2. 四支 Wrath Master 静态纵队（guid 68311-68314）的护卫召唤与行军
--        （四条路径点终点均为传送门出口 y≈1040，即任务 NPC 与飞行点所在）；
--     3. Pit Commander（18945）的地狱火雨生成（spell 33393 与驱动 21075
--        Infernal Target 交叉施法的 Set Data；18729 对玩家敌对且
--        IMMUNE_TO_NPC，守卫无法清除）。
--   恢复方式：上游修复 #25493 后，执行文件底部注释中的恢复脚本。
-- Database: db-world
-- ============================================================

-- 1. 中继波次：删除召唤链（保留 Set Active 等无关行）
DELETE FROM `smart_scripts` WHERE `entryorguid` = -68744 AND `source_type` = 0 AND `id` BETWEEN 0 AND 9;

-- 2. 四支 Wrath Master 纵队：删除护卫召唤与行军启动（保留战斗技能等行）
DELETE FROM `smart_scripts` WHERE `entryorguid` = -68311 AND `source_type` = 0 AND `id` IN (3, 4, 5);
DELETE FROM `smart_scripts` WHERE `entryorguid` = -68312 AND `source_type` = 0 AND `id` IN (3, 4, 5);
DELETE FROM `smart_scripts` WHERE `entryorguid` = -68313 AND `source_type` = 0 AND `id` IN (3, 4, 5);
DELETE FROM `smart_scripts` WHERE `entryorguid` = -68314 AND `source_type` = 0 AND `id` IN (3, 4, 5);

-- 3. Pit Commander：删除地狱火雨生成（本体保留为普通精英）
DELETE FROM `smart_scripts` WHERE `entryorguid` = 18945 AND `source_type` = 0 AND `id` IN (12, 13, 14);

-- ============================================================
-- 恢复脚本（与基础库原始行逐字段一致，上游修复后取消注释执行）
-- ============================================================

-- DELETE FROM `smart_scripts` WHERE `entryorguid` = -68744 AND `source_type` = 0 AND `id` BETWEEN 0 AND 9;
-- INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
-- (-68744, 0, 0, 1, 63, 0, 100, 1, 0, 0, 0, 0, 0, 0, 12, 19005, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -263.628, 1102.61, 41.6675, 4.93514, 'Infernal Relay (Hellfire) - On Just Created - Summon Wrath Master (19005)'),
-- (-68744, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 19005, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -239.837, 1103.57, 41.6671, 4.47176, 'Infernal Relay (Hellfire) - Linked - Summon Wrath Master (19005)'),
-- (-68744, 0, 2, 3, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -246.118, 1104.64, 41.6671, 4.72309, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 3, 4, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -254.605, 1105.03, 41.6671, 4.74272, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 4, 5, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -270.904, 1101.37, 41.7302, 5.25715, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 5, 6, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -230.616, 1102.52, 41.6672, 4.24008, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 6, 7, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -256.508, 1108.92, 41.6667, 4.7019, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 7, 8, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -242.871, 1108.85, 41.6667, 4.69012, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 8, 9, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -271.232, 1105.23, 41.6668, 5.0713, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)'),
-- (-68744, 0, 9, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 12, 18944, 3, 600000, 0, 0, 0, 8, 0, 0, 0, 0, -231.023, 1106.31, 41.6668, 4.43121, 'Infernal Relay (Hellfire) - Linked - Summon Fel Soldier (18944)');
--
-- DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-68311, -68312, -68313, -68314) AND `source_type` = 0 AND `id` IN (3, 4, 5);
-- INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
-- (-68311, 0, 3, 4, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 67, 1, 6000, 6000, 0, 0, 100, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Create Timed Event'),
-- (-68311, 0, 4, 0, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 80, 1900500, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Run Script'),
-- (-68311, 0, 5, 0, 59, 0, 100, 512, 1, 0, 0, 0, 0, 0, 53, 1, 68311, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Timed Event - Start WP'),
-- (-68312, 0, 3, 4, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 67, 1, 1500, 1500, 0, 0, 100, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Create Timed Event'),
-- (-68312, 0, 4, 0, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 80, 1900501, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Run Script'),
-- (-68312, 0, 5, 0, 59, 0, 100, 512, 1, 0, 0, 0, 0, 0, 53, 1, 68312, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Timed Event - Start WP'),
-- (-68313, 0, 3, 4, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 67, 1, 4000, 4000, 0, 0, 100, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Create Timed Event'),
-- (-68313, 0, 4, 0, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 80, 1900502, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Run Script'),
-- (-68313, 0, 5, 0, 59, 0, 100, 512, 1, 0, 0, 0, 0, 0, 53, 1, 68313, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Timed Event - Start WP'),
-- (-68314, 0, 3, 4, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 67, 1, 4000, 4000, 0, 0, 100, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Create Timed Event'),
-- (-68314, 0, 4, 0, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 80, 1900503, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Respawn - Run Script'),
-- (-68314, 0, 5, 0, 59, 0, 100, 512, 1, 0, 0, 0, 0, 0, 53, 1, 68314, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 'Wrath Master - On Timed Event - Start WP');
--
-- DELETE FROM `smart_scripts` WHERE `entryorguid` = 18945 AND `source_type` = 0 AND `id` IN (12, 13, 14);
-- INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
-- (18945, 0, 12, 0, 1, 1, 100, 0, 2000, 2000, 60000, 60000, 0, 0, 11, 33393, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Pit Commander - Out of Combat - Cast Summon Infernals'),
-- (18945, 0, 13, 0, 1, 1, 100, 512, 6000, 6000, 60000, 60000, 0, 0, 45, 33637, 0, 0, 0, 0, 0, 10, 74081, 21075, 0, 0, 0, 0, 0, 0, 'Pit Commander - Out of Combat - Set Data'),
-- (18945, 0, 14, 0, 1, 1, 100, 512, 7000, 7000, 60000, 60000, 0, 0, 45, 33637, 0, 0, 0, 0, 0, 10, 74082, 21075, 0, 0, 0, 0, 0, 0, 'Pit Commander - Out of Combat - Set Data');
