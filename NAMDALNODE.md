# NamdalNode-versjon (branch `azerothcore-wotlk`)

Tilpasset AzerothCore WotLK (mod-playerbots/azerothcore-wotlk, branch Playerbot) med mod-ale `84b85cc`.

## Endringer mot Grim-Batol/main
- `serverside/paragon/paragon_hook.lua`: hopper over playerbots (`IsPlayerbot` / `rndbot`-konto) og
  stat-konfig uten konstant (nil-guard).
- `serverside/paragon/modules/paragon_target_level.lua`: ingen målnivå-oppslag for bots.
- `sql/namdalnode/01_namdalnode_config.sql`: fjerner AURA-statene (virker ikke i denne kjernen) og setter
  `LEVEL_LINKED_TO_ACCOUNT = 1`. Rollback i `01_namdalnode_config.rollback.sql`.
- `release/patch-P.MPQ`: ferdig klientpatch bygget fra `clientside/` med `tools/build_mpq.py`.
- Ny stat **Cooldown Reduction** (`AURA`/`COOLDOWN`, kategori Other, ingen grense): −1 % cooldown på
  alle spells per poeng. Krever C++-modulen i `serverside/mod-paragon-cooldown/` (spell 699500 i
  `spell_dbc` og klientsynk av cooldown). Installeres som symlink
  `CORE/modules/mod-paragon-cooldown -> <denne repoen>/serverside/mod-paragon-cooldown`. `paragon_constant.lua` peker på spellen, `Paragon_Locales.lua` har navn og
  beskrivelse på alle språk, og `sql/namdalnode/02_cooldown_reduction.sql` legger inn staten og
  oppdaterer triggerne (rollback ved siden av). Spell-SQL-en kjøres automatisk av modul-updateren.

## Klient
Legg `release/patch-P.MPQ` i `<WoW>/Data/` og slett `Cache/`. Patchen overstyrer FrameXML.
Med DragonUI trengs `compat_paragon.lua` fra Kainodyn/DragonUI branch `azerothcore-wotlk`.

## Bygg MPQ på nytt
    python3 tools/build_mpq.py clientside release/patch-P.MPQ
