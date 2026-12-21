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

// Classic 1.60 port of VMaNGOS src/scripts/eastern_kingdoms/burning_steppes/blackrock_spire/boss_highlord_omokk.cpp
// (ScriptDev2 lineage, GPL-2)

#include "ScriptMgr.h"
#include "Creature.h"
#include "ScriptedCreature.h"

namespace
{
    // live (EG Link combat logs, 7 kills): Knock Away 1.7 a kill and Enrage once; none of the VMaNGOS list (War Stomp, Strike,
    // Rend, Sunder Armor, Slow) is ever cast on live. Timers and the Enrage health INFERRED.
    enum ClassicOmokkSpells : uint32
    {
        SPELL_KNOCKAWAY   = 10101,
        SPELL_ENRAGE      = 8269
    };
}

struct classic_boss_highlord_omokk : public ScriptedAI
{
    classic_boss_highlord_omokk(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _knockAwayTimer = 10000;
        _enraged = false;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        if (!_enraged && HealthBelowPct(30))
        {
            DoCastSelf(SPELL_ENRAGE);
            _enraged = true;
        }

        if (_knockAwayTimer < diff)
        {
            DoCastVictim(SPELL_KNOCKAWAY);
            _knockAwayTimer = urand(15000, 20000);
        }
        else
            _knockAwayTimer -= diff;
    }

private:
    uint32 _knockAwayTimer = 10000;
    bool _enraged = false;
};

void AddSC_classic_boss_highlord_omokk()
{
    RegisterCreatureAI(classic_boss_highlord_omokk);
}
