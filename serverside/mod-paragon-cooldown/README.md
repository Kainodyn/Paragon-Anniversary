# mod-paragon-cooldown

NamdalNode companion module for Paragon-Anniversary (ALE): the **Cooldown Reduction** stat.

- `data/sql/world/paragon_cooldown_01_spell.sql`: spell 699500, a passive hidden aura,
  -1 % cooldown per stack on every spell (spell family 0).
- Paragon applies one stack per assigned point (`AURA` / `COOLDOWN` in `paragon_constant.lua`).
- `src/ParagonCooldown.cpp`: after each cast by a player with the aura, sends the real remaining
  cooldown (`SMSG_SPELL_COOLDOWN`), because the client only applies spell modifiers to its own class
  spells. Bots (headless sessions) are skipped.
- Global cooldown is not affected (separate modifier).
