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

// Classic 1.60 (Forever): Ruins of Lordaeron (map 2999). The bosses run SmartAI, so the boss states come from
// ClassicDungeonEncounterTracker. Encounter to creature from the official dungeon sniff (ENCOUNTER_START / END next to the
// boss threat and kill packets): The Butcher encounter (3355) is The Baron. Viktor the Vile (3411) is from EG Link's
// encounter data (boss 256035 on map 2999); he comes when the Warm Kindling fire is lit (classic_go_rol_warm_kindling below).
// Lordaeron Captain (3408) is not seen yet and has no boss id here.

#include "ScriptMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "InstanceScript.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include <span>
#include "classic_dungeon_encounter_tracker.h"

namespace
{
constexpr uint32 CLASSIC_ROL_MAP_ID = 2999;

enum ClassicRuinsOfLordaeronEncounterBosses : uint32
{
    CROL_ENC_WITHERFANG = 0,
    CROL_ENC_RATHMAEL = 1,
    CROL_ENC_THE_BUTCHER = 2,
    CROL_ENC_THE_ABANDONED = 3,
    CROL_ENC_BJORK = 4,
    CROL_ENC_VIKTOR = 5,
    CROL_ENC_MAX
};

constexpr ClassicDungeonBossEntry ClassicRuinsOfLordaeronEncounterBossEntries[] =
{
    { CROL_ENC_WITHERFANG, 250483 },    // Witherfang
    { CROL_ENC_RATHMAEL, 250657 },      // Rath'mael
    { CROL_ENC_THE_BUTCHER, 250660 },   // The Baron
    { CROL_ENC_THE_ABANDONED, 250631 }, // The Abandoned (comes out of the statue)
    { CROL_ENC_BJORK, 256097 },         // Bjork
    { CROL_ENC_VIKTOR, 256035 }         // Viktor the Vile (summoned by the Warm Kindling fire)
};
}

class classic_instance_ruins_of_lordaeron : public InstanceMapScript
{
public:
    classic_instance_ruins_of_lordaeron() : InstanceMapScript("classic_instance_ruins_of_lordaeron", CLASSIC_ROL_MAP_ID) { }

    struct classic_instance_ruins_of_lordaeron_InstanceScript : public InstanceScript
    {
        classic_instance_ruins_of_lordaeron_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CROL");
            SetBossNumber(CROL_ENC_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CROL_ENC_WITHERFANG, {{ 3353 }} },
                { CROL_ENC_RATHMAEL, {{ 3354 }} },
                { CROL_ENC_THE_BUTCHER, {{ 3355 }} },
                { CROL_ENC_THE_ABANDONED, {{ 3357 }} },
                { CROL_ENC_BJORK, {{ 3412 }} },
                { CROL_ENC_VIKTOR, {{ 3411 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicRuinsOfLordaeronEncounterBossEntries };

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);
            _encounterTracker.OnCreatureCreate(creature);
        }

        void OnCreatureRemove(Creature* creature) override
        {
            InstanceScript::OnCreatureRemove(creature);
            _encounterTracker.OnCreatureRemove(creature);
        }

        void OnUnitDeath(Unit* unit) override
        {
            _encounterTracker.OnUnitDeath(unit);
        }

        void Update(uint32 diff) override
        {
            _encounterTracker.Update(diff);
        }
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new classic_instance_ruins_of_lordaeron_InstanceScript(map);
    }
};

// Warm Kindling 616225: lighting it brings five waves of undead to the burned house, then Viktor the Vile on the sixth. The
// wave make-up and the two arrival points are the ones from 2026_11_19_46 (our own pick from the mobs EG Link saw at the fire).
// Pacing (INFERRED, no capture of the event yet; method.gg: "not much time at all between each wave"): the next wave comes as
// soon as every mob of the current one is dead, and 40 s after the current one at the latest.
namespace
{
enum RuinsOfLordaeronWarmKindling : uint32
{
    NPC_ROL_SKELETON            = 250618,
    NPC_ROL_SKELETAL_MAGE       = 250624,
    NPC_ROL_SKELETAL_SOLDIER    = 250626,
    NPC_ROL_PLAGUE_GHOUL        = 250630,
    NPC_ROL_VIKTOR_THE_VILE     = 256035,

    // the wave mobs and Viktor run SmartAI; Set Data 2 1 makes them engage (their SAI, 2026_10_11_03 and 2026_11_19_46)
    DATA_ROL_WAVE_ENGAGE        = 2
};

constexpr Position RolWaveWest  = { 1467.52f, 384.40f, 61.75f, 0.090f };
constexpr Position RolWaveNorth = { 1505.89f, 349.03f, 61.72f, 1.571f };
constexpr Position RolViktorSpot = { 1504.06f, 388.26f, 61.60f, 3.140f };

struct RolWaveMob
{
    uint32 Entry;
    Position const* Spot;
};

constexpr RolWaveMob RolWave1[] = { { NPC_ROL_SKELETON, &RolWaveWest }, { NPC_ROL_SKELETON, &RolWaveWest }, { NPC_ROL_SKELETON, &RolWaveWest } };
constexpr RolWaveMob RolWave2[] = { { NPC_ROL_SKELETON, &RolWaveNorth }, { NPC_ROL_SKELETON, &RolWaveNorth }, { NPC_ROL_SKELETON, &RolWaveNorth } };
constexpr RolWaveMob RolWave3[] = { { NPC_ROL_SKELETON, &RolWaveWest }, { NPC_ROL_SKELETON, &RolWaveWest }, { NPC_ROL_PLAGUE_GHOUL, &RolWaveNorth } };
constexpr RolWaveMob RolWave4[] = { { NPC_ROL_SKELETAL_MAGE, &RolWaveWest }, { NPC_ROL_SKELETAL_SOLDIER, &RolWaveNorth }, { NPC_ROL_SKELETON, &RolWaveNorth } };
constexpr RolWaveMob RolWave5[] =
    { { NPC_ROL_PLAGUE_GHOUL, &RolWaveWest }, { NPC_ROL_SKELETAL_SOLDIER, &RolWaveNorth }, { NPC_ROL_SKELETAL_MAGE, &RolWaveNorth } };
constexpr RolWaveMob RolWave6[] = { { NPC_ROL_VIKTOR_THE_VILE, &RolViktorSpot } };

constexpr std::span<RolWaveMob const> RolWaves[] = { RolWave1, RolWave2, RolWave3, RolWave4, RolWave5, RolWave6 };

constexpr Milliseconds RolWaveLatestGap = 40s;
constexpr Milliseconds RolWaveDespawnOutOfCombat = 120s;
constexpr Milliseconds RolWaveCheckInterval = 500ms;
}

struct classic_go_rol_warm_kindling : public GameObjectAI
{
    classic_go_rol_warm_kindling(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* /*player*/) override
    {
        // false keeps the button's own use (state change) going, as under the old SmartGameObjectAI
        if (_running || IsViktorDone())
            return false;

        _running = true;
        _waveIndex = 0;
        SummonWave();
        return false;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_running)
            return;

        _sinceWave += Milliseconds(diff);
        _sinceCheck += Milliseconds(diff);
        if (_sinceCheck < RolWaveCheckInterval && _sinceWave < RolWaveLatestGap)
            return;
        _sinceCheck = 0ms;

        bool const waveAlive = IsWaveAlive();

        // Viktor is out: the event ends when he is gone. Killed = done for this instance (boss 5 DONE stops a new light);
        // left alone, he despawns 120 s out of combat and the fire can be lit again, as before.
        if (_waveIndex + 1 >= std::size(RolWaves))
        {
            if (!waveAlive)
                _running = false;
            return;
        }

        if (!waveAlive || _sinceWave >= RolWaveLatestGap)
        {
            ++_waveIndex;
            SummonWave();
        }
    }

private:
    bool IsViktorDone() const
    {
        InstanceScript const* instance = me->GetInstanceScript();
        return instance && instance->GetBossState(CROL_ENC_VIKTOR) == DONE;
    }

    void SummonWave()
    {
        _waveGuids.clear();
        _sinceWave = 0ms;
        _sinceCheck = 0ms;

        for (RolWaveMob const& mob : RolWaves[_waveIndex])
        {
            TempSummon* summon = me->SummonCreature(mob.Entry, *mob.Spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, RolWaveDespawnOutOfCombat);
            if (!summon)
                continue;

            _waveGuids.push_back(summon->GetGUID());
            if (summon->AI())
                summon->AI()->SetData(DATA_ROL_WAVE_ENGAGE, 1);
        }
    }

    bool IsWaveAlive() const
    {
        for (ObjectGuid const& guid : _waveGuids)
            if (Creature* creature = ObjectAccessor::GetCreature(*me, guid))
                if (creature->IsAlive())
                    return true;
        return false;
    }

    GuidVector _waveGuids;
    std::size_t _waveIndex = 0;
    Milliseconds _sinceWave = 0ms;
    Milliseconds _sinceCheck = 0ms;
    bool _running = false;
};

// The statue in the courtyard (Stalker spawn 21300268): a player within 25 y starts it. Blue Eyes, Ghost Light and Statue Shake
// with 8 Skeletons, Green Eyes with 4 Ghouls, Red Eyes with three mixed undead, then Statue Shake and The Abandoned comes out
// of the statue 5.7 s later. Spells, mobs and spots are from the sniff of 2026-10-11 (2026_10_11_03). Pacing (INFERRED: the
// sniff kept no wave times, the old 90 s clock was our own): the next wave comes as soon as every mob of the current one is
// dead, and 90 s after it at the latest.
namespace
{
enum RuinsOfLordaeronStatue : uint32
{
    NPC_ROL_GHOUL               = 250627,
    NPC_ROL_THE_ABANDONED       = 250631,

    SPELL_ROL_GHOST_LIGHT       = 1265983,
    SPELL_ROL_STATUE_SHAKE      = 1264413,
    SPELL_ROL_BLUE_EYES         = 1264377,
    SPELL_ROL_GREEN_EYES        = 1264400,
    SPELL_ROL_RED_EYES          = 1264401
};

constexpr Position RolStatueWave1Spots[] =
{
    { 1548.99f, 343.74f, 61.76f, 0.341f }, { 1551.02f, 346.38f, 61.76f, 0.341f }, { 1553.99f, 342.22f, 61.79f, 0.136f },
    { 1558.84f, 344.20f, 61.76f, 0.233f }, { 1619.32f, 393.05f, 62.49f, 4.073f }, { 1621.65f, 391.09f, 62.69f, 4.437f },
    { 1622.90f, 396.84f, 62.49f, 4.180f }, { 1626.79f, 392.83f, 62.49f, 3.155f }
};
constexpr Position RolStatueWave2Spots[] =
{
    { 1585.65f, 364.27f, 61.72f, 0.000f }, { 1586.16f, 358.15f, 61.72f, 0.424f }, { 1591.46f, 348.04f, 61.72f, 1.352f },
    { 1593.44f, 371.22f, 61.72f, 5.224f }
};
constexpr Position RolStatueSoldierSpot = { 1618.27f, 393.95f, 62.43f, 4.221f };
constexpr Position RolStatuePlagueGhoulSpot = { 1621.80f, 391.40f, 62.44f, 3.918f };
constexpr Position RolStatueMageSpot = { 1560.15f, 344.06f, 61.70f, 0.268f };
constexpr Position RolStatueAbandonedSpot = { 1601.37f, 340.69f, 69.49f, 1.272f };

constexpr float RolStatueStartRange = 25.0f;
constexpr Milliseconds RolStatueLatestGap = 90s;
constexpr Milliseconds RolStatueAbandonedDelay = 5700ms;

enum class RolStatueStep : uint8
{
    Ready,
    Wave1,
    Wave2,
    Wave3,
    Shake,      // Statue Shake cast, The Abandoned is on his way out
    Abandoned,  // The Abandoned is out; the event ends when he is gone
    Done
};
}

struct classic_npc_rol_statue_stalker : public ScriptedAI
{
    classic_npc_rol_statue_stalker(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override { }

    void MoveInLineOfSight(Unit* who) override
    {
        if (_step != RolStatueStep::Ready || !who->IsPlayer() || !who->IsAlive())
            return;
        if (!me->IsWithinDistInMap(who, RolStatueStartRange) || !me->IsWithinLOSInMap(who))
            return;
        if (IsAbandonedDone())
        {
            _step = RolStatueStep::Done;
            return;
        }

        DoCastSelf(SPELL_ROL_GHOST_LIGHT, true);
        DoCastSelf(SPELL_ROL_STATUE_SHAKE, true);
        DoCastSelf(SPELL_ROL_BLUE_EYES, true);
        BeginStep(RolStatueStep::Wave1);
        for (Position const& spot : RolStatueWave1Spots)
            SummonWaveMob(NPC_ROL_SKELETON, spot);
    }

    void AttackStart(Unit* /*who*/) override { }

    void UpdateAI(uint32 diff) override
    {
        switch (_step)
        {
            case RolStatueStep::Ready:
            case RolStatueStep::Done:
                return;
            default:
                break;
        }

        _sinceStep += Milliseconds(diff);
        _sinceCheck += Milliseconds(diff);

        if (_step == RolStatueStep::Shake)
        {
            if (_sinceStep < RolStatueAbandonedDelay)
                return;
            BeginStep(RolStatueStep::Abandoned);
            // The Abandoned flies out of the statue and engages by his own SmartAI (2026_10_11_03)
            if (TempSummon* abandoned = me->SummonCreature(NPC_ROL_THE_ABANDONED, RolStatueAbandonedSpot,
                TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, RolWaveDespawnOutOfCombat))
                _waveGuids.push_back(abandoned->GetGUID());
            return;
        }

        if (_sinceCheck < RolWaveCheckInterval && _sinceStep < RolStatueLatestGap)
            return;
        _sinceCheck = 0ms;

        bool const waveAlive = IsWaveAlive();

        if (_step == RolStatueStep::Abandoned)
        {
            // killed = boss 3 DONE and the statue stays quiet; a wipe (he despawns unkilled) re-arms it, as before
            if (!waveAlive)
                _step = IsAbandonedDone() ? RolStatueStep::Done : RolStatueStep::Ready;
            return;
        }

        if (waveAlive && _sinceStep < RolStatueLatestGap)
            return;

        switch (_step)
        {
            case RolStatueStep::Wave1:
                DoCastSelf(SPELL_ROL_GREEN_EYES, true);
                BeginStep(RolStatueStep::Wave2);
                for (Position const& spot : RolStatueWave2Spots)
                    SummonWaveMob(NPC_ROL_GHOUL, spot);
                break;
            case RolStatueStep::Wave2:
                DoCastSelf(SPELL_ROL_RED_EYES, true);
                BeginStep(RolStatueStep::Wave3);
                SummonWaveMob(NPC_ROL_SKELETAL_SOLDIER, RolStatueSoldierSpot);
                SummonWaveMob(NPC_ROL_PLAGUE_GHOUL, RolStatuePlagueGhoulSpot);
                SummonWaveMob(NPC_ROL_SKELETAL_MAGE, RolStatueMageSpot);
                break;
            case RolStatueStep::Wave3:
                DoCastSelf(SPELL_ROL_STATUE_SHAKE, true);
                BeginStep(RolStatueStep::Shake);
                break;
            default:
                break;
        }
    }

private:
    bool IsAbandonedDone() const
    {
        InstanceScript const* instance = me->GetInstanceScript();
        return instance && instance->GetBossState(CROL_ENC_THE_ABANDONED) == DONE;
    }

    void BeginStep(RolStatueStep step)
    {
        _step = step;
        _waveGuids.clear();
        _sinceStep = 0ms;
        _sinceCheck = 0ms;
    }

    void SummonWaveMob(uint32 entry, Position const& spot)
    {
        TempSummon* summon = me->SummonCreature(entry, spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, RolWaveDespawnOutOfCombat);
        if (!summon)
            return;

        _waveGuids.push_back(summon->GetGUID());
        if (summon->AI())
            summon->AI()->SetData(DATA_ROL_WAVE_ENGAGE, 1);
    }

    bool IsWaveAlive() const
    {
        for (ObjectGuid const& guid : _waveGuids)
            if (Creature* creature = ObjectAccessor::GetCreature(*me, guid))
                if (creature->IsAlive())
                    return true;
        return false;
    }

    GuidVector _waveGuids;
    RolStatueStep _step = RolStatueStep::Ready;
    Milliseconds _sinceStep = 0ms;
    Milliseconds _sinceCheck = 0ms;
};

void AddSC_classic_instance_ruins_of_lordaeron()
{
    new classic_instance_ruins_of_lordaeron();
    RegisterGameObjectAI(classic_go_rol_warm_kindling);
    RegisterCreatureAI(classic_npc_rol_statue_stalker);
}
