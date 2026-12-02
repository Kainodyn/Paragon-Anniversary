-- NamdalNode: Paragon-stat «Cooldown Reduction» (AURA/COOLDOWN, spell 699500 fra mod-paragon-cooldown).
-- Krever mod-paragon-cooldown (spell_dbc 699500). Ingen grense (`limit` = 0), kategori 4 (Other).
-- Triggerne får 'COOLDOWN' i AURA-listen; resten er uendret fra databasen per 2026-12-02.
USE `acore_ale`;

DROP TRIGGER IF EXISTS `paragon_config_statistics_before_insert`;
DELIMITER $$
CREATE TRIGGER `paragon_config_statistics_before_insert` BEFORE INSERT ON `paragon_config_statistic` FOR EACH ROW BEGIN
    DECLARE v_type VARCHAR(50);
    DECLARE v_value VARCHAR(50);

    SET v_type = NEW.type;
    SET v_value = NEW.type_value;

    -- Vérification pour COMBAT_RATING
    IF v_type = 'COMBAT_RATING' THEN
        IF v_value NOT IN (
            'WEAPON_SKILL',
            'DEFENSE_SKILL',
            'DODGE',
            'PARRY',
            'BLOCK',
            'HIT_MELEE',
            'HIT_RANGED',
            'HIT_SPELL',
            'CRIT_MELEE',
            'CRIT_RANGED',
            'CRIT_SPELL',
            'HIT_TAKEN_MELEE',
            'HIT_TAKEN_RANGED',
            'HIT_TAKEN_SPELL',
            'CRIT_TAKEN_MELEE',
            'CRIT_TAKEN_RANGED',
            'CRIT_TAKEN_SPELL',
            'HASTE_MELEE',
            'HASTE_RANGED',
            'HASTE_SPELL',
            'WEAPON_SKILL_MAINHAND',
            'WEAPON_SKILL_OFFHAND',
            'WEAPON_SKILL_RANGED',
            'EXPERTISE',
            'ARMOR_PENETRATION'
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid COMBAT_RATING value for this type.';
        END IF;
    END IF;

    -- Vérification pour UNIT_MODS
    IF v_type = 'UNIT_MODS' THEN
        IF v_value NOT IN (
            'STAT_STRENGTH',
            'STAT_AGILITY',
            'STAT_STAMINA',
            'STAT_INTELLECT',
            'STAT_SPIRIT',
            'HEALTH',
            'MANA',
            'RAGE',
            'FOCUS',
            'ENERGY',
            'HAPPINESS',
            'RUNE',
            'RUNIC_POWER',
            'ARMOR',
            'RESISTANCE_HOLY',
            'RESISTANCE_FIRE',
            'RESISTANCE_NATURE',
            'RESISTANCE_FROST',
            'RESISTANCE_SHADOW',
            'RESISTANCE_ARCANE',
            'ATTACK_POWER',
            'ATTACK_POWER_RANGED',
            'DAMAGE_MAINHAND',
            'DAMAGE_OFFHAND',
            'DAMAGE_RANGED'
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid UNIT_MODS value for this type.';
        END IF;
    END IF;

    -- Vérification pour AURA
    IF v_type = 'AURA' THEN
        IF v_value NOT IN ('LOOT', 'REPUTATION', 'EXPERIENCE', 'GOLD', 'MOVE_SPEED', 'COOLDOWN') THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid AURA value for this type.';
        END IF;
    END IF;
END$$
DELIMITER ;

DROP TRIGGER IF EXISTS `paragon_config_statistics_before_update`;
DELIMITER $$
CREATE TRIGGER `paragon_config_statistics_before_update` BEFORE UPDATE ON `paragon_config_statistic` FOR EACH ROW BEGIN
    DECLARE v_type VARCHAR(50);
    DECLARE v_value VARCHAR(50);

    SET v_type = NEW.type;
    SET v_value = NEW.type_value;

    -- Vérification pour COMBAT_RATING
    IF v_type = 'COMBAT_RATING' THEN
        IF v_value NOT IN (
            'WEAPON_SKILL',
            'DEFENSE_SKILL',
            'DODGE',
            'PARRY',
            'BLOCK',
            'HIT_MELEE',
            'HIT_RANGED',
            'HIT_SPELL',
            'CRIT_MELEE',
            'CRIT_RANGED',
            'CRIT_SPELL',
            'HIT_TAKEN_MELEE',
            'HIT_TAKEN_RANGED',
            'HIT_TAKEN_SPELL',
            'CRIT_TAKEN_MELEE',
            'CRIT_TAKEN_RANGED',
            'CRIT_TAKEN_SPELL',
            'HASTE_MELEE',
            'HASTE_RANGED',
            'HASTE_SPELL',
            'WEAPON_SKILL_MAINHAND',
            'WEAPON_SKILL_OFFHAND',
            'WEAPON_SKILL_RANGED',
            'EXPERTISE',
            'ARMOR_PENETRATION'
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid COMBAT_RATING value for this type.';
        END IF;
    END IF;

    -- Vérification pour UNIT_MODS
    IF v_type = 'UNIT_MODS' THEN
        IF v_value NOT IN (
            'STAT_STRENGTH',
            'STAT_AGILITY',
            'STAT_STAMINA',
            'STAT_INTELLECT',
            'STAT_SPIRIT',
            'HEALTH',
            'MANA',
            'RAGE',
            'FOCUS',
            'ENERGY',
            'HAPPINESS',
            'RUNE',
            'RUNIC_POWER',
            'ARMOR',
            'RESISTANCE_HOLY',
            'RESISTANCE_FIRE',
            'RESISTANCE_NATURE',
            'RESISTANCE_FROST',
            'RESISTANCE_SHADOW',
            'RESISTANCE_ARCANE',
            'ATTACK_POWER',
            'ATTACK_POWER_RANGED',
            'DAMAGE_MAINHAND',
            'DAMAGE_OFFHAND',
            'DAMAGE_RANGED'
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid UNIT_MODS value for this type.';
        END IF;
    END IF;

    -- Vérification pour AURA
    IF v_type = 'AURA' THEN
        IF v_value NOT IN ('LOOT', 'REPUTATION', 'EXPERIENCE', 'GOLD', 'MOVE_SPEED', 'COOLDOWN') THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid AURA value for this type.';
        END IF;
    END IF;
END$$
DELIMITER ;

-- type_value er en ENUM; legg til COOLDOWN bakerst (eksisterende verdier beholder sine indekser).
ALTER TABLE `paragon_config_statistic` MODIFY `type_value` ENUM('WEAPON_SKILL','DEFENSE_SKILL','DODGE',
    'PARRY','BLOCK','HIT_MELEE','HIT_RANGED','HIT_SPELL','CRIT_MELEE','CRIT_RANGED','CRIT_SPELL',
    'HIT_TAKEN_MELEE','HIT_TAKEN_RANGED','HIT_TAKEN_SPELL','CRIT_TAKEN_MELEE','CRIT_TAKEN_RANGED',
    'CRIT_TAKEN_SPELL','HASTE_MELEE','HASTE_RANGED','HASTE_SPELL','WEAPON_SKILL_MAINHAND',
    'WEAPON_SKILL_OFFHAND','WEAPON_SKILL_RANGED','EXPERTISE','ARMOR_PENETRATION','STAT_STRENGTH',
    'STAT_AGILITY','STAT_STAMINA','STAT_INTELLECT','STAT_SPIRIT','HEALTH','MANA','RAGE','FOCUS','ENERGY',
    'HAPPINESS','RUNE','RUNIC_POWER','ARMOR','RESISTANCE_HOLY','RESISTANCE_FIRE','RESISTANCE_NATURE',
    'RESISTANCE_FROST','RESISTANCE_SHADOW','RESISTANCE_ARCANE','ATTACK_POWER','ATTACK_POWER_RANGED',
    'DAMAGE_MAINHAND','DAMAGE_OFFHAND','DAMAGE_RANGED','LOOT','REPUTATION','EXPERIENCE','GOLD',
    'MOVE_SPEED','COOLDOWN') NOT NULL DEFAULT 'STAT_STRENGTH';

DELETE FROM `paragon_config_statistic` WHERE `id` = 20;
INSERT INTO `paragon_config_statistic` (`id`, `category`, `type`, `type_value`, `icon`, `factor`, `limit`, `application`)
VALUES (20, 4, 'AURA', 'COOLDOWN', 'Interface/Icons/Spell_Holy_BorrowedTime', 1, 0, 0);
