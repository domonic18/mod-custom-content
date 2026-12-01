-- ============================================================
-- mod-custom-content: 自定义坐骑：深红原始恐角龙
-- Resource ID: 0423
-- Job: mount_0423
-- Date: 2026-11-30
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_model_info` WHERE `DisplayID` = 140419;
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`)
VALUES (140419, 0.0, 0.0, 2, 0);

DELETE FROM `creature_template` WHERE `entry` = 9140419;
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `IconName`, `AIName`, `ScriptName`, `faction`, `type`, `unit_class`, `unit_flags2`, `minlevel`, `maxlevel`, `speed_walk`, `speed_run`, `speed_swim`, `speed_flight`, `detection_range`, `HoverHeight`, `DamageModifier`, `HealthModifier`, `ManaModifier`, `ArmorModifier`, `ExperienceModifier`, `RegenHealth`, `VehicleId`, `flags_extra`, `BaseVariance`, `RangeVariance`, `VerifiedBuild`)
VALUES (9140419, '深红原始恐角龙', '', '', '', '', 35, 1, 1, 2048, 1, 2, 1.0, 1.14286, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1, 0, 2, 0.0, 0.0, 0);

DELETE FROM `item_template` WHERE `entry` = 95565;
INSERT INTO `item_template` (`entry`, `name`, `class`, `subclass`, `displayid`, `spellid_1`, `spelltrigger_1`, `spellcharges_1`, `spellppmRate_1`, `spellcooldown_1`, `spellcategory_1`, `spellcategorycooldown_1`, `spellid_2`, `spelltrigger_2`, `spellcharges_2`, `spellppmRate_2`, `spellcooldown_2`, `spellcategory_2`, `spellcategorycooldown_2`, `Quality`, `AllowableClass`, `AllowableRace`, `BuyCount`, `BuyPrice`, `SellPrice`, `InventoryType`, `ItemLevel`, `RequiredLevel`, `RequiredSkill`, `RequiredSkillRank`, `bonding`, `Material`, `sheath`, `stackable`, `description`, `delay`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `VerifiedBuild`)
VALUES (95565, '深红原始恐角龙', 15, 5, 91066, 55884, 0, -1, 0, -1, 330, 3000, 80419, 6, 0, 0, -1, 0, -1, 4, -1, 2047, 1, 1000000, 250000, 0, 40, 40, 762, 150, 1, 4, 0, 1, ' 教你学会召唤这种坐骑。这是一种非常快速的坐骑。', 0, 0, 0, 0, 0, 0, 0, 12340);

DELETE FROM `creature_template_model` WHERE `CreatureID` = 9140419 AND `Idx` = 0;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
VALUES (9140419, 0, 140419, 1.0, 1.0, 0);
