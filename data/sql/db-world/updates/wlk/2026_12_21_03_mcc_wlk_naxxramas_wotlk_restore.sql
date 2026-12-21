-- ============================================================
-- mod-custom-content: 纳克萨玛斯还原为 WLK 80 级版本（10/25 人）
-- Date: 2026-12-21
-- Author: maintainer
-- Description:
--   生产库的纳克萨玛斯整套是 mod-progression-system 60 级渐进阶段
--   （Bracket_60_3_4/sql/world/progression_60_3_4_*.sql，11 份）手工应用后的
--   经典 60 级版：东瘟疫之地传送门/集合石/浮空纳克与出口、奥马里恩与大法师
--   Archmage 的 gossip/SmartAI、T3 职业任务路由、25 人 Boss 与小怪掉落换成
--   经典 T3（24 个 34xxx 引用表被覆盖）、冰冻符文池、25 人门槛 60 级、EPL 墓地、
--   62 条成就禁用。C++ 侧（Bracket_60_3_4=0）从未加载，18 个 Boss 模板等级 83
--   与 10 人侧整体和上游一致，不动。本文件按 azerothcore-wotlk/data/sql/base/db_world
--   基线逐行还原（整行比对后只改漂移字段/删模块行/补基线行），NFU 80 库交叉核对
--   Kel'Thuzad 25 掉落 ilvl 226 与基线一致。
--   裁定（2026-12-21）：
--     · MCC 坐骑掉落与商栈币行保留不动：30061→98618 炉石天马 4%、15989→168329 机轮车W型 2%、
--       15990→91028 月狼 3%、29991→116781 装甲霜狼 3%、四骑士箱 25193→94228 冰蓝原始恐角龙 100%，
--       商栈币 90100（29278/29448/29718/30061）；
--     · 模块遗留的经典萨菲隆引用表 910001/910002（T3 物品 23040-23050）删除；
--     · mapdifficulty_dbc ID 128（533 难度 1）40 人 → 25 人，与 wow-dbc MapDifficulty.dbc 同步；
--     · 地图 533 的 disables 行按裁定暂不删除（副本保持关闭）。
--   模块自带的 progression_recover_naxx_80*.sql 基于另一套状态，不作依据。
--   注意：mod-progression-system 的 Bracket_60_3_4 SQL 仍在模块目录里（配置开关为 0），
--   切勿再次手工应用，否则会把本文件的还原整体覆盖回 60 级版。
-- Database: db-world
-- ============================================================

-- ---- ① creature_template：模块改动字段回退为基线——16365 奥马里恩 / 16381 大法师 Archmage 的 gossip/脚本/标志位，25 人 Boss 与小怪的 lootid/mingold/maxgold 回到 WLK 基线（整行其余列不动） ----
UPDATE `creature_template` SET `gossip_menu_id` = 7215, `ScriptName` = '' WHERE `entry` = 16365;
UPDATE `creature_template` SET `gossip_menu_id` = 0, `npcflag` = 0, `unit_flags` = 0, `AIName` = '' WHERE `entry` = 16381;
UPDATE `creature_template` SET `lootid` = 100006 WHERE `entry` = 29241;
UPDATE `creature_template` SET `lootid` = 100006 WHERE `entry` = 29242;
UPDATE `creature_template` SET `lootid` = 100006 WHERE `entry` = 29243;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 11428, `maxgold` = 19048 WHERE `entry` = 29247;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 11450, `maxgold` = 19082 WHERE `entry` = 29248;
UPDATE `creature_template` SET `mingold` = 2250000, `maxgold` = 2750000 WHERE `entry` = 29249;
UPDATE `creature_template` SET `mingold` = 2345574, `maxgold` = 3909290 WHERE `entry` = 29268;
UPDATE `creature_template` SET `mingold` = 2548124, `maxgold` = 3114374 WHERE `entry` = 29278;
UPDATE `creature_template` SET `lootid` = 100006 WHERE `entry` = 29286;
UPDATE `creature_template` SET `mingold` = 2610000, `maxgold` = 3190000 WHERE `entry` = 29324;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 7596, `maxgold` = 9930 WHERE `entry` = 29347;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 9552, `maxgold` = 12482 WHERE `entry` = 29353;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 17046, `maxgold` = 17046 WHERE `entry` = 29356;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 4030, `maxgold` = 5272 WHERE `entry` = 29359;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 4452, `maxgold` = 5822 WHERE `entry` = 29362;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 3684, `maxgold` = 4820 WHERE `entry` = 29363;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 12958, `maxgold` = 16932 WHERE `entry` = 29371;
UPDATE `creature_template` SET `mingold` = 2567646, `maxgold` = 3138234 WHERE `entry` = 29373;
UPDATE `creature_template` SET `mingold` = 2520000, `maxgold` = 3080000 WHERE `entry` = 29417;
UPDATE `creature_template` SET `mingold` = 3027272, `maxgold` = 3700000 WHERE `entry` = 29448;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 29574;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 12102, `maxgold` = 15812 WHERE `entry` = 29575;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 22302, `maxgold` = 29132 WHERE `entry` = 29576;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 29601;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 29603;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 29608;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 29609;
UPDATE `creature_template` SET `mingold` = 2531304, `maxgold` = 3093818 WHERE `entry` = 29615;
UPDATE `creature_template` SET `mingold` = 2560908, `maxgold` = 3130000 WHERE `entry` = 29701;
UPDATE `creature_template` SET `mingold` = 2584284, `maxgold` = 3158570 WHERE `entry` = 29718;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 6746, `maxgold` = 8820 WHERE `entry` = 29823;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 8276, `maxgold` = 10818 WHERE `entry` = 29824;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 4962, `maxgold` = 6488 WHERE `entry` = 29825;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 3602, `maxgold` = 4712 WHERE `entry` = 29828;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 2326, `maxgold` = 3048 WHERE `entry` = 29831;
UPDATE `creature_template` SET `lootid` = 0 WHERE `entry` = 29833;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 3346, `maxgold` = 4380 WHERE `entry` = 29835;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 4452, `maxgold` = 5822 WHERE `entry` = 29837;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 9552, `maxgold` = 12482 WHERE `entry` = 29842;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 29852;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 9552, `maxgold` = 12482 WHERE `entry` = 29898;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 7766, `maxgold` = 10152 WHERE `entry` = 29899;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 8276, `maxgold` = 10818 WHERE `entry` = 29900;
UPDATE `creature_template` SET `mingold` = 2507204, `maxgold` = 3064362 WHERE `entry` = 29940;
UPDATE `creature_template` SET `mingold` = 1467702, `maxgold` = 1793858 WHERE `entry` = 29955;
UPDATE `creature_template` SET `mingold` = 493510, `maxgold` = 644476 WHERE `entry` = 29991;
UPDATE `creature_template` SET `mingold` = 2005510, `maxgold` = 2915676 WHERE `entry` = 30061;
UPDATE `creature_template` SET `lootid` = 100005 WHERE `entry` = 30075;
UPDATE `creature_template` SET `lootid` = 0 WHERE `entry` = 30087;
UPDATE `creature_template` SET `lootid` = 100005, `mingold` = 8022, `maxgold` = 10484 WHERE `entry` = 30097;
UPDATE `creature_template` SET `lootid` = 100006 WHERE `entry` = 30389;

-- ---- ② creature：删除模块新增的 2 个刷怪（奥马里恩 88811 / 大法师 88813） ----
DELETE FROM `creature` WHERE `guid` IN (88811, 88813);

-- ---- ③ creature_template_addon：删除 16381 模块新增行 ----
DELETE FROM `creature_template_addon` WHERE `entry` IN (16381);

-- ---- ④ creature_text：删除 16381 的 4 条模块台词 ----
DELETE FROM `creature_text` WHERE (`CreatureID`, `GroupID`, `ID`) IN ((16381, 0, 0), (16381, 1, 0), (16381, 2, 0), (16381, 3, 0));

-- ---- ⑤ smart_scripts：删除 16381 的 23 条模块 SmartAI ----
DELETE FROM `smart_scripts` WHERE (`entryorguid`, `source_type`, `id`) IN ((16381, 0, 0), (16381, 0, 1), (16381, 0, 2), (16381, 0, 3), (16381, 0, 4), (16381, 0, 5), (16381, 0, 6), (16381, 0, 7), (16381, 0, 8), (16381, 0, 9), (16381, 0, 10), (16381, 0, 11), (16381, 0, 12), (16381, 0, 13), (16381, 0, 14), (16381, 0, 15), (16381, 0, 16), (16381, 0, 17), (16381, 0, 18), (16381, 0, 19), (16381, 0, 20), (16381, 0, 22), (16381, 0, 23));

-- ---- ⑥ npc_text：删除模块 24401-24403，8507/8516 表情字段回退 ----
DELETE FROM `npc_text` WHERE `ID` IN (24401, 24402, 24403);
UPDATE `npc_text` SET `Probability0` = 0, `em0_1` = 6, `em0_5` = 1 WHERE `ID` = 8507;
UPDATE `npc_text` SET `Probability0` = 0, `em0_1` = 14, `em0_3` = 1, `em0_5` = 1 WHERE `ID` = 8516;

-- ---- ⑦ broadcast_text：模块改动的表情字段回退 ----
UPDATE `broadcast_text` SET `EmoteID1` = 6, `EmoteID3` = 1 WHERE `ID` = 12247;
UPDATE `broadcast_text` SET `EmoteID1` = 0 WHERE `ID` = 12258;
UPDATE `broadcast_text` SET `EmoteID1` = 14, `EmoteID2` = 1, `EmoteID3` = 1 WHERE `ID` = 12280;

-- ---- ⑧ gossip_menu：删除模块 7222-7229 / 7233 / 24401-24403（基线 7230-7232 未动） ----
DELETE FROM `gossip_menu` WHERE (`MenuID`, `TextID`) IN ((7222, 8523), (7223, 8522), (7224, 8521), (7225, 8520), (7226, 8519), (7227, 8518), (7228, 8517), (7233, 8529), (24401, 24401), (24402, 24402), (24403, 24403));

-- ---- ⑨ gossip_menu_option：删除模块 7222-7233 / 24400-24404 选项（基线 7230-7232 选项未动） ----
DELETE FROM `gossip_menu_option` WHERE (`MenuID`, `OptionID`) IN ((7222, 0), (7223, 0), (7224, 0), (7225, 0), (7226, 0), (7227, 0), (7228, 0), (7228, 1), (7233, 0), (24400, 1), (24401, 1), (24401, 2), (24401, 3), (24401, 4), (24401, 5), (24402, 1), (24402, 2), (24402, 3), (24402, 4), (24403, 1), (24403, 2), (24403, 3), (24403, 4), (24403, 5), (24403, 6), (24403, 7), (24404, 1), (24404, 2), (24404, 3), (24404, 4));

-- ---- ⑩ conditions：删除模块 5 行（28444 传送门需求 ×3、7228 埃提耶什 ×2） ----
DELETE FROM `conditions` WHERE (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionValue1`, `ConditionValue2`) IN ((15, 7228, 0, 0, 0, 2, 22727, 1), (15, 7228, 1, 0, 0, 2, 22727, 1), (17, 0, 28444, 0, 0, 8, 9121, 0), (17, 0, 28444, 0, 1, 8, 9122, 0), (17, 0, 28444, 0, 2, 8, 9123, 0));

-- ---- ⑪ quest_template：9033 计数与 6 条冰抗任务描述回到基线 ----
UPDATE `quest_template` SET `RequiredNpcOrGoCount3` = 5 WHERE `ID` = 9033;
UPDATE `quest_template` SET `QuestDescription` = 'Thanks to you and Omarion (May he rest in peace),\n I am now able to create Icebane bracers. All you need to do is bring me the materials and pay a small crafting fee.' WHERE `ID` = 9235;
UPDATE `quest_template` SET `QuestDescription` = 'Thanks to you and Omarion (May he rest in peace),\n I am now able to create an Icebane breastplate. All you need to do is bring me the materials and pay a small crafting fee.' WHERE `ID` = 9236;
UPDATE `quest_template` SET `QuestDescription` = 'Thanks to you and Omarion (May he rest in peace),\n I am now able to create Polar bracers. All you need to do is bring me the materials and pay a small crafting fee.' WHERE `ID` = 9241;
UPDATE `quest_template` SET `QuestDescription` = 'Thanks to you and Omarion (May he rest in peace),\n I am now able to create Polar gloves. All you need to do is bring me the materials and pay a small crafting fee.' WHERE `ID` = 9242;
UPDATE `quest_template` SET `QuestDescription` = 'Thanks to you and Omarion (May he rest in peace),\n I am now able to create Icy Scale gauntlets. All you need to do is bring me the materials and pay a small crafting fee.' WHERE `ID` = 9245;
UPDATE `quest_template` SET `QuestDescription` = 'Thanks to you and Omarion (May he rest in peace),\n I am now able to create an Icy Scale breastplate. All you need to do is bring me the materials and pay a small crafting fee.' WHERE `ID` = 9246;

-- ---- ⑫ quest_template_addon：T3 任务 AllowableClasses / PrevQuestID 回到基线 ----
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9054;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9055;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9056;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9057;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9058;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9059;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9060;
UPDATE `quest_template_addon` SET `AllowableClasses` = 8 WHERE `ID` = 9061;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9068;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9069;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9070;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9071;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9072;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9073;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9074;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9075;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9077;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9078;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9079;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9080;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9081;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9082;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9083;
UPDATE `quest_template_addon` SET `AllowableClasses` = 128 WHERE `ID` = 9084;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9086;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9087;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9088;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9089;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9090;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9091;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9092;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9093;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9095;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9096;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9097;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9098;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9099;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9100;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9101;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9102;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9103;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9104;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9105;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9106;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9107;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9108;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9109;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9110;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9111;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9112;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9113;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9114;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9115;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9116;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9117;
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` = 9118;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9232;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9234;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9235;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9236;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9237;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9238;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9239;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9240;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9241;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9242;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9243;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9244;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9245;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 9246;

-- ---- ⑬ creature_queststarter：删除模块 T3 职业给予者路由 74 行 ----
DELETE FROM `creature_queststarter` WHERE (`id`, `quest`) IN ((16112, 9034), (16112, 9036), (16112, 9037), (16112, 9038), (16112, 9039), (16112, 9040), (16112, 9041), (16112, 9042), (16112, 9229), (16112, 9230), (16113, 9111), (16113, 9112), (16113, 9113), (16113, 9114), (16113, 9115), (16113, 9116), (16113, 9117), (16113, 9118), (16115, 9043), (16115, 9044), (16115, 9046), (16115, 9047), (16115, 9048), (16115, 9049), (16115, 9050), (16116, 9095), (16116, 9096), (16116, 9097), (16116, 9098), (16116, 9099), (16116, 9100), (16116, 9101), (16116, 9102), (16132, 9054), (16132, 9055), (16132, 9056), (16132, 9057), (16132, 9058), (16132, 9059), (16132, 9060), (16132, 9061), (16133, 9103), (16133, 9104), (16133, 9105), (16133, 9106), (16133, 9107), (16133, 9108), (16133, 9109), (16133, 9110), (16134, 9068), (16134, 9069), (16134, 9070), (16134, 9071), (16134, 9072), (16134, 9073), (16134, 9074), (16134, 9075), (16134, 9077), (16134, 9078), (16134, 9079), (16134, 9080), (16134, 9081), (16134, 9082), (16134, 9083), (16134, 9084), (16135, 9086), (16135, 9087), (16135, 9088), (16135, 9089), (16135, 9090), (16135, 9091), (16135, 9092), (16135, 9093), (16376, 9232));

-- ---- ⑭ creature_questender：删除模块 T3 职业交付者路由 74 行 ----
DELETE FROM `creature_questender` WHERE (`id`, `quest`) IN ((16112, 9034), (16112, 9036), (16112, 9037), (16112, 9038), (16112, 9039), (16112, 9040), (16112, 9041), (16112, 9042), (16112, 9229), (16112, 9230), (16113, 9111), (16113, 9112), (16113, 9113), (16113, 9114), (16113, 9115), (16113, 9116), (16113, 9117), (16113, 9118), (16113, 9120), (16115, 9043), (16115, 9044), (16115, 9046), (16115, 9047), (16115, 9048), (16115, 9049), (16115, 9050), (16116, 9095), (16116, 9096), (16116, 9097), (16116, 9098), (16116, 9099), (16116, 9100), (16116, 9101), (16116, 9102), (16132, 9054), (16132, 9055), (16132, 9056), (16132, 9057), (16132, 9058), (16132, 9059), (16132, 9060), (16132, 9061), (16133, 9103), (16133, 9104), (16133, 9105), (16133, 9106), (16133, 9107), (16133, 9108), (16133, 9109), (16133, 9110), (16134, 9068), (16134, 9069), (16134, 9070), (16134, 9071), (16134, 9072), (16134, 9073), (16134, 9074), (16134, 9075), (16134, 9077), (16134, 9078), (16134, 9079), (16134, 9080), (16134, 9081), (16134, 9082), (16134, 9083), (16134, 9084), (16135, 9086), (16135, 9087), (16135, 9088), (16135, 9089), (16135, 9090), (16135, 9091), (16135, 9092), (16135, 9093));

-- ---- ⑮ disables：删除 62 条纳克成就禁用，恢复基线 71 条 T3「Deprecated quest」；地图禁用行（含 533）按裁定保留 ----
DELETE FROM `disables` WHERE (`sourceType`, `entry`) IN ((4, 382), (4, 389), (4, 390), (4, 391), (4, 392), (4, 393), (4, 394), (4, 3834), (4, 3835), (4, 3836), (4, 3837), (4, 3838), (4, 3839), (4, 3840), (4, 3841), (4, 3842), (4, 3843), (4, 3844), (4, 3845), (4, 3847), (4, 5227), (4, 7127), (4, 7129), (4, 7159), (4, 7160), (4, 7161), (4, 7162), (4, 7163), (4, 7164), (4, 7165), (4, 7166), (4, 7167), (4, 7168), (4, 7169), (4, 7170), (4, 7171), (4, 7172), (4, 7193), (4, 7538), (4, 7539), (4, 7540), (4, 7541), (4, 7542), (4, 7548), (4, 7549), (4, 7568), (4, 7569), (4, 7601), (4, 7603), (4, 7605), (4, 7606), (4, 7607), (4, 7611), (4, 7613), (4, 7615), (4, 7616), (4, 7619), (4, 7621), (4, 13233), (4, 13234), (4, 13235), (4, 13236), (1, 9034), (1, 9036), (1, 9037), (1, 9038), (1, 9039), (1, 9040), (1, 9041), (1, 9042), (1, 9043), (1, 9044), (1, 9046), (1, 9047), (1, 9048), (1, 9049), (1, 9050), (1, 9054), (1, 9055), (1, 9056), (1, 9057), (1, 9058), (1, 9059), (1, 9060), (1, 9061), (1, 9068), (1, 9069), (1, 9070), (1, 9071), (1, 9072), (1, 9073), (1, 9074), (1, 9075), (1, 9077), (1, 9078), (1, 9079), (1, 9080), (1, 9081), (1, 9082), (1, 9083));
DELETE FROM `disables` WHERE (`sourceType`, `entry`) IN ((1, 9084), (1, 9086), (1, 9087), (1, 9088), (1, 9089), (1, 9090), (1, 9091), (1, 9092), (1, 9093), (1, 9095), (1, 9096), (1, 9097), (1, 9098), (1, 9099), (1, 9100), (1, 9101), (1, 9102), (1, 9103), (1, 9104), (1, 9105), (1, 9106), (1, 9107), (1, 9108), (1, 9109), (1, 9110), (1, 9111), (1, 9112), (1, 9113), (1, 9114), (1, 9115), (1, 9116), (1, 9117), (1, 9118));
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 9034, 0, '', '', 'Deprecated quest: Dreadnaught Breastplate'),
(1, 9036, 0, '', '', 'Deprecated quest: Dreadnaught Legplates'),
(1, 9037, 0, '', '', 'Deprecated quest: Dreadnaught Helmet'),
(1, 9038, 0, '', '', 'Deprecated quest: Dreadnaught Pauldrons'),
(1, 9039, 0, '', '', 'Deprecated quest: Dreadnaught Sabatons'),
(1, 9040, 0, '', '', 'Deprecated quest: Dreadnaught Gauntlets'),
(1, 9041, 0, '', '', 'Deprecated quest: Dreadnaught Waistguard'),
(1, 9042, 0, '', '', 'Deprecated quest: Dreadnaught Bracers'),
(1, 9043, 0, '', '', 'Deprecated quest: Redemption Tunic'),
(1, 9044, 0, '', '', 'Deprecated quest: Redemption Legguards'),
(1, 9046, 0, '', '', 'Deprecated quest: Redemption Spaulders'),
(1, 9047, 0, '', '', 'Deprecated quest: Redemption Boots'),
(1, 9048, 0, '', '', 'Deprecated quest: Redemption Handguards'),
(1, 9049, 0, '', '', 'Deprecated quest: Redemption Girdle'),
(1, 9050, 0, '', '', 'Deprecated quest: Redemption Wristguards'),
(1, 9054, 0, '', '', 'Deprecated quest: Cryptstalker Tunic'),
(1, 9055, 0, '', '', 'Deprecated quest: Cryptstalker Legguards'),
(1, 9056, 0, '', '', 'Deprecated quest: Cryptstalker Headpiece'),
(1, 9057, 0, '', '', 'Deprecated quest: Cryptstalker Spaulders'),
(1, 9058, 0, '', '', 'Deprecated quest: Cryptstalker Boots');
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 9059, 0, '', '', 'Deprecated quest: Cryptstalker Handguards'),
(1, 9060, 0, '', '', 'Deprecated quest: Cryptstalker Girdle'),
(1, 9061, 0, '', '', 'Deprecated quest: Cryptstalker Wristguards'),
(1, 9068, 0, '', '', 'Deprecated quest: Earthshatter Tunic'),
(1, 9069, 0, '', '', 'Deprecated quest: Earthshatter Legguards'),
(1, 9070, 0, '', '', 'Deprecated quest: Earthshatter Headpiece'),
(1, 9071, 0, '', '', 'Deprecated quest: Earthshatter Spaulders'),
(1, 9072, 0, '', '', 'Deprecated quest: Earthshatter Boots'),
(1, 9073, 0, '', '', 'Deprecated quest: Earthshatter Handguards'),
(1, 9074, 0, '', '', 'Deprecated quest: Earthshatter Girdle'),
(1, 9075, 0, '', '', 'Deprecated quest: Earthshatter Wristguards'),
(1, 9077, 0, '', '', 'Deprecated quest: Bonescythe Breastplate'),
(1, 9078, 0, '', '', 'Deprecated quest: Bonescythe Legplates'),
(1, 9079, 0, '', '', 'Deprecated quest: Bonescythe Helmet'),
(1, 9080, 0, '', '', 'Deprecated quest: Bonescythe Pauldrons'),
(1, 9081, 0, '', '', 'Deprecated quest: Bonescythe Sabatons'),
(1, 9082, 0, '', '', 'Deprecated quest: Bonescythe Gauntlets'),
(1, 9083, 0, '', '', 'Deprecated quest: Bonescythe Waistguard'),
(1, 9084, 0, '', '', 'Deprecated quest: Bonescythe Bracers'),
(1, 9086, 0, '', '', 'Deprecated quest: Dreamwalker Tunic');
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 9087, 0, '', '', 'Deprecated quest: Dreamwalker Legguards'),
(1, 9088, 0, '', '', 'Deprecated quest: Dreamwalker Headpiece'),
(1, 9089, 0, '', '', 'Deprecated quest: Dreamwalker Spaulders'),
(1, 9090, 0, '', '', 'Deprecated quest: Dreamwalker Boots'),
(1, 9091, 0, '', '', 'Deprecated quest: Dreamwalker Handguards'),
(1, 9092, 0, '', '', 'Deprecated quest: Dreamwalker Girdle'),
(1, 9093, 0, '', '', 'Deprecated quest: Dreamwalker Wristguards'),
(1, 9095, 0, '', '', 'Deprecated quest: Frostfire Robe'),
(1, 9096, 0, '', '', 'Deprecated quest: Frostfire Leggings'),
(1, 9097, 0, '', '', 'Deprecated quest: Frostfire Circlet'),
(1, 9098, 0, '', '', 'Deprecated quest: Frostfire Shoulderpads'),
(1, 9099, 0, '', '', 'Deprecated quest: Frostfire Sandals'),
(1, 9100, 0, '', '', 'Deprecated quest: Frostfire Gloves'),
(1, 9101, 0, '', '', 'Deprecated quest: Frostfire Belt'),
(1, 9102, 0, '', '', 'Deprecated quest: Frostfire Bindings'),
(1, 9103, 0, '', '', 'Deprecated quest: Plagueheart Robe'),
(1, 9104, 0, '', '', 'Deprecated quest: Plagueheart Leggings'),
(1, 9105, 0, '', '', 'Deprecated quest: Plagueheart Circlet'),
(1, 9106, 0, '', '', 'Deprecated quest: Plagueheart Shoulderpads'),
(1, 9107, 0, '', '', 'Deprecated quest: Plagueheart Sandals');
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 9108, 0, '', '', 'Deprecated quest: Plagueheart Gloves'),
(1, 9109, 0, '', '', 'Deprecated quest: Plagueheart Belt'),
(1, 9110, 0, '', '', 'Deprecated quest: Plagueheart Bindings'),
(1, 9111, 0, '', '', 'Deprecated quest: Robe of Faith'),
(1, 9112, 0, '', '', 'Deprecated quest: Leggings of Faith'),
(1, 9113, 0, '', '', 'Deprecated quest: Circlet of Faith'),
(1, 9114, 0, '', '', 'Deprecated quest: Shoulderpads of Faith'),
(1, 9115, 0, '', '', 'Deprecated quest: Sandals of Faith'),
(1, 9116, 0, '', '', 'Deprecated quest: Gloves of Faith'),
(1, 9117, 0, '', '', 'Deprecated quest: Belt of Faith'),
(1, 9118, 0, '', '', 'Deprecated quest: Bindings of Faith');

-- ---- ⑯ creature_loot_template：25 人 Boss / 小怪 / 100005-100006 回到 WLK 基线；MCC 坐骑掉落与商栈币行保留 ----
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((16448, 4583), (16448, 4584), (16448, 5760), (16448, 7910), (16448, 18600), (16448, 22373), (16448, 22374), (16448, 22375), (16448, 22376), (16448, 23055), (16448, 23221), (16448, 23237), (16448, 24016), (16448, 24018), (16449, 5760), (16449, 7909), (16449, 7910), (16449, 12713), (16449, 12808), (16449, 14508), (16449, 15765), (16449, 22373), (16449, 22374), (16449, 22375), (16449, 22376), (16449, 22708), (16449, 23044), (16449, 23055), (16449, 23069), (16449, 23221), (16449, 23226), (16449, 23237), (16449, 23238), (16449, 23664), (16449, 23667), (16449, 23668), (16449, 24016), (16449, 24018), (16449, 24020), (29241, 1074), (29241, 4585), (29241, 5760), (29241, 7909), (29241, 7910), (29241, 12693), (29241, 12713), (29241, 12728), (29241, 14227), (29241, 14504), (29241, 14506), (29241, 14508), (29241, 15757), (29241, 15765), (29241, 16251), (29241, 17414), (29241, 17683), (29241, 18600), (29241, 19441), (29241, 22373), (29241, 22374), (29241, 22375), (29241, 22376), (29241, 22390), (29241, 22393), (29241, 22708), (29241, 22891), (29241, 23044), (29241, 23055), (29241, 23069), (29241, 23221), (29241, 23226), (29241, 23237), (29241, 23238), (29241, 23664), (29241, 23665), (29241, 23666), (29241, 23667), (29241, 23668), (29241, 24016), (29241, 24018), (29241, 24020), (29241, 24033), (29242, 1074), (29242, 4585), (29242, 5760), (29242, 7909), (29242, 7910), (29242, 12713), (29242, 13492), (29242, 14227), (29242, 14504), (29242, 14506), (29242, 14508), (29242, 15746), (29242, 16251), (29242, 16253), (29242, 17414), (29242, 17683), (29242, 18600), (29242, 19441));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29242, 22373), (29242, 22374), (29242, 22375), (29242, 22376), (29242, 22393), (29242, 22708), (29242, 22891), (29242, 23044), (29242, 23055), (29242, 23069), (29242, 23221), (29242, 23226), (29242, 23237), (29242, 23238), (29242, 23665), (29242, 23666), (29242, 23667), (29242, 23668), (29242, 24016), (29242, 24018), (29242, 24020), (29242, 24033), (29243, 1074), (29243, 4585), (29243, 5760), (29243, 7909), (29243, 7910), (29243, 14227), (29243, 14506), (29243, 16251), (29243, 17414), (29243, 18600), (29243, 19441), (29243, 22373), (29243, 22374), (29243, 22375), (29243, 22376), (29243, 22393), (29243, 22708), (29243, 22891), (29243, 23044), (29243, 23055), (29243, 23069), (29243, 23221), (29243, 23226), (29243, 23237), (29243, 23238), (29243, 23666), (29243, 23667), (29243, 23668), (29243, 24016), (29243, 24018), (29243, 24020), (29247, 5760), (29247, 7909), (29247, 7910), (29247, 12697), (29247, 12713), (29247, 14047), (29247, 14504), (29247, 14506), (29247, 14508), (29247, 15743), (29247, 15765), (29247, 16251), (29247, 17414), (29247, 17683), (29247, 18335), (29247, 18600), (29247, 19234), (29247, 19235), (29247, 19236), (29247, 19265), (29247, 19272), (29247, 19275), (29247, 19282), (29247, 22373), (29247, 22374), (29247, 22375), (29247, 22376), (29247, 22393), (29247, 22708), (29247, 22891), (29247, 23044), (29247, 23055), (29247, 23069), (29247, 23221), (29247, 23226), (29247, 23237), (29247, 23238), (29247, 23663), (29247, 23665), (29247, 23666), (29247, 23667), (29247, 23668), (29247, 24016), (29247, 24018), (29247, 24020), (29247, 24033), (29248, 5760));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29248, 7909), (29248, 7910), (29248, 12694), (29248, 12704), (29248, 14047), (29248, 14494), (29248, 14498), (29248, 14499), (29248, 14504), (29248, 14506), (29248, 14508), (29248, 15765), (29248, 16251), (29248, 17414), (29248, 17683), (29248, 18335), (29248, 18600), (29248, 19233), (29248, 19235), (29248, 19264), (29248, 19265), (29248, 19272), (29248, 19275), (29248, 19282), (29248, 19284), (29248, 22373), (29248, 22374), (29248, 22375), (29248, 22376), (29248, 22393), (29248, 22708), (29248, 22891), (29248, 23044), (29248, 23055), (29248, 23069), (29248, 23221), (29248, 23226), (29248, 23237), (29248, 23238), (29248, 23664), (29248, 23665), (29248, 23666), (29248, 23667), (29248, 23668), (29248, 24016), (29248, 24018), (29248, 24020), (29249, 22726), (29249, 34098), (29249, 34137), (29268, 22726), (29268, 34137), (29268, 34138), (29278, 22726), (29278, 34040), (29278, 34139), (29286, 1074), (29286, 4585), (29286, 5760), (29286, 7909), (29286, 7910), (29286, 14227), (29286, 14511), (29286, 16245), (29286, 16251), (29286, 19441), (29286, 22373), (29286, 22374), (29286, 22375), (29286, 22376), (29286, 22708), (29286, 23055), (29286, 23069), (29286, 23221), (29286, 23237), (29286, 23238), (29286, 23664), (29286, 23665), (29286, 23666), (29324, 22726), (29324, 34100), (29324, 34140), (29347, 5760), (29347, 7909), (29347, 7910), (29347, 12704), (29347, 12713), (29347, 12808), (29347, 13490), (29347, 14491), (29347, 14504), (29347, 15765), (29347, 16251), (29347, 17414), (29347, 17683), (29347, 18600), (29347, 22373), (29347, 22374), (29347, 22375), (29347, 22376));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29347, 22393), (29347, 22708), (29347, 22891), (29347, 23044), (29347, 23055), (29347, 23069), (29347, 23221), (29347, 23226), (29347, 23237), (29347, 23238), (29347, 23663), (29347, 23664), (29347, 23665), (29347, 23666), (29347, 23667), (29347, 23668), (29347, 24016), (29347, 24018), (29347, 24020), (29353, 5760), (29353, 7909), (29353, 7910), (29353, 12695), (29353, 12808), (29353, 14491), (29353, 14504), (29353, 14506), (29353, 14508), (29353, 15746), (29353, 15757), (29353, 15765), (29353, 16245), (29353, 16251), (29353, 17683), (29353, 18600), (29353, 22373), (29353, 22374), (29353, 22375), (29353, 22376), (29353, 22891), (29353, 23044), (29353, 23055), (29353, 23069), (29353, 23221), (29353, 23226), (29353, 23237), (29353, 23238), (29353, 23663), (29353, 23664), (29353, 23665), (29353, 23666), (29353, 23668), (29353, 24016), (29353, 24018), (29353, 24020), (29353, 24033), (29359, 5760), (29359, 7909), (29359, 7910), (29359, 12713), (29359, 12808), (29359, 16251), (29359, 22373), (29359, 22374), (29359, 22375), (29359, 22376), (29359, 22708), (29359, 23044), (29359, 23055), (29359, 23069), (29359, 23221), (29359, 23226), (29359, 23237), (29359, 23238), (29359, 23664), (29359, 24016), (29359, 24018), (29359, 24020), (29362, 5760), (29362, 7909), (29362, 7910), (29362, 12693), (29362, 12713), (29362, 14047), (29362, 14504), (29362, 14508), (29362, 15765), (29362, 16251), (29362, 17683), (29362, 18335), (29362, 19233), (29362, 19234), (29362, 19265), (29362, 19272), (29362, 19273), (29362, 19281), (29362, 19284), (29362, 22373), (29362, 22374), (29362, 22375));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29362, 22376), (29362, 22708), (29362, 22891), (29362, 23044), (29362, 23055), (29362, 23069), (29362, 23221), (29362, 23226), (29362, 23237), (29362, 23238), (29362, 23663), (29362, 23664), (29362, 23666), (29362, 23667), (29362, 23668), (29362, 24016), (29362, 24018), (29362, 24020), (29363, 4500), (29363, 5759), (29363, 7909), (29363, 7910), (29363, 12694), (29363, 12695), (29363, 14047), (29363, 14492), (29363, 17414), (29363, 17683), (29363, 18335), (29363, 19234), (29363, 19263), (29363, 22373), (29363, 22374), (29363, 22375), (29363, 22376), (29363, 22708), (29363, 23044), (29363, 23055), (29363, 23069), (29363, 23221), (29363, 23226), (29363, 23237), (29363, 23238), (29363, 23664), (29363, 23665), (29363, 23666), (29363, 23667), (29363, 23668), (29363, 24016), (29363, 24018), (29363, 24033), (29371, 5760), (29371, 7909), (29371, 7910), (29371, 12808), (29371, 17414), (29371, 17683), (29371, 18600), (29371, 22373), (29371, 22374), (29371, 22375), (29371, 22376), (29371, 23044), (29371, 23055), (29371, 23069), (29371, 23221), (29371, 23226), (29371, 23237), (29371, 23238), (29371, 23664), (29371, 23666), (29371, 23668), (29371, 24016), (29371, 24018), (29371, 24020), (29373, 34100), (29373, 34141), (29417, 3412), (29417, 34383), (29448, 22726), (29448, 34143), (29448, 34380), (29574, 5760), (29574, 7909), (29574, 7910), (29574, 12713), (29574, 12808), (29574, 14504), (29574, 14506), (29574, 14508), (29574, 15755), (29574, 15757), (29574, 15765), (29574, 16251), (29574, 17414), (29574, 17683), (29574, 22373), (29574, 22374), (29574, 22375), (29574, 22376));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29574, 22393), (29574, 22708), (29574, 23044), (29574, 23055), (29574, 23069), (29574, 23221), (29574, 23226), (29574, 23237), (29574, 23238), (29574, 23666), (29574, 23667), (29574, 23668), (29574, 24016), (29574, 24018), (29574, 24020), (29576, 5760), (29576, 7909), (29576, 7910), (29576, 12704), (29576, 12713), (29576, 12728), (29576, 12808), (29576, 14489), (29576, 14498), (29576, 14504), (29576, 14506), (29576, 14508), (29576, 16051), (29576, 16251), (29576, 17414), (29576, 17683), (29576, 22373), (29576, 22374), (29576, 22375), (29576, 22376), (29576, 22708), (29576, 22891), (29576, 23044), (29576, 23055), (29576, 23069), (29576, 23221), (29576, 23226), (29576, 23237), (29576, 23238), (29576, 23663), (29576, 23665), (29576, 23666), (29576, 23667), (29576, 23668), (29576, 24016), (29576, 24018), (29576, 24020), (29615, 22726), (29615, 34042), (29615, 34147), (29701, 22726), (29701, 34042), (29701, 34148), (29718, 22726), (29718, 34149), (29718, 34381), (29824, 5760), (29824, 7909), (29824, 7910), (29824, 14047), (29824, 14489), (29824, 14504), (29824, 14506), (29824, 14508), (29824, 15755), (29824, 15765), (29824, 17414), (29824, 17683), (29824, 18335), (29824, 18600), (29824, 19233), (29824, 19265), (29824, 19272), (29824, 19273), (29824, 19281), (29824, 22373), (29824, 22374), (29824, 22375), (29824, 22376), (29824, 22708), (29824, 22891), (29824, 23044), (29824, 23055), (29824, 23069), (29824, 23221), (29824, 23226), (29824, 23237), (29824, 23238), (29824, 23663), (29824, 23664), (29824, 23665), (29824, 23666), (29824, 23667), (29824, 23668), (29824, 24016));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29824, 24018), (29824, 24020), (29824, 24033), (29825, 5760), (29825, 7909), (29825, 7910), (29825, 12713), (29825, 12808), (29825, 14504), (29825, 14506), (29825, 14508), (29825, 16251), (29825, 17683), (29825, 22373), (29825, 22374), (29825, 22375), (29825, 22376), (29825, 22393), (29825, 22708), (29825, 23044), (29825, 23055), (29825, 23069), (29825, 23221), (29825, 23226), (29825, 23237), (29825, 23238), (29825, 23664), (29825, 23666), (29825, 24016), (29825, 24018), (29825, 24020), (29828, 5760), (29828, 7909), (29828, 7910), (29828, 12808), (29828, 14496), (29828, 14506), (29828, 14508), (29828, 15765), (29828, 17414), (29828, 17683), (29828, 18600), (29828, 22373), (29828, 22374), (29828, 22375), (29828, 22376), (29828, 22708), (29828, 23044), (29828, 23055), (29828, 23069), (29828, 23221), (29828, 23226), (29828, 23237), (29828, 23238), (29828, 23664), (29828, 23665), (29828, 23666), (29828, 23667), (29828, 23668), (29828, 24016), (29828, 24018), (29828, 24020), (29828, 24033), (29831, 5760), (29831, 7909), (29831, 7910), (29831, 12713), (29831, 14047), (29831, 14506), (29831, 14508), (29831, 15755), (29831, 15765), (29831, 17683), (29831, 18335), (29831, 19234), (29831, 19236), (29831, 19274), (29831, 19283), (29831, 22373), (29831, 22374), (29831, 22375), (29831, 22376), (29831, 22389), (29831, 22708), (29831, 22891), (29831, 23044), (29831, 23055), (29831, 23069), (29831, 23221), (29831, 23226), (29831, 23237), (29831, 23238), (29831, 23665), (29831, 23667), (29831, 24016), (29831, 24018), (29831, 24020), (29831, 24033), (29833, 7910), (29833, 14047));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29833, 19236), (29833, 22373), (29833, 22374), (29833, 22375), (29833, 22376), (29833, 22708), (29833, 23055), (29833, 23666), (29833, 24016), (29833, 24018), (29833, 24020), (29835, 5760), (29835, 7909), (29835, 7910), (29835, 12694), (29835, 12713), (29835, 12808), (29835, 14504), (29835, 14506), (29835, 14508), (29835, 14509), (29835, 15765), (29835, 16251), (29835, 17414), (29835, 17683), (29835, 18600), (29835, 22373), (29835, 22374), (29835, 22375), (29835, 22376), (29835, 22390), (29835, 22393), (29835, 22708), (29835, 22891), (29835, 23044), (29835, 23055), (29835, 23069), (29835, 23221), (29835, 23226), (29835, 23237), (29835, 23238), (29835, 23665), (29835, 23667), (29835, 23668), (29835, 24016), (29835, 24018), (29835, 24020), (29837, 5760), (29837, 7909), (29837, 7910), (29837, 13490), (29837, 14047), (29837, 14496), (29837, 14506), (29837, 14508), (29837, 15765), (29837, 16251), (29837, 17414), (29837, 17683), (29837, 18335), (29837, 19236), (29837, 19262), (29837, 19283), (29837, 22373), (29837, 22374), (29837, 22375), (29837, 22376), (29837, 22393), (29837, 22708), (29837, 23044), (29837, 23055), (29837, 23069), (29837, 23221), (29837, 23226), (29837, 23237), (29837, 23238), (29837, 23668), (29837, 24016), (29837, 24018), (29837, 24020), (29842, 5760), (29842, 7909), (29842, 7910), (29842, 12695), (29842, 12713), (29842, 14047), (29842, 14506), (29842, 14508), (29842, 15757), (29842, 15765), (29842, 17414), (29842, 17683), (29842, 18335), (29842, 18600), (29842, 19235), (29842, 19262), (29842, 19265), (29842, 19274), (29842, 19281), (29842, 19282));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29842, 22373), (29842, 22374), (29842, 22375), (29842, 22376), (29842, 22393), (29842, 22708), (29842, 22891), (29842, 23044), (29842, 23055), (29842, 23069), (29842, 23221), (29842, 23226), (29842, 23237), (29842, 23238), (29842, 23663), (29842, 23665), (29842, 23666), (29842, 23667), (29842, 23668), (29842, 24016), (29842, 24018), (29842, 24020), (29852, 5760), (29852, 7909), (29852, 7910), (29852, 12697), (29852, 12704), (29852, 12713), (29852, 12808), (29852, 14506), (29852, 14508), (29852, 15765), (29852, 17414), (29852, 18600), (29852, 22373), (29852, 22374), (29852, 22375), (29852, 22376), (29852, 22393), (29852, 22708), (29852, 23044), (29852, 23055), (29852, 23069), (29852, 23221), (29852, 23226), (29852, 23237), (29852, 23238), (29852, 23663), (29852, 23665), (29852, 23668), (29852, 24016), (29852, 24018), (29852, 24020), (29898, 7909), (29898, 7910), (29898, 12713), (29898, 12808), (29898, 17414), (29898, 22373), (29898, 22374), (29898, 22375), (29898, 22376), (29898, 22708), (29898, 23055), (29898, 23237), (29898, 23238), (29898, 23665), (29898, 23668), (29899, 5760), (29899, 7909), (29899, 7910), (29899, 12695), (29899, 12808), (29899, 14504), (29899, 22373), (29899, 22374), (29899, 22375), (29899, 22376), (29899, 23055), (29899, 23238), (29900, 12808), (29900, 18600), (29900, 22373), (29900, 22374), (29900, 22375), (29900, 22376), (29900, 23044), (29900, 23055), (29900, 23221), (29900, 23237), (29940, 22726), (29940, 34102), (29940, 34144), (29955, 22726), (29955, 34102), (29955, 34145), (29991, 34101), (29991, 34135), (29991, 910001), (29991, 910002));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((30061, 22520), (30061, 22733), (30061, 22798), (30061, 22799), (30061, 22802), (30061, 22812), (30061, 22819), (30061, 22821), (30061, 23053), (30061, 23054), (30061, 23056), (30061, 23057), (30061, 23577), (30061, 34136), (30097, 5760), (30097, 7909), (30097, 7910), (30097, 12694), (30097, 12713), (30097, 12720), (30097, 12808), (30097, 14506), (30097, 14508), (30097, 15765), (30097, 16251), (30097, 17414), (30097, 17683), (30097, 18600), (30097, 22373), (30097, 22374), (30097, 22375), (30097, 22376), (30097, 22393), (30097, 22708), (30097, 23044), (30097, 23055), (30097, 23069), (30097, 23221), (30097, 23226), (30097, 23237), (30097, 23238), (30389, 1074), (30389, 4585), (30389, 5760), (30389, 7909), (30389, 7910), (30389, 14227), (30389, 14504), (30389, 14506), (30389, 17683), (30389, 19441), (30389, 22373), (30389, 22374), (30389, 22375), (30389, 22376), (30389, 22708), (30389, 23055), (30389, 23069), (30389, 23226), (30389, 23237), (30389, 23665), (30389, 23666), (30389, 23667), (30389, 24016), (30389, 24018), (29249, 1), (29249, 45912), (29249, 47241), (29268, 1), (29268, 45912), (29268, 47241), (29278, 1), (29278, 45912), (29278, 47241), (29324, 1), (29324, 45912), (29324, 47241), (29373, 1), (29373, 45912), (29417, 1), (29417, 2), (29417, 45912), (29448, 1), (29448, 2), (29448, 45912), (29448, 47241), (29615, 1), (29615, 45912), (29615, 47241), (29701, 1), (29701, 45912), (29701, 47241), (29718, 1), (29718, 2), (29718, 45912), (29718, 47241), (29940, 1), (29940, 45912), (29940, 47241), (29955, 1));
DELETE FROM `creature_loot_template` WHERE (`Entry`, `Item`) IN ((29955, 45912), (29955, 47241), (29991, 1), (29991, 44577), (29991, 45912), (29991, 47241), (30061, 1), (30061, 2), (30061, 45912), (30061, 47241), (100005, 1), (100006, 1), (100006, 42253), (100006, 44758), (100006, 44759));
UPDATE `creature_loot_template` SET `Chance` = 100, `Comment` = 'Grobbulus (1) - Emblem of Triumph' WHERE `Entry` = 29373 AND `Item` = 47241;
UPDATE `creature_loot_template` SET `Chance` = 100, `Comment` = 'Gluth (1) - Emblem of Triumph' WHERE `Entry` = 29417 AND `Item` = 47241;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(29249, 1, 34137, 100, 0, 1, 0, 1, 1, 'Anub\'Rekhan (1) - (ReferenceTable)'),
(29249, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Anub\'Rekhan (1) - Book of Glyph Mastery'),
(29249, 47241, 0, 100, 0, 1, 0, 1, 1, 'Anub\'Rekhan (1) - Emblem of Triumph'),
(29268, 1, 34138, 100, 0, 1, 0, 1, 1, 'Grand Widow Faerlina (1) - (ReferenceTable)'),
(29268, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Grand Widow Faerlina (1) - Book of Glyph Mastery'),
(29268, 47241, 0, 100, 0, 1, 0, 1, 1, 'Grand Widow Faerlina (1) - Emblem of Triumph'),
(29278, 1, 34139, 100, 0, 1, 0, 1, 1, 'Maexxna (1) - (ReferenceTable)'),
(29278, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Maexxna (1) - Book of Glyph Mastery'),
(29278, 47241, 0, 100, 0, 1, 0, 1, 1, 'Maexxna (1) - Emblem of Triumph'),
(29324, 1, 34140, 100, 0, 1, 0, 1, 1, 'Patchwerk (1) - (ReferenceTable)'),
(29324, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Patchwerk (1) - Book of Glyph Mastery'),
(29324, 47241, 0, 100, 0, 1, 0, 1, 1, 'Patchwerk (1) - Emblem of Triumph'),
(29373, 1, 34141, 100, 0, 1, 0, 1, 1, 'Grobbulus (1) - (ReferenceTable)'),
(29373, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Grobbulus (1) - Book of Glyph Mastery'),
(29417, 1, 34142, 100, 0, 1, 0, 2, 2, 'Gluth (1) - (ReferenceTable)'),
(29417, 2, 34383, 100, 0, 1, 0, 2, 2, 'Gluth (1) - (ReferenceTable)'),
(29417, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Gluth (1) - Book of Glyph Mastery'),
(29448, 1, 34143, 100, 0, 1, 0, 2, 2, 'Thaddius (1) - (ReferenceTable)'),
(29448, 2, 34380, 100, 0, 1, 0, 2, 2, 'Thaddius (1) - (ReferenceTable)'),
(29448, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Thaddius (1) - Book of Glyph Mastery');
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(29448, 47241, 0, 100, 0, 1, 0, 1, 1, 'Thaddius (1) - Emblem of Triumph'),
(29615, 1, 34147, 100, 0, 1, 0, 1, 1, 'Noth the Plaguebringer (1) - (ReferenceTable)'),
(29615, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Noth the Plaguebringer (1) - Book of Glyph Mastery'),
(29615, 47241, 0, 100, 0, 1, 0, 1, 1, 'Noth the Plaguebringer (1) - Emblem of Triumph'),
(29701, 1, 34148, 100, 0, 1, 0, 1, 1, 'Heigan the Unclean (1) - (ReferenceTable)'),
(29701, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Heigan the Unclean (1) - Book of Glyph Mastery'),
(29701, 47241, 0, 100, 0, 1, 0, 1, 1, 'Heigan the Unclean (1) - Emblem of Triumph'),
(29718, 1, 34149, 100, 0, 1, 0, 2, 2, 'Loatheb (1) - (ReferenceTable)'),
(29718, 2, 34381, 100, 0, 1, 0, 2, 2, 'Loatheb (1) - (ReferenceTable)'),
(29718, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Loatheb (1) - Book of Glyph Mastery'),
(29718, 47241, 0, 100, 0, 1, 0, 1, 1, 'Loatheb (1) - Emblem of Triumph'),
(29940, 1, 34144, 100, 0, 1, 0, 1, 1, 'Instructor Razuvious (1) - (ReferenceTable)'),
(29940, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Instructor Razuvious (1) - Book of Glyph Mastery'),
(29940, 47241, 0, 100, 0, 1, 0, 1, 1, 'Instructor Razuvious (1) - Emblem of Triumph'),
(29955, 1, 34145, 100, 0, 1, 0, 1, 1, 'Gothik the Harvester (1) - (ReferenceTable)'),
(29955, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Gothik the Harvester (1) - Book of Glyph Mastery'),
(29955, 47241, 0, 100, 0, 1, 0, 1, 1, 'Gothik the Harvester (1) - Emblem of Triumph'),
(29991, 1, 34135, 100, 0, 1, 0, 4, 4, 'Sapphiron (1) - (ReferenceTable)'),
(29991, 44577, 0, 100, 0, 1, 0, 1, 1, 'Sapphiron (1) - Heroic Key to the Focusing Iris'),
(29991, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Sapphiron (1) - Book of Glyph Mastery');
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(29991, 47241, 0, 100, 0, 1, 0, 1, 1, 'Sapphiron (1) - Emblem of Triumph'),
(30061, 1, 34136, 100, 0, 1, 0, 3, 3, 'Kel\'Thuzad (1) - (ReferenceTable)'),
(30061, 2, 34133, 100, 0, 1, 1, 2, 2, 'Kel\'Thuzad (1) - (ReferenceTable)'),
(30061, 45912, 0, 0.1, 0, 1, 0, 1, 1, 'Kel\'Thuzad (1) - Book of Glyph Mastery'),
(30061, 47241, 0, 100, 0, 1, 0, 2, 2, 'Kel\'Thuzad (1) - Emblem of Triumph'),
(100005, 1, 35085, 100, 0, 1, 0, 1, 1, 'Naxxramas Cultist (1) - (ReferenceTable)'),
(100006, 1, 35085, 100, 0, 1, 0, 1, 1, 'Carrion Spinner (1) - (ReferenceTable)'),
(100006, 42253, 0, 18, 0, 1, 1, 1, 3, 'Carrion Spinner (1) - Iceweb Spider Silk'),
(100006, 44758, 0, 70, 0, 1, 1, 2, 4, 'Carrion Spinner (1) - Icy Spinneret'),
(100006, 44759, 0, 12, 0, 1, 1, 2, 3, 'Carrion Spinner (1) - Acid-Drenched Fangs');

-- ---- ⑰ reference_loot_template：24 个 34xxx 引用表回到 WLK 基线（模块覆盖成经典 T3），删除 10 条模块行 ----
DELETE FROM `reference_loot_template` WHERE (`Entry`, `Item`) IN ((34040, 22357), (34040, 22364), (34040, 22371), (34042, 22356), (34042, 22363), (34042, 22370), (34098, 22935), (34098, 22936), (34098, 22937), (34098, 22938), (34098, 22939), (34100, 22354), (34100, 22361), (34100, 22368), (34101, 23545), (34101, 23547), (34102, 22358), (34102, 22365), (34102, 22372), (34135, 23548), (34135, 23549), (34136, 23059), (34136, 23060), (34136, 23061), (34136, 23062), (34136, 23063), (34136, 23064), (34136, 23065), (34136, 23066), (34136, 23067), (34137, 22355), (34137, 22362), (34137, 22369), (34138, 22806), (34138, 22940), (34138, 22941), (34138, 22942), (34138, 22943), (34139, 22804), (34139, 22807), (34139, 22947), (34139, 22954), (34139, 23220), (34140, 22815), (34140, 22818), (34140, 22820), (34140, 22960), (34140, 22961), (34141, 22803), (34141, 22810), (34141, 22967), (34141, 22968), (34141, 22988), (34143, 22801), (34143, 22808), (34143, 23000), (34143, 23001), (34143, 23070), (34144, 23004), (34144, 23009), (34144, 23014), (34144, 23017), (34144, 23018), (34144, 23219), (34145, 23020), (34145, 23021), (34145, 23023), (34145, 23032), (34145, 23073), (34146, 22691), (34146, 22809), (34146, 22811), (34146, 23025), (34146, 23027), (34146, 23071), (34147, 22816), (34147, 23005), (34147, 23006), (34147, 23028), (34147, 23029), (34147, 23030), (34147, 23031), (34148, 23019), (34148, 23033), (34148, 23035), (34148, 23036), (34148, 23068), (34149, 22352), (34149, 22359), (34149, 22366), (34380, 22353), (34380, 22360), (34380, 22367), (34381, 22800), (34381, 23037), (34381, 23038), (34381, 23039), (34381, 23042), (34382, 22349), (34382, 22350));
DELETE FROM `reference_loot_template` WHERE (`Entry`, `Item`) IN ((34382, 22351), (34383, 22813), (34383, 22981), (34383, 22983), (34383, 22994), (34383, 23075), (34040, 39221), (34040, 39224), (34040, 39225), (34040, 39226), (34040, 39228), (34040, 39229), (34040, 39230), (34040, 39231), (34040, 39232), (34040, 39233), (34042, 39234), (34042, 39235), (34042, 39236), (34042, 39237), (34042, 39239), (34042, 39240), (34042, 39241), (34042, 39242), (34042, 39243), (34042, 39244), (34098, 39139), (34098, 39140), (34098, 39141), (34098, 39146), (34098, 39188), (34098, 39189), (34098, 39190), (34098, 39191), (34098, 39192), (34098, 39193), (34100, 39261), (34100, 39262), (34100, 39267), (34100, 39270), (34100, 39271), (34100, 39272), (34100, 39273), (34100, 39274), (34100, 39275), (34101, 39276), (34101, 39277), (34101, 39278), (34101, 39279), (34101, 39280), (34101, 39281), (34101, 39282), (34101, 39283), (34101, 39284), (34101, 39285), (34102, 39296), (34102, 39297), (34102, 39298), (34102, 39299), (34102, 39306), (34102, 39307), (34102, 39308), (34102, 39309), (34102, 39310), (34102, 39311), (34133, 40631), (34133, 40632), (34133, 40633), (34135, 40362), (34135, 40363), (34135, 40365), (34135, 40366), (34135, 40367), (34135, 40368), (34135, 40369), (34135, 40370), (34135, 40371), (34135, 40372), (34135, 40373), (34135, 40374), (34135, 40375), (34135, 40376), (34135, 40377), (34135, 40378), (34135, 40379), (34135, 40380), (34135, 40381), (34135, 40382), (34136, 40383), (34136, 40384), (34136, 40385), (34136, 40386), (34136, 40387), (34136, 40388), (34136, 40395), (34136, 40396), (34136, 40398), (34136, 40399), (34136, 40400), (34136, 40401));
DELETE FROM `reference_loot_template` WHERE (`Entry`, `Item`) IN ((34136, 40402), (34136, 40403), (34136, 40405), (34137, 39701), (34137, 39702), (34137, 39703), (34137, 39704), (34137, 39706), (34137, 39712), (34137, 39714), (34137, 39716), (34137, 39717), (34137, 39718), (34137, 39719), (34137, 39720), (34137, 39721), (34137, 39722), (34137, 40064), (34137, 40065), (34137, 40069), (34137, 40071), (34137, 40074), (34137, 40075), (34137, 40080), (34137, 40107), (34137, 40108), (34138, 39723), (34138, 39724), (34138, 39725), (34138, 39726), (34138, 39727), (34138, 39728), (34138, 39729), (34138, 39730), (34138, 39731), (34138, 39732), (34138, 39733), (34138, 39734), (34138, 39735), (34138, 39756), (34138, 39757), (34138, 40064), (34138, 40065), (34138, 40069), (34138, 40071), (34138, 40074), (34138, 40075), (34138, 40080), (34138, 40107), (34138, 40108), (34139, 39758), (34139, 39759), (34139, 39760), (34139, 39761), (34139, 39762), (34139, 39763), (34139, 39764), (34139, 39765), (34139, 39766), (34139, 39767), (34139, 39768), (34139, 40060), (34139, 40061), (34139, 40062), (34139, 40063), (34139, 40250), (34139, 40251), (34139, 40252), (34139, 40253), (34139, 40254), (34139, 40255), (34139, 40256), (34139, 40257), (34139, 40258), (34140, 40064), (34140, 40065), (34140, 40069), (34140, 40071), (34140, 40074), (34140, 40075), (34140, 40080), (34140, 40107), (34140, 40108), (34140, 40259), (34140, 40260), (34140, 40261), (34140, 40262), (34140, 40263), (34140, 40264), (34140, 40265), (34140, 40266), (34140, 40267), (34140, 40268), (34140, 40269), (34140, 40270), (34140, 40271), (34140, 40272), (34140, 40273), (34141, 40250), (34141, 40251));
DELETE FROM `reference_loot_template` WHERE (`Entry`, `Item`) IN ((34141, 40252), (34141, 40253), (34141, 40254), (34141, 40255), (34141, 40256), (34141, 40257), (34141, 40258), (34141, 40274), (34141, 40275), (34141, 40277), (34141, 40278), (34141, 40279), (34141, 40280), (34141, 40281), (34141, 40282), (34141, 40283), (34141, 40284), (34141, 40285), (34141, 40287), (34141, 40288), (34141, 40289), (34141, 40351), (34143, 40294), (34143, 40296), (34143, 40297), (34143, 40298), (34143, 40299), (34143, 40300), (34143, 40301), (34143, 40302), (34143, 40303), (34143, 40304), (34144, 40064), (34144, 40065), (34144, 40069), (34144, 40071), (34144, 40074), (34144, 40075), (34144, 40080), (34144, 40107), (34144, 40108), (34144, 40305), (34144, 40306), (34144, 40315), (34144, 40316), (34144, 40317), (34144, 40318), (34144, 40319), (34144, 40320), (34144, 40321), (34144, 40322), (34144, 40323), (34144, 40324), (34144, 40325), (34144, 40326), (34144, 40327), (34145, 40250), (34145, 40251), (34145, 40252), (34145, 40253), (34145, 40254), (34145, 40255), (34145, 40256), (34145, 40257), (34145, 40258), (34145, 40328), (34145, 40329), (34145, 40330), (34145, 40331), (34145, 40332), (34145, 40333), (34145, 40334), (34145, 40335), (34145, 40336), (34145, 40337), (34145, 40338), (34145, 40339), (34145, 40340), (34145, 40341), (34145, 40342), (34146, 40286), (34146, 40343), (34146, 40344), (34146, 40345), (34146, 40346), (34146, 40347), (34146, 40348), (34146, 40349), (34146, 40350), (34146, 40352), (34147, 40064), (34147, 40065), (34147, 40069), (34147, 40071), (34147, 40074), (34147, 40075), (34147, 40080), (34147, 40107), (34147, 40108), (34147, 40184));
DELETE FROM `reference_loot_template` WHERE (`Entry`, `Item`) IN ((34147, 40185), (34147, 40186), (34147, 40187), (34147, 40188), (34147, 40189), (34147, 40190), (34147, 40191), (34147, 40192), (34147, 40193), (34147, 40196), (34147, 40197), (34147, 40198), (34147, 40200), (34147, 40602), (34148, 40201), (34148, 40203), (34148, 40204), (34148, 40205), (34148, 40206), (34148, 40207), (34148, 40208), (34148, 40209), (34148, 40210), (34148, 40233), (34148, 40234), (34148, 40235), (34148, 40236), (34148, 40237), (34148, 40238), (34148, 40250), (34148, 40251), (34148, 40252), (34148, 40253), (34148, 40254), (34148, 40255), (34148, 40256), (34148, 40257), (34148, 40258), (34149, 40239), (34149, 40240), (34149, 40241), (34149, 40242), (34149, 40243), (34149, 40244), (34149, 40245), (34149, 40246), (34149, 40247), (34149, 40249), (34380, 40634), (34380, 40635), (34380, 40636), (34381, 40637), (34381, 40638), (34381, 40639), (34382, 40625), (34382, 40626), (34382, 40627), (34383, 40625), (34383, 40626), (34383, 40627), (34383, 40634), (34383, 40635), (34383, 40636), (34383, 40637), (34383, 40638), (34383, 40639));
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34040, 39221, 0, 0, 0, 1, 1, 1, 1, 'Wraith Spear'),
(34040, 39224, 0, 0, 0, 1, 1, 1, 1, 'Leggings of Discord'),
(34040, 39225, 0, 0, 0, 1, 1, 1, 1, 'Cloak of Armed Strife'),
(34040, 39226, 0, 0, 0, 1, 1, 1, 1, 'Maexxna\'s Femur'),
(34040, 39228, 0, 0, 0, 1, 1, 1, 1, 'Web Cocoon Grips'),
(34040, 39229, 0, 0, 0, 1, 1, 1, 1, 'Embrace of the Spider'),
(34040, 39230, 0, 0, 0, 1, 1, 1, 1, 'Spaulders of the Monstrosity'),
(34040, 39231, 0, 0, 0, 1, 1, 1, 1, 'Timeworn Silken Band'),
(34040, 39232, 0, 0, 0, 1, 1, 1, 1, 'Pendant of Lost Vocations'),
(34040, 39233, 0, 0, 0, 1, 1, 1, 1, 'Aegis of Damnation'),
(34042, 39234, 0, 0, 0, 1, 1, 1, 1, 'Plague-Impervious Boots'),
(34042, 39235, 0, 0, 0, 1, 1, 1, 1, 'Bone-Framed Bracers'),
(34042, 39236, 0, 0, 0, 1, 1, 1, 1, 'Trespasser\'s Boots'),
(34042, 39237, 0, 0, 0, 1, 1, 1, 1, 'Spaulders of Resumed Battle'),
(34042, 39239, 0, 0, 0, 1, 1, 1, 1, 'Chestplate of the Risen Soldier'),
(34042, 39240, 0, 0, 0, 1, 1, 1, 1, 'Noth\'s Curse'),
(34042, 39241, 0, 0, 0, 1, 1, 1, 1, 'Dark Shroud of the Scourge'),
(34042, 39242, 0, 0, 0, 1, 1, 1, 1, 'Robes of Hoarse Breaths'),
(34042, 39243, 0, 0, 0, 1, 1, 1, 1, 'Handgrips of the Foredoomed'),
(34042, 39244, 0, 0, 0, 1, 1, 1, 1, 'Ring of the Fated');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34098, 39139, 0, 0, 0, 1, 1, 1, 1, 'Ravaging Sabatons'),
(34098, 39140, 0, 0, 0, 1, 1, 1, 1, 'Knife of Incision'),
(34098, 39141, 0, 0, 0, 1, 1, 1, 1, 'Deflection Band'),
(34098, 39146, 0, 0, 0, 1, 1, 1, 1, 'Collar of Dissolution'),
(34098, 39188, 0, 0, 0, 1, 1, 1, 1, 'Chivalric Chestguard'),
(34098, 39189, 0, 0, 0, 1, 1, 1, 1, 'Boots of Persistence'),
(34098, 39190, 0, 0, 0, 1, 1, 1, 1, 'Agonal Sash'),
(34098, 39191, 0, 0, 0, 1, 1, 1, 1, 'Splint-Bound Leggings'),
(34098, 39192, 0, 0, 0, 1, 1, 1, 1, 'Gloves of Dark Gestures'),
(34098, 39193, 0, 0, 0, 1, 1, 1, 1, 'Band of Neglected Pleas'),
(34100, 39261, 0, 0, 0, 1, 1, 1, 1, 'Tainted Girdle of Mending'),
(34100, 39262, 0, 0, 0, 1, 1, 1, 1, 'Gauntlets of Combined Strength'),
(34100, 39267, 0, 0, 0, 1, 1, 1, 1, 'Abomination Shoulderblades'),
(34100, 39270, 0, 0, 0, 1, 1, 1, 1, 'Hatestrike'),
(34100, 39271, 0, 0, 0, 1, 1, 1, 1, 'Blade of Dormant Memories'),
(34100, 39272, 0, 0, 0, 1, 1, 1, 1, 'Drape of Surgery'),
(34100, 39273, 0, 0, 0, 1, 1, 1, 1, 'Sullen Cloth Boots'),
(34100, 39274, 0, 0, 0, 1, 1, 1, 1, 'Retcher\'s Shoulderpads'),
(34100, 39275, 0, 0, 0, 1, 1, 1, 1, 'Contagion Gloves'),
(34101, 39276, 0, 0, 0, 1, 1, 1, 1, 'The Skull of Ruin');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34101, 39277, 0, 0, 0, 1, 1, 1, 1, 'Sealing Ring of Grobbulus'),
(34101, 39278, 0, 0, 0, 1, 1, 1, 1, 'Bands of Anxiety'),
(34101, 39279, 0, 0, 0, 1, 1, 1, 1, 'Blistered Belt of Decay'),
(34101, 39280, 0, 0, 0, 1, 1, 1, 1, 'Leggings of Innumerable Barbs'),
(34101, 39281, 0, 0, 0, 1, 1, 1, 1, 'Infection Repulser'),
(34101, 39282, 0, 0, 0, 1, 1, 1, 1, 'Bone-Linked Amulet'),
(34101, 39283, 0, 0, 0, 1, 1, 1, 1, 'Putrescent Bands'),
(34101, 39284, 0, 0, 0, 1, 1, 1, 1, 'Miasma Mantle'),
(34101, 39285, 0, 0, 0, 1, 1, 1, 1, 'Handgrips of Turmoil'),
(34102, 39296, 0, 0, 0, 1, 1, 1, 1, 'Accursed Bow of the Elite'),
(34102, 39297, 0, 0, 0, 1, 1, 1, 1, 'Cloak of Darkening'),
(34102, 39298, 0, 0, 0, 1, 1, 1, 1, 'Waistguard of the Tutor'),
(34102, 39299, 0, 0, 0, 1, 1, 1, 1, 'Rapid Attack Gloves'),
(34102, 39306, 0, 0, 0, 1, 1, 1, 1, 'Plated Gloves of Relief'),
(34102, 39307, 0, 0, 0, 1, 1, 1, 1, 'Iron Rings of Endurance'),
(34102, 39308, 0, 0, 0, 1, 1, 1, 1, 'Girdle of Lenience'),
(34102, 39309, 0, 0, 0, 1, 1, 1, 1, 'Leggings of the Instructor'),
(34102, 39310, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Extensive Mind'),
(34102, 39311, 0, 0, 0, 1, 1, 1, 1, 'Scepter of Murmuring Spirits'),
(34133, 40631, 0, 0, 0, 1, 1, 1, 1, 'Crown of the Lost Conqueror');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34133, 40632, 0, 0, 0, 1, 1, 1, 1, 'Crown of the Lost Protector'),
(34133, 40633, 0, 0, 0, 1, 1, 1, 1, 'Crown of the Lost Vanquisher'),
(34135, 40362, 0, 0, 0, 1, 1, 1, 1, 'Gloves of Fast Reactions'),
(34135, 40363, 0, 0, 0, 1, 1, 1, 1, 'Bone-Inlaid Legguards'),
(34135, 40365, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of Frozen Pain'),
(34135, 40366, 0, 0, 0, 1, 1, 1, 1, 'Platehelm of the Great Wyrm'),
(34135, 40367, 0, 0, 0, 1, 1, 1, 1, 'Boots of the Great Construct'),
(34135, 40368, 0, 0, 0, 1, 1, 1, 1, 'Murder'),
(34135, 40369, 0, 0, 0, 1, 1, 1, 1, 'Icy Blast Amulet'),
(34135, 40370, 0, 0, 0, 1, 1, 1, 1, 'Gatekeeper'),
(34135, 40371, 0, 0, 0, 1, 1, 1, 1, 'Bandit\'s Insignia'),
(34135, 40372, 0, 0, 0, 1, 1, 1, 1, 'Rune of Repulsion'),
(34135, 40373, 0, 0, 0, 1, 1, 1, 1, 'Extract of Necromantic Power'),
(34135, 40374, 0, 0, 0, 1, 1, 1, 1, 'Cosmic Lights'),
(34135, 40375, 0, 0, 0, 1, 1, 1, 1, 'Ring of Decaying Beauty'),
(34135, 40376, 0, 0, 0, 1, 1, 1, 1, 'Legwraps of the Defeated Dragon'),
(34135, 40377, 0, 0, 0, 1, 1, 1, 1, 'Noble Birthright Pauldrons'),
(34135, 40378, 0, 0, 0, 1, 1, 1, 1, 'Ceaseless Pity'),
(34135, 40379, 0, 0, 0, 1, 1, 1, 1, 'Legguards of the Boneyard'),
(34135, 40380, 0, 0, 0, 1, 1, 1, 1, 'Gloves of Grandeur');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34135, 40381, 0, 0, 0, 1, 1, 1, 1, 'Sympathy'),
(34135, 40382, 0, 0, 0, 1, 1, 1, 1, 'Soul of the Dead'),
(34136, 40383, 0, 0, 0, 1, 1, 1, 1, 'Calamity\'s Grasp'),
(34136, 40384, 0, 0, 0, 1, 1, 1, 1, 'Betrayer of Humanity'),
(34136, 40385, 0, 0, 0, 1, 1, 1, 1, 'Envoy of Mortality'),
(34136, 40386, 0, 0, 0, 1, 1, 1, 1, 'Sinister Revenge'),
(34136, 40387, 0, 0, 0, 1, 1, 1, 1, 'Boundless Ambition'),
(34136, 40388, 0, 0, 0, 1, 1, 1, 1, 'Journey\'s End'),
(34136, 40395, 0, 0, 0, 1, 1, 1, 1, 'Torch of Holy Fire'),
(34136, 40396, 0, 0, 0, 1, 1, 1, 1, 'The Turning Tide'),
(34136, 40398, 0, 0, 0, 1, 1, 1, 1, 'Leggings of Mortal Arrogance'),
(34136, 40399, 0, 0, 0, 1, 1, 1, 1, 'Signet of Manifested Pain'),
(34136, 40400, 0, 0, 0, 1, 1, 1, 1, 'Wall of Terror'),
(34136, 40401, 0, 0, 0, 1, 1, 1, 1, 'Voice of Reason'),
(34136, 40402, 0, 0, 0, 1, 1, 1, 1, 'Last Laugh'),
(34136, 40403, 0, 0, 0, 1, 1, 1, 1, 'Drape of the Deadly Foe'),
(34136, 40405, 0, 0, 0, 1, 1, 1, 1, 'Cape of the Unworthy Wizard'),
(34137, 39701, 0, 0, 0, 1, 1, 1, 1, 'Dawnwalkers'),
(34137, 39702, 0, 0, 0, 1, 1, 1, 1, 'Arachnoid Gold Band'),
(34137, 39703, 0, 0, 0, 1, 1, 1, 1, 'Rescinding Grips');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34137, 39704, 0, 0, 0, 1, 1, 1, 1, 'Pauldrons of Unnatural Death'),
(34137, 39706, 0, 0, 0, 1, 1, 1, 1, 'Sabatons of Sudden Reprisal'),
(34137, 39712, 0, 0, 0, 1, 2, 1, 1, 'Gemmed Wand of the Nerubians'),
(34137, 39714, 0, 0, 0, 1, 2, 1, 1, 'Webbed Death'),
(34137, 39716, 0, 0, 0, 1, 2, 1, 1, 'Shield of Assimilation'),
(34137, 39717, 0, 0, 0, 1, 2, 1, 1, 'Inexorable Sabatons'),
(34137, 39718, 0, 0, 0, 1, 3, 1, 1, 'Corpse Scarab Handguards'),
(34137, 39719, 0, 0, 0, 1, 3, 1, 1, 'Mantle of the Locusts'),
(34137, 39720, 0, 0, 0, 1, 3, 1, 1, 'Leggings of Atrophy'),
(34137, 39721, 0, 0, 0, 1, 3, 1, 1, 'Sash of the Parlor'),
(34137, 39722, 0, 0, 0, 1, 3, 1, 1, 'Swarm Bindings'),
(34137, 40064, 0, 0, 0, 1, 4, 1, 1, 'Thunderstorm Amulet'),
(34137, 40065, 0, 0, 0, 1, 4, 1, 1, 'Fool\'s Trial'),
(34137, 40069, 0, 0, 0, 1, 4, 1, 1, 'Heritage'),
(34137, 40071, 0, 0, 0, 1, 4, 1, 1, 'Chains of Adoration'),
(34137, 40074, 0, 0, 0, 1, 4, 1, 1, 'Strong-Handed Ring'),
(34137, 40075, 0, 0, 0, 1, 4, 1, 1, 'Ruthlessness'),
(34137, 40080, 0, 0, 0, 1, 4, 1, 1, 'Lost Jewel'),
(34137, 40107, 0, 0, 0, 1, 4, 1, 1, 'Sand-Worn Band'),
(34137, 40108, 0, 0, 0, 1, 4, 1, 1, 'Seized Beauty');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34138, 39723, 0, 0, 0, 1, 1, 1, 1, 'Fire-Scorched Greathelm'),
(34138, 39724, 0, 0, 0, 1, 1, 1, 1, 'Cult\'s Chestguard'),
(34138, 39725, 0, 0, 0, 1, 1, 1, 1, 'Epaulets of the Grieving Servant'),
(34138, 39726, 0, 0, 0, 1, 1, 1, 1, 'Callous-Hearted Gauntlets'),
(34138, 39727, 0, 0, 0, 1, 1, 1, 1, 'Dislocating Handguards'),
(34138, 39728, 0, 0, 0, 1, 2, 1, 1, 'Totem of Misery'),
(34138, 39729, 0, 0, 0, 1, 2, 1, 1, 'Bracers of the Tyrant'),
(34138, 39730, 0, 0, 0, 1, 2, 1, 1, 'Widow\'s Fury'),
(34138, 39731, 0, 0, 0, 1, 2, 1, 1, 'Punctilious Bindings'),
(34138, 39732, 0, 0, 0, 1, 2, 1, 1, 'Faerlina\'s Madness'),
(34138, 39733, 0, 0, 0, 1, 3, 1, 1, 'Gloves of Token Respect'),
(34138, 39734, 0, 0, 0, 1, 3, 1, 1, 'Atonement Greaves'),
(34138, 39735, 0, 0, 0, 1, 3, 1, 1, 'Belt of False Dignity'),
(34138, 39756, 0, 0, 0, 1, 3, 1, 1, 'Tunic of Prejudice'),
(34138, 39757, 0, 0, 0, 1, 3, 1, 1, 'Idol of Worship'),
(34138, 40064, 0, 0, 0, 1, 4, 1, 1, 'Thunderstorm Amulet'),
(34138, 40065, 0, 0, 0, 1, 4, 1, 1, 'Fool\'s Trial'),
(34138, 40069, 0, 0, 0, 1, 4, 1, 1, 'Heritage'),
(34138, 40071, 0, 0, 0, 1, 4, 1, 1, 'Chains of Adoration'),
(34138, 40074, 0, 0, 0, 1, 4, 1, 1, 'Strong-Handed Ring');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34138, 40075, 0, 0, 0, 1, 4, 1, 1, 'Ruthlessness'),
(34138, 40080, 0, 0, 0, 1, 4, 1, 1, 'Lost Jewel'),
(34138, 40107, 0, 0, 0, 1, 4, 1, 1, 'Sand-Worn Band'),
(34138, 40108, 0, 0, 0, 1, 4, 1, 1, 'Seized Beauty'),
(34139, 39758, 0, 0, 0, 1, 1, 1, 1, 'The Jawbone'),
(34139, 39759, 0, 0, 0, 1, 1, 1, 1, 'Ablative Chitin Girdle'),
(34139, 39760, 0, 0, 0, 1, 1, 1, 1, 'Helm of Diminished Pride'),
(34139, 39761, 0, 0, 0, 1, 1, 1, 1, 'Infectious Skitterer Leggings'),
(34139, 39762, 0, 0, 0, 1, 1, 1, 1, 'Torn Web Wrapping'),
(34139, 39763, 0, 0, 0, 1, 2, 1, 1, 'Wraith Strike'),
(34139, 39764, 0, 0, 0, 1, 2, 1, 1, 'Bindings of the Hapless Prey'),
(34139, 39765, 0, 0, 0, 1, 2, 1, 1, 'Sinner\'s Bindings'),
(34139, 39766, 0, 0, 0, 1, 2, 1, 1, 'Matriarch\'s Spawn'),
(34139, 39767, 0, 0, 0, 1, 2, 1, 1, 'Undiminished Battleplate'),
(34139, 39768, 0, 0, 0, 1, 3, 1, 1, 'Cowl of the Perished'),
(34139, 40060, 0, 0, 0, 1, 3, 1, 1, 'Distorted Limbs'),
(34139, 40061, 0, 0, 0, 1, 3, 1, 1, 'Quivering Tunic'),
(34139, 40062, 0, 0, 0, 1, 3, 1, 1, 'Digested Silken Robes'),
(34139, 40063, 0, 0, 0, 1, 3, 1, 1, 'Mantle of Shattered Kinship'),
(34139, 40250, 0, 0, 0, 1, 4, 1, 1, 'Aged Winter Cloak');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34139, 40251, 0, 0, 0, 1, 4, 1, 1, 'Shroud of Luminosity'),
(34139, 40252, 0, 0, 0, 1, 4, 1, 1, 'Cloak of the Shadowed Sun'),
(34139, 40253, 0, 0, 0, 1, 4, 1, 1, 'Shawl of the Old Maid'),
(34139, 40254, 0, 0, 0, 1, 4, 1, 1, 'Cloak of Averted Crisis'),
(34139, 40255, 0, 0, 0, 1, 4, 1, 1, 'Dying Curse'),
(34139, 40256, 0, 0, 0, 1, 4, 1, 1, 'Grim Toll'),
(34139, 40257, 0, 0, 0, 1, 4, 1, 1, 'Defender\'s Code'),
(34139, 40258, 0, 0, 0, 1, 4, 1, 1, 'Forethought Talisman'),
(34140, 40064, 0, 0, 0, 1, 4, 1, 1, 'Thunderstorm Amulet'),
(34140, 40065, 0, 0, 0, 1, 4, 1, 1, 'Fool\'s Trial'),
(34140, 40069, 0, 0, 0, 1, 4, 1, 1, 'Heritage'),
(34140, 40071, 0, 0, 0, 1, 4, 1, 1, 'Chains of Adoration'),
(34140, 40074, 0, 0, 0, 1, 4, 1, 1, 'Strong-Handed Ring'),
(34140, 40075, 0, 0, 0, 1, 4, 1, 1, 'Ruthlessness'),
(34140, 40080, 0, 0, 0, 1, 4, 1, 1, 'Lost Jewel'),
(34140, 40107, 0, 0, 0, 1, 4, 1, 1, 'Sand-Worn Band'),
(34140, 40108, 0, 0, 0, 1, 4, 1, 1, 'Seized Beauty'),
(34140, 40259, 0, 0, 0, 1, 1, 1, 1, 'Waistguard of Divine Grace'),
(34140, 40260, 0, 0, 0, 1, 1, 1, 1, 'Belt of the Tortured'),
(34140, 40261, 0, 0, 0, 1, 1, 1, 1, 'Crude Discolored Battlegrips');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34140, 40262, 0, 0, 0, 1, 1, 1, 1, 'Gloves of Calculated Risk'),
(34140, 40263, 0, 0, 0, 1, 1, 1, 1, 'Fleshless Girdle'),
(34140, 40264, 0, 0, 0, 1, 2, 1, 1, 'Split Greathammer'),
(34140, 40265, 0, 0, 0, 1, 2, 1, 1, 'Arrowsong'),
(34140, 40266, 0, 0, 0, 1, 2, 1, 1, 'Hero\'s Surrender'),
(34140, 40267, 0, 0, 0, 1, 2, 1, 1, 'Totem of Hex'),
(34140, 40268, 0, 0, 0, 1, 2, 1, 1, 'Libram of Tolerance'),
(34140, 40269, 0, 0, 0, 1, 3, 1, 1, 'Boots of Persuasion'),
(34140, 40270, 0, 0, 0, 1, 3, 1, 1, 'Boots of Septic Wounds'),
(34140, 40271, 0, 0, 0, 1, 3, 1, 1, 'Sash of Solitude'),
(34140, 40272, 0, 0, 0, 1, 3, 1, 1, 'Girdle of the Gambit'),
(34140, 40273, 0, 0, 0, 1, 3, 1, 1, 'Surplus Limb'),
(34141, 40250, 0, 0, 0, 1, 4, 1, 1, 'Aged Winter Cloak'),
(34141, 40251, 0, 0, 0, 1, 4, 1, 1, 'Shroud of Luminosity'),
(34141, 40252, 0, 0, 0, 1, 4, 1, 1, 'Cloak of the Shadowed Sun'),
(34141, 40253, 0, 0, 0, 1, 4, 1, 1, 'Shawl of the Old Maid'),
(34141, 40254, 0, 0, 0, 1, 4, 1, 1, 'Cloak of Averted Crisis'),
(34141, 40255, 0, 0, 0, 1, 4, 1, 1, 'Dying Curse'),
(34141, 40256, 0, 0, 0, 1, 4, 1, 1, 'Grim Toll'),
(34141, 40257, 0, 0, 0, 1, 4, 1, 1, 'Defender\'s Code');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34141, 40258, 0, 0, 0, 1, 4, 1, 1, 'Forethought Talisman'),
(34141, 40274, 0, 0, 0, 1, 1, 1, 1, 'Bracers of Liberation'),
(34141, 40275, 0, 0, 0, 1, 1, 1, 1, 'Depraved Linked Belt'),
(34141, 40277, 0, 0, 0, 1, 1, 1, 1, 'Tunic of Indulgence'),
(34141, 40278, 0, 0, 0, 1, 1, 1, 1, 'Girdle of Chivalry'),
(34141, 40279, 0, 0, 0, 1, 1, 1, 1, 'Chestguard of the Exhausted'),
(34141, 40280, 0, 0, 0, 1, 2, 1, 1, 'Origin of Nightmares'),
(34141, 40281, 0, 0, 0, 1, 2, 1, 1, 'Twilight Mist'),
(34141, 40282, 0, 0, 0, 1, 2, 1, 1, 'Slime Stream Bands'),
(34141, 40283, 0, 0, 0, 1, 2, 1, 1, 'Fallout Impervious Tunic'),
(34141, 40284, 0, 0, 0, 1, 2, 1, 1, 'Plague Igniter'),
(34141, 40285, 0, 0, 0, 1, 3, 1, 1, 'Desecrated Past'),
(34141, 40287, 0, 0, 0, 1, 3, 1, 1, 'Cowl of Vanity'),
(34141, 40288, 0, 0, 0, 1, 3, 1, 1, 'Spaulders of Incoherence'),
(34141, 40289, 0, 0, 0, 1, 3, 1, 1, 'Sympathetic Amice'),
(34141, 40351, 0, 0, 0, 1, 3, 1, 1, 'Mantle of the Fatigued Sage'),
(34143, 40294, 0, 0, 0, 1, 1, 1, 1, 'Riveted Abomination Leggings'),
(34143, 40296, 0, 0, 0, 1, 1, 1, 1, 'Cover of Silence'),
(34143, 40297, 0, 0, 0, 1, 1, 1, 1, 'Sabatons of Endurance'),
(34143, 40298, 0, 0, 0, 1, 1, 1, 1, 'Faceguard of the Succumbed');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34143, 40299, 0, 0, 0, 1, 1, 1, 1, 'Pauldrons of the Abandoned'),
(34143, 40300, 0, 0, 0, 1, 1, 1, 1, 'Spire of Sunset'),
(34143, 40301, 0, 0, 0, 1, 1, 1, 1, 'Cincture of Polarity'),
(34143, 40302, 0, 0, 0, 1, 1, 1, 1, 'Benefactor\'s Gauntlets'),
(34143, 40303, 0, 0, 0, 1, 1, 1, 1, 'Wraps of the Persecuted'),
(34143, 40304, 0, 0, 0, 1, 1, 1, 1, 'Headpiece of Fungal Bloom'),
(34144, 40064, 0, 0, 0, 1, 4, 1, 1, 'Thunderstorm Amulet'),
(34144, 40065, 0, 0, 0, 1, 4, 1, 1, 'Fool\'s Trial'),
(34144, 40069, 0, 0, 0, 1, 4, 1, 1, 'Heritage'),
(34144, 40071, 0, 0, 0, 1, 4, 1, 1, 'Chains of Adoration'),
(34144, 40074, 0, 0, 0, 1, 4, 1, 1, 'Strong-Handed Ring'),
(34144, 40075, 0, 0, 0, 1, 4, 1, 1, 'Ruthlessness'),
(34144, 40080, 0, 0, 0, 1, 4, 1, 1, 'Lost Jewel'),
(34144, 40107, 0, 0, 0, 1, 4, 1, 1, 'Sand-Worn Band'),
(34144, 40108, 0, 0, 0, 1, 4, 1, 1, 'Seized Beauty'),
(34144, 40305, 0, 0, 0, 1, 1, 1, 1, 'Spaulders of Egotism'),
(34144, 40306, 0, 0, 0, 1, 1, 1, 1, 'Bracers of the Unholy Knight'),
(34144, 40315, 0, 0, 0, 1, 1, 1, 1, 'Shoulderpads of Secret Arts'),
(34144, 40316, 0, 0, 0, 1, 1, 1, 1, 'Gauntlets of Guiding Touch'),
(34144, 40317, 0, 0, 0, 1, 1, 1, 1, 'Girdle of Razuvious');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34144, 40318, 0, 0, 0, 1, 2, 1, 1, 'Legplates of Double Strikes'),
(34144, 40319, 0, 0, 0, 1, 2, 1, 1, 'Chestpiece of Suspicion'),
(34144, 40320, 0, 0, 0, 1, 2, 1, 1, 'Faithful Steel Sabatons'),
(34144, 40321, 0, 0, 0, 1, 2, 1, 1, 'Idol of the Shooting Star'),
(34144, 40322, 0, 0, 0, 1, 2, 1, 1, 'Totem of Dueling'),
(34144, 40323, 0, 0, 0, 1, 3, 1, 1, 'Esteemed Bindings'),
(34144, 40324, 0, 0, 0, 1, 3, 1, 1, 'Bands of Mutual Respect'),
(34144, 40325, 0, 0, 0, 1, 3, 1, 1, 'Bindings of the Expansive Mind'),
(34144, 40326, 0, 0, 0, 1, 3, 1, 1, 'Boots of Forlorn Wishes'),
(34144, 40327, 0, 0, 0, 1, 3, 1, 1, 'Girdle of Recuperation'),
(34145, 40250, 0, 0, 0, 1, 4, 1, 1, 'Aged Winter Cloak'),
(34145, 40251, 0, 0, 0, 1, 4, 1, 1, 'Shroud of Luminosity'),
(34145, 40252, 0, 0, 0, 1, 4, 1, 1, 'Cloak of the Shadowed Sun'),
(34145, 40253, 0, 0, 0, 1, 4, 1, 1, 'Shawl of the Old Maid'),
(34145, 40254, 0, 0, 0, 1, 4, 1, 1, 'Cloak of Averted Crisis'),
(34145, 40255, 0, 0, 0, 1, 4, 1, 1, 'Dying Curse'),
(34145, 40256, 0, 0, 0, 1, 4, 1, 1, 'Grim Toll'),
(34145, 40257, 0, 0, 0, 1, 4, 1, 1, 'Defender\'s Code'),
(34145, 40258, 0, 0, 0, 1, 4, 1, 1, 'Forethought Talisman'),
(34145, 40328, 0, 0, 0, 1, 1, 1, 1, 'Helm of Vital Protection');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34145, 40329, 0, 0, 0, 1, 1, 1, 1, 'Hood of the Exodus'),
(34145, 40330, 0, 0, 0, 1, 1, 1, 1, 'Bracers of Unrelenting Attack'),
(34145, 40331, 0, 0, 0, 1, 1, 1, 1, 'Leggings of Failed Escape'),
(34145, 40332, 0, 0, 0, 1, 1, 1, 1, 'Abetment Bracers'),
(34145, 40333, 0, 0, 0, 1, 2, 1, 1, 'Leggings of Fleeting Moments'),
(34145, 40334, 0, 0, 0, 1, 2, 1, 1, 'Burdened Shoulderplates'),
(34145, 40335, 0, 0, 0, 1, 2, 1, 1, 'Touch of Horror'),
(34145, 40336, 0, 0, 0, 1, 2, 1, 1, 'Life and Death'),
(34145, 40337, 0, 0, 0, 1, 2, 1, 1, 'Libram of Resurgence'),
(34145, 40338, 0, 0, 0, 1, 3, 1, 1, 'Bindings of Yearning'),
(34145, 40339, 0, 0, 0, 1, 3, 1, 1, 'Gothik\'s Cowl'),
(34145, 40340, 0, 0, 0, 1, 3, 1, 1, 'Helm of Unleashed Energy'),
(34145, 40341, 0, 0, 0, 1, 3, 1, 1, 'Shackled Cinch'),
(34145, 40342, 0, 0, 0, 1, 3, 1, 1, 'Idol of Awakening'),
(34146, 40286, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Corrupted'),
(34146, 40343, 0, 0, 0, 1, 1, 1, 1, 'Armageddon'),
(34146, 40344, 0, 0, 0, 1, 1, 1, 1, 'Helm of the Grave'),
(34146, 40345, 0, 0, 0, 1, 1, 1, 1, 'Broken Promise'),
(34146, 40346, 0, 0, 0, 1, 1, 1, 1, 'Final Voyage'),
(34146, 40347, 0, 0, 0, 1, 1, 1, 1, 'Zeliek\'s Gauntlets');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34146, 40348, 0, 0, 0, 1, 1, 1, 1, 'Damnation'),
(34146, 40349, 0, 0, 0, 1, 1, 1, 1, 'Gloves of Peaceful Death'),
(34146, 40350, 0, 0, 0, 1, 1, 1, 1, 'Urn of Lost Memories'),
(34146, 40352, 0, 0, 0, 1, 1, 1, 1, 'Leggings of Voracious Shadows'),
(34147, 40064, 0, 0, 0, 1, 4, 1, 1, 'Thunderstorm Amulet'),
(34147, 40065, 0, 0, 0, 1, 4, 1, 1, 'Fool\'s Trial'),
(34147, 40069, 0, 0, 0, 1, 4, 1, 1, 'Heritage'),
(34147, 40071, 0, 0, 0, 1, 4, 1, 1, 'Chains of Adoration'),
(34147, 40074, 0, 0, 0, 1, 4, 1, 1, 'Strong-Handed Ring'),
(34147, 40075, 0, 0, 0, 1, 4, 1, 1, 'Ruthlessness'),
(34147, 40080, 0, 0, 0, 1, 4, 1, 1, 'Lost Jewel'),
(34147, 40107, 0, 0, 0, 1, 4, 1, 1, 'Sand-Worn Band'),
(34147, 40108, 0, 0, 0, 1, 4, 1, 1, 'Seized Beauty'),
(34147, 40184, 0, 0, 0, 1, 1, 1, 1, 'Crippled Treads'),
(34147, 40185, 0, 0, 0, 1, 1, 1, 1, 'Shoulderguards of Opportunity'),
(34147, 40186, 0, 0, 0, 1, 1, 1, 1, 'Thrusting Bands'),
(34147, 40187, 0, 0, 0, 1, 1, 1, 1, 'Poignant Sabatons'),
(34147, 40188, 0, 0, 0, 1, 1, 1, 1, 'Gauntlets of the Disobedient'),
(34147, 40189, 0, 0, 0, 1, 2, 1, 1, 'Angry Dread'),
(34147, 40190, 0, 0, 0, 1, 2, 1, 1, 'Spinning Fate');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34147, 40191, 0, 0, 0, 1, 2, 1, 1, 'Libram of Radiance'),
(34147, 40192, 0, 0, 0, 1, 2, 1, 1, 'Accursed Spine'),
(34147, 40193, 0, 0, 0, 1, 2, 1, 1, 'Tunic of Masked Suffering'),
(34147, 40196, 0, 0, 0, 1, 3, 1, 1, 'Legguards of the Undisturbed'),
(34147, 40197, 0, 0, 0, 1, 3, 1, 1, 'Gloves of the Fallen Wizard'),
(34147, 40198, 0, 0, 0, 1, 3, 1, 1, 'Bands of Impurity'),
(34147, 40200, 0, 0, 0, 1, 3, 1, 1, 'Belt of Potent Chanting'),
(34147, 40602, 0, 0, 0, 1, 3, 1, 1, 'Robes of Mutation'),
(34148, 40201, 0, 0, 0, 1, 1, 1, 1, 'Leggings of Colossal Strides'),
(34148, 40203, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of Tormented Rage'),
(34148, 40204, 0, 0, 0, 1, 1, 1, 1, 'Legguards of the Apostle'),
(34148, 40205, 0, 0, 0, 1, 1, 1, 1, 'Stalk-Skin Belt'),
(34148, 40206, 0, 0, 0, 1, 1, 1, 1, 'Iron-Spring Jumpers'),
(34148, 40207, 0, 0, 0, 1, 2, 1, 1, 'Sigil of Awareness'),
(34148, 40208, 0, 0, 0, 1, 2, 1, 1, 'Cryptfiend\'s Bite'),
(34148, 40209, 0, 0, 0, 1, 2, 1, 1, 'Bindings of the Decrepit'),
(34148, 40210, 0, 0, 0, 1, 2, 1, 1, 'Chestguard of Bitter Charms'),
(34148, 40233, 0, 0, 0, 1, 2, 1, 1, 'The Undeath Carrier'),
(34148, 40234, 0, 0, 0, 1, 3, 1, 1, 'Heigan\'s Putrid Vestments'),
(34148, 40235, 0, 0, 0, 1, 3, 1, 1, 'Helm of Pilgrimage');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34148, 40236, 0, 0, 0, 1, 3, 1, 1, 'Serene Echoes'),
(34148, 40237, 0, 0, 0, 1, 3, 1, 1, 'Eruption-Scarred Boots'),
(34148, 40238, 0, 0, 0, 1, 3, 1, 1, 'Gloves of the Dancing Bear'),
(34148, 40250, 0, 0, 0, 1, 4, 1, 1, 'Aged Winter Cloak'),
(34148, 40251, 0, 0, 0, 1, 4, 1, 1, 'Shroud of Luminosity'),
(34148, 40252, 0, 0, 0, 1, 4, 1, 1, 'Cloak of the Shadowed Sun'),
(34148, 40253, 0, 0, 0, 1, 4, 1, 1, 'Shawl of the Old Maid'),
(34148, 40254, 0, 0, 0, 1, 4, 1, 1, 'Cloak of Averted Crisis'),
(34148, 40255, 0, 0, 0, 1, 4, 1, 1, 'Dying Curse'),
(34148, 40256, 0, 0, 0, 1, 4, 1, 1, 'Grim Toll'),
(34148, 40257, 0, 0, 0, 1, 4, 1, 1, 'Defender\'s Code'),
(34148, 40258, 0, 0, 0, 1, 4, 1, 1, 'Forethought Talisman'),
(34149, 40239, 0, 0, 0, 1, 1, 1, 1, 'The Hand of Nerub'),
(34149, 40240, 0, 0, 0, 1, 1, 1, 1, 'Greaves of Turbulence'),
(34149, 40241, 0, 0, 0, 1, 1, 1, 1, 'Girdle of Unity'),
(34149, 40242, 0, 0, 0, 1, 1, 1, 1, 'Grotesque Handgrips'),
(34149, 40243, 0, 0, 0, 1, 1, 1, 1, 'Footwraps of Vile Deceit'),
(34149, 40244, 0, 0, 0, 1, 1, 1, 1, 'The Impossible Dream'),
(34149, 40245, 0, 0, 0, 1, 1, 1, 1, 'Fading Glow'),
(34149, 40246, 0, 0, 0, 1, 1, 1, 1, 'Boots of Impetuous Ideals');
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(34149, 40247, 0, 0, 0, 1, 1, 1, 1, 'Cowl of Innocent Delight'),
(34149, 40249, 0, 0, 0, 1, 1, 1, 1, 'Vest of Vitality'),
(34380, 40634, 0, 0, 0, 1, 1, 1, 1, 'Legplates of the Lost Conqueror'),
(34380, 40635, 0, 0, 0, 1, 1, 1, 1, 'Legplates of the Lost Protector'),
(34380, 40636, 0, 0, 0, 1, 1, 1, 1, 'Legplates of the Lost Vanquisher'),
(34381, 40637, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Lost Conqueror'),
(34381, 40638, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Lost Protector'),
(34381, 40639, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Lost Vanquisher'),
(34382, 40625, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of the Lost Conqueror'),
(34382, 40626, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of the Lost Protector'),
(34382, 40627, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of the Lost Vanquisher'),
(34383, 40625, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of the Lost Conqueror'),
(34383, 40626, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of the Lost Protector'),
(34383, 40627, 0, 0, 0, 1, 1, 1, 1, 'Breastplate of the Lost Vanquisher'),
(34383, 40634, 0, 0, 0, 1, 1, 1, 1, 'Legplates of the Lost Conqueror'),
(34383, 40635, 0, 0, 0, 1, 1, 1, 1, 'Legplates of the Lost Protector'),
(34383, 40636, 0, 0, 0, 1, 1, 1, 1, 'Legplates of the Lost Vanquisher'),
(34383, 40637, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Lost Conqueror'),
(34383, 40638, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Lost Protector'),
(34383, 40639, 0, 0, 0, 1, 1, 1, 1, 'Mantle of the Lost Vanquisher');
DELETE FROM `reference_loot_template` WHERE `Entry` IN (910001, 910002);

-- ---- ⑱ gameobject_loot_template：四骑士箱子回到基线，MCC 坐骑 94228 行保留 ----
DELETE FROM `gameobject_loot_template` WHERE (`Entry`, `Item`) IN ((25193, 22726), (25193, 34146), (25193, 34382), (25193, 2), (25193, 40344), (25193, 47241));
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(25193, 2, 34382, 100, 0, 1, 0, 2, 2, 'Four Horsemen Chest - (ReferenceTable)'),
(25193, 40344, 34146, 100, 0, 1, 0, 2, 2, 'Four Horsemen Chest - (ReferenceTable)'),
(25193, 47241, 0, 100, 0, 1, 0, 1, 1, 'Four Horsemen Chest - Emblem of Triumph');

-- ---- ⑲ gameobject：删除模块新增 152 行（149 冰冻符文 181287 + EPL 传送门/浮空纳克/集合石） ----
DELETE FROM `gameobject` WHERE `guid` IN (5330300, 5330301, 5330302, 5330303, 5330304, 5330305, 5330306, 5330307, 5330310, 5330311, 5330312, 5330313, 5330314, 5330315, 5330316, 5330320, 5330321, 5330322, 5330323, 5330324, 5330325, 5330326, 5330330, 5330331, 5330332, 5330333, 5330334, 5330335, 5330336, 5330340, 5330341, 5330342, 5330343, 5330344, 5330345, 5330346, 5330350, 5330351, 5330352, 5330353, 5330354, 5330355, 5330360, 5330361, 5330362, 5330363, 5330364, 5330365, 5330366, 5330367, 5330370, 5330371, 5330372, 5330373, 5330374, 5330375, 5330376, 5330380, 5330381, 5330382, 5330383, 5330384, 5330385, 5330390, 5330391, 5330392, 5330393, 5330394, 5330395, 5330396, 5330400, 5330401, 5330402, 5330403, 5330404, 5330410, 5330411, 5330412, 5330413, 5330414, 5330415, 5330416, 5330420, 5330421, 5330422, 5330423, 5330424, 5330425, 5330426, 5330427, 5330428, 5330429, 5330430, 5330431, 5330432, 5330440, 5330441, 5330442, 5330443, 5330444, 5330445, 5330446, 5330447, 5330450, 5330451, 5330452, 5330453, 5330454, 5330455, 5330456, 5330457, 5330460, 5330461, 5330462, 5330463, 5330464, 5330465, 5330470, 5330471, 5330472, 5330473, 5330474, 5330475, 5330476, 5330477, 5330480, 5330481, 5330482, 5330483, 5330484, 5330485, 5330486, 5330487, 5330490, 5330491, 5330492, 5330493, 5330494, 5330495, 5330496, 5330500, 5330501, 5330502, 5330503, 5330504, 5330505, 5330506, 5330507, 5330508, 5530571, 5530572, 5530573);

-- ---- ⑳ pool_gameobject：删除 149 条冰冻符文池行 ----
DELETE FROM `pool_gameobject` WHERE `guid` IN (5330300, 5330301, 5330302, 5330303, 5330304, 5330305, 5330306, 5330307, 5330310, 5330311, 5330312, 5330313, 5330314, 5330315, 5330316, 5330320, 5330321, 5330322, 5330323, 5330324, 5330325, 5330326, 5330330, 5330331, 5330332, 5330333, 5330334, 5330335, 5330336, 5330340, 5330341, 5330342, 5330343, 5330344, 5330345, 5330346, 5330350, 5330351, 5330352, 5330353, 5330354, 5330355, 5330360, 5330361, 5330362, 5330363, 5330364, 5330365, 5330366, 5330367, 5330370, 5330371, 5330372, 5330373, 5330374, 5330375, 5330376, 5330380, 5330381, 5330382, 5330383, 5330384, 5330385, 5330390, 5330391, 5330392, 5330393, 5330394, 5330395, 5330396, 5330400, 5330401, 5330402, 5330403, 5330404, 5330410, 5330411, 5330412, 5330413, 5330414, 5330415, 5330416, 5330420, 5330421, 5330422, 5330423, 5330424, 5330425, 5330426, 5330427, 5330428, 5330429, 5330430, 5330431, 5330432, 5330440, 5330441, 5330442, 5330443, 5330444, 5330445, 5330446, 5330447, 5330450, 5330451, 5330452, 5330453, 5330454, 5330455, 5330456, 5330457, 5330460, 5330461, 5330462, 5330463, 5330464, 5330465, 5330470, 5330471, 5330472, 5330473, 5330474, 5330475, 5330476, 5330477, 5330480, 5330481, 5330482, 5330483, 5330484, 5330485, 5330486, 5330487, 5330490, 5330491, 5330492, 5330493, 5330494, 5330495, 5330496, 5330500, 5330501, 5330502, 5330503, 5330504, 5330505, 5330506, 5330507, 5330508);

-- ---- 21 pool_template：删除 21 个冰冻符文池 ----
DELETE FROM `pool_template` WHERE `entry` IN (47850, 47851, 47852, 47853, 47854, 47855, 47856, 47857, 47858, 47859, 47860, 47861, 47862, 47863, 47864, 47865, 47866, 47867, 47868, 47869, 47870);

-- ---- 22 gameobject_template：删除 9000 传送门模板，193166 集合石 Data0 回到基线 ----
DELETE FROM `gameobject_template` WHERE `entry` IN (9000);
UPDATE `gameobject_template` SET `Data0` = 15 WHERE `entry` = 193166;

-- ---- 23 transports：删除浮空纳克运输行 ----
DELETE FROM `transports` WHERE `guid` IN (21);

-- ---- 24 areatrigger_teleport：四个出口回到龙骨荒野基线坐标 ----
UPDATE `areatrigger_teleport` SET `target_map` = 571, `target_position_x` = 3679.25, `target_position_y` = -1278.58, `target_position_z` = 243.55, `target_orientation` = 2.39 WHERE `ID` = 5196;
UPDATE `areatrigger_teleport` SET `target_map` = 571, `target_position_x` = 3679.03, `target_position_y` = -1259.68, `target_position_z` = 243.55, `target_orientation` = 3.98 WHERE `ID` = 5197;
UPDATE `areatrigger_teleport` SET `target_map` = 571, `target_position_x` = 3661.14, `target_position_y` = -1279.55, `target_position_z` = 243.55, `target_orientation` = 0.82 WHERE `ID` = 5198;
UPDATE `areatrigger_teleport` SET `target_map` = 571, `target_position_x` = 3660.01, `target_position_y` = -1260.99, `target_position_z` = 243.55, `target_orientation` = 5.51 WHERE `ID` = 5199;

-- ---- 25 dungeon_access_template：25 人难度门槛 60 → 80 级 ----
UPDATE `dungeon_access_template` SET `min_level` = 80 WHERE `id` = 31;

-- ---- 26 graveyard_zone：删除 EPL 黑木湖 909，恢复龙骨荒野 1308/1309 ----
DELETE FROM `graveyard_zone` WHERE `ID` IN (909, 1308, 1309);
INSERT INTO `graveyard_zone` (`ID`, `GhostZone`, `Faction`, `Comment`) VALUES
(1308, 3456, 469, 'Dragonblight, Wintergarde GY - Dragonblight'),
(1309, 3456, 67, 'Dragonblight, Forsaken East GY - Naxxramas');

-- ---- 27 mapdifficulty_dbc：25 人难度人数 40 → 25（基线无覆盖行，显式写 25 与客户端 DBC 一致） ----
UPDATE `mapdifficulty_dbc` SET `MaxPlayers` = 25, `Difficultystring` = 'RAID_DIFFICULTY_25PLAYER' WHERE `ID` = 128 AND `MapID` = 533;