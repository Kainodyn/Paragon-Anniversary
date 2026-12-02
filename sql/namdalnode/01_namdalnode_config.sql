-- NamdalNode (AzerothCore WotLK + Playerbot) tilpasninger. Kjøres etter 01-06.
-- 1) AURA-statene (EXPERIENCE, MOVE_SPEED, LOOT, GOLD, REPUTATION) har ingen virkning
--    i denne kjernen og fjernes fra statistikkvinduet.
-- 2) Paragon-nivå deles på kontonivå.
DELETE FROM `acore_ale`.`character_paragon_stats` WHERE `stat_id` IN (
    SELECT `id` FROM `acore_ale`.`paragon_config_statistic` WHERE `type` = 'AURA');
DELETE FROM `acore_ale`.`paragon_config_statistic` WHERE `type` = 'AURA';
UPDATE `acore_ale`.`paragon_config` SET `value` = '1' WHERE `field` = 'LEVEL_LINKED_TO_ACCOUNT';
