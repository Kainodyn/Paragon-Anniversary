-- Rollback for 02_cooldown_reduction.sql: fjern staten og spillernes poeng i den.
-- Triggerne kan stå (de tillater bare én verdi til).
USE `acore_ale`;
DELETE FROM `character_paragon_stats` WHERE `stat_id` = 20;
DELETE FROM `paragon_config_statistic` WHERE `id` = 20;
