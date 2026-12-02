-- Paragon "Cooldown Reduction": passive, hidden, death-persistent aura.
-- SPELL_AURA_ADD_PCT_MODIFIER (108) on SPELLMOD_COOLDOWN (11), -1 % per stack, up to 255 stacks.
-- Spell family 0 affects all spells server-side; the full class mask makes the client apply it to
-- matching class spells too. Server-only spell id (not in the client Spell.dbc).
DELETE FROM `spell_dbc` WHERE `ID` = 699500;
INSERT INTO `spell_dbc` (`ID`, `Attributes`, `AttributesEx3`, `CastingTimeIndex`, `DurationIndex`,
    `RangeIndex`, `CumulativeAura`, `EquippedItemClass`, `Effect_1`, `EffectDieSides_1`,
    `EffectBasePoints_1`, `ImplicitTargetA_1`, `EffectAura_1`, `EffectMiscValue_1`,
    `EffectSpellClassMaskA_1`, `EffectSpellClassMaskB_1`, `EffectSpellClassMaskC_1`,
    `SpellClassSet`, `SchoolMask`, `Name_Lang_enUS`)
VALUES (699500, 0x000000C0, 0x00100000, 1, 21,
    1, 255, -1, 6, 0,
    -1, 1, 108, 11,
    -1, -1, -1,
    0, 1, 'Paragon: Cooldown Reduction');
