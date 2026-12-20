-- ============================================================
-- mod-custom-content: 自定义坐骑：恩佐斯的黑蟒
-- Resource ID: 0294
-- Author: acore-resouces build-mount-patch
-- Database: db-world
-- ============================================================

DELETE FROM `creature_model_info` WHERE `DisplayID` = 140290;
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`)
VALUES (140290, 0.0, 0.0, 2, 0);

DELETE FROM `creature_template` WHERE `entry` = 9140290;
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `IconName`, `AIName`, `ScriptName`, `faction`, `type`, `unit_class`, `unit_flags2`, `minlevel`, `maxlevel`, `speed_walk`, `speed_run`, `speed_swim`, `speed_flight`, `detection_range`, `HoverHeight`, `DamageModifier`, `HealthModifier`, `ManaModifier`, `ArmorModifier`, `ExperienceModifier`, `RegenHealth`, `VehicleId`, `flags_extra`, `BaseVariance`, `RangeVariance`, `VerifiedBuild`)
VALUES (9140290, '恩佐斯的黑蟒', '', '', '', '', 35, 1, 1, 2048, 1, 2, 1.0, 1.14286, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1, 0, 2, 0.0, 0.0, 0);

DELETE FROM `item_template` WHERE `entry` = 174654;
INSERT INTO `item_template` (`entry`, `name`, `class`, `subclass`, `displayid`, `spellid_1`, `spelltrigger_1`, `spellcharges_1`, `spellppmRate_1`, `spellcooldown_1`, `spellcategory_1`, `spellcategorycooldown_1`, `spellid_2`, `spelltrigger_2`, `spellcharges_2`, `spellppmRate_2`, `spellcooldown_2`, `spellcategory_2`, `spellcategorycooldown_2`, `Quality`, `AllowableClass`, `AllowableRace`, `BuyCount`, `BuyPrice`, `SellPrice`, `InventoryType`, `ItemLevel`, `RequiredLevel`, `RequiredSkill`, `RequiredSkillRank`, `bonding`, `Material`, `sheath`, `stackable`, `description`, `delay`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `VerifiedBuild`)
VALUES (174654, '恩佐斯的黑蟒', 15, 5, 108499, 55884, 0, -1, 0, -1, 330, 3000, 80290, 6, 0, 0, -1, 0, -1, 3, -1, 2047, 1, 1000000, 250000, 0, 40, 70, 762, 300, 1, 4, 0, 1, ' 教你学会召唤这种坐骑。这是一种非常快速的坐骑。', 0, 0, 0, 0, 0, 0, 0, 12340);

DELETE FROM `creature_template_model` WHERE `CreatureID` = 9140290 AND `Idx` = 0;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
VALUES (9140290, 0, 140290, 1.0, 1.0, 0);
