-- Rollback for Paragon AURA stats disabled 2026-11-22
-- Re-adds the five AURA stat configs removed from acore_ale.paragon_config_statistic.
-- character_paragon_stats had no rows for stat_id 15-19 at disable time (verified 2026-11-22).
INSERT IGNORE INTO `acore_ale`.`paragon_config_statistic`
(`id`, `category`, `type`, `type_value`, `icon`, `factor`, `limit`, `application`) VALUES
(15, 4, 'AURA', 'EXPERIENCE', 'Interface/Icons/INV_Misc_Book_11', 1, 255, 0),
(16, 4, 'AURA', 'MOVE_SPEED', 'Interface/Icons/Ability_Druid_Dash', 1, 255, 0),
(17, 4, 'AURA', 'LOOT', 'Interface/Icons/INV_Misc_Bag_10_Blue', 1, 255, 0),
(18, 4, 'AURA', 'GOLD', 'Interface/Icons/INV_Misc_Coin_01', 1, 255, 0),
(19, 4, 'AURA', 'REPUTATION', 'Interface/Icons/Achievement_Reputation_01', 1, 255, 0);
UPDATE `acore_ale`.`paragon_config` SET `value` = '0' WHERE `field` = 'LEVEL_LINKED_TO_ACCOUNT';
