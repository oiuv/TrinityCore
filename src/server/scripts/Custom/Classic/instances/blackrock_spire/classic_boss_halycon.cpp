/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Classic 1.60 port of VMaNGOS src/scripts/eastern_kingdoms/burning_steppes/blackrock_spire/boss_halycon.cpp
// (ScriptDev2 lineage, GPL-2)

#include "ScriptMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"

namespace
{
    enum ClassicHalyconData : uint32
    {
        // live (EG Link combat logs, 8 kills): Thrash 3.8 and Rend 2.8 a kill; no Crowd Pummel or Mighty Blow. Timers INFERRED.
        SPELL_THRASH            = 3391,
        SPELL_REND              = 13738,

        NPC_GIZRUL_THE_SLAVENER = 10268
    };
}

struct classic_boss_halycon : public ScriptedAI
{
    classic_boss_halycon(Creature* creature) : ScriptedAI(creature)
    {
        _summoned = false;
        Initialize();
    }

    void Initialize()
    {
        _thrashTimer = 5000;
        _rendTimer = 3000;
    }

    void Reset() override
    {
        Initialize();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (_thrashTimer < diff)
        {
            DoCastSelf(SPELL_THRASH);
            _thrashTimer = urand(8000, 12000);
        }
        else
            _thrashTimer -= diff;

        if (_rendTimer < diff)
        {
            DoCastVictim(SPELL_REND);
            _rendTimer = urand(10000, 15000);
        }
        else
            _rendTimer -= diff;
    }

    void JustDied(Unit* /*killer*/) override
    {
        // Summon Gizrul
        if (!_summoned)
        {
            me->TextEmote("Halycon lets loose a gutteral growl as her body collapses. A horrifying howl can be heard echoing through the halls of Blackrock Spire. Something is very, very angry.");
            if (Creature* gizrul = me->SummonCreature(NPC_GIZRUL_THE_SLAVENER, -167.58f, -382.41f, 64.401f, 1.563f, TEMPSUMMON_DEAD_DESPAWN, 0s))
            {
                gizrul->SetHomePosition(-172.633f, -324.253f, 64.401f, 4.74f);
                CreatureAI::DoZoneInCombat(gizrul);
            }
            _summoned = true;
        }
    }

private:
    uint32 _thrashTimer;
    uint32 _rendTimer;
    bool _summoned;
};

void AddSC_classic_boss_halycon()
{
    RegisterCreatureAI(classic_boss_halycon);
}
