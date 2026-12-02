// Paragon "Cooldown Reduction" (NamdalNode).
//
// The reduction itself is a server-side passive aura (data/sql/world): SPELL_AURA_ADD_PCT_MODIFIER
// on SPELLMOD_COOLDOWN, -1 % per stack, spell family 0. A family-0 modifier affects every spell on
// the server (SpellInfo::IsAffected returns true for family 0). Paragon (ALE) stacks it once per point.
//
// The client only applies spell modifiers to its own class spells whose family flags match, so for
// racials, item spells and flagless spells it would keep the full cooldown and refuse to cast early.
// This script sends the real remaining cooldown after each cast, the same packet the core sends for
// SPELL_AURA_MOD_COOLDOWN, so the client always shows what the server enforces.

#include "Config.h"
#include "DataMap.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <vector>

namespace
{
bool sEnable = true;
uint32 sAuraSpellId = 699500;

constexpr char const* PENDING_KEY = "mod-paragon-cooldown:Pending";

// Per player, so map worker threads never share it.
struct PendingCooldowns : public DataMap::Base
{
    std::vector<uint32> spells;
};
}

class ParagonCooldownWorldScript : public WorldScript
{
public:
    ParagonCooldownWorldScript() : WorldScript("ParagonCooldownWorldScript", { WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        sEnable = sConfigMgr->GetOption<bool>("ParagonCooldown.Enable", true);
        sAuraSpellId = sConfigMgr->GetOption<uint32>("ParagonCooldown.AuraSpellId", 699500);
    }
};

class ParagonCooldownPlayerScript : public PlayerScript
{
public:
    ParagonCooldownPlayerScript()
        : PlayerScript("ParagonCooldownPlayerScript", { PLAYERHOOK_ON_SPELL_CAST, PLAYERHOOK_ON_UPDATE }) { }

    // Runs before the cast sets its cooldown; the cooldown is read on the next update.
    void OnPlayerSpellCast(Player* player, Spell* spell, bool /*skipCheck*/) override
    {
        if (!sEnable || !player || !spell || !player->GetSession() || player->GetSession()->IsHeadless())
            return;

        if (!player->HasAura(sAuraSpellId))
            return;

        player->CustomData.GetDefault<PendingCooldowns>(PENDING_KEY)->spells.push_back(spell->GetSpellInfo()->Id);
    }

    void OnPlayerUpdate(Player* player, uint32 /*diff*/) override
    {
        if (!player)
            return;

        PendingCooldowns* pending = player->CustomData.Get<PendingCooldowns>(PENDING_KEY);
        if (!pending || pending->spells.empty())
            return;

        for (uint32 spellId : pending->spells)
        {
            uint32 const remaining = player->GetSpellCooldownDelay(spellId);
            if (!remaining)
                continue;

            WorldPacket data;
            player->BuildCooldownPacket(data, SPELL_COOLDOWN_FLAG_NONE, spellId, remaining);
            player->SendDirectMessage(&data);
        }

        pending->spells.clear();
    }
};

void AddParagonCooldownScripts()
{
    new ParagonCooldownWorldScript();
    new ParagonCooldownPlayerScript();
}
