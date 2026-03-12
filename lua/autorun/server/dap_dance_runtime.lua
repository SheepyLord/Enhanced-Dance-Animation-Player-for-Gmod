-- Dance Animation Player - runtime (server)
-- Dances are defined by: data_static/define_dance.json (with optional overrides in garrysmod/data/dance_animation_player/)
--
-- Plays a selected dance on an entity:
--  - body motion via sequence name (ResetSequence + SetCycle)
--  - facial animation via SetFlexWeight per frame from a JSON file
--  - music via client-side 3D sound.PlayFile (allows pause/stop reliably)

DanceAnimPlayer = DanceAnimPlayer or {}
local DAP = DanceAnimPlayer

util.AddNetworkString("dap_open_menu")
util.AddNetworkString("dap_select_dance")

util.AddNetworkString("dap_notify")
util.AddNetworkString("dap_game_pause")

util.AddNetworkString("dap_music_start")
util.AddNetworkString("dap_music_stop")
util.AddNetworkString("dap_music_pause")

util.AddNetworkString("dap_music_group_start")
util.AddNetworkString("dap_music_group_stop")
util.AddNetworkString("dap_music_group_pause")

-- ConVars
local cvLoop = CreateConVar("dap_dance_loop", "1", FCVAR_ARCHIVE, "Loop dance playback by default (1/0)")
local cvDebug = CreateConVar("dap_dance_debug", "0", FCVAR_ARCHIVE, "Debug prints (1/0)")
local cvFlexFps = CreateConVar("dap_dance_flex_fps", "30", FCVAR_ARCHIVE, "FPS used to interpret face flex JSON frames (default 30)")

-- Source engine sequences cannot exceed 5000 frames; at 30 FPS that's 166.67 seconds.
-- Long dances are expected to be split across multiple sequences: base, base_2, base_3, ...
-- Music and flex JSON are not subject to this limit.
local DAP_MAX_SEQ_SEGMENTS = 20

local function dprint(...)
    if cvDebug:GetBool() then
        print("[DAP]", ...)
    end
end

-- Where to look for JSON overrides
local DATA_NS = "dance_animation_player/" -- garrysmod/data/dance_animation_player/
local GAME_NS = "data_static/"            -- addon ships data_static/*

local function readFileAny(rel)
    if not rel or rel == "" then return nil end
    -- Prefer DATA overrides
    if file.Exists(DATA_NS .. rel, "DATA") then
        return file.Read(DATA_NS .. rel, "DATA")
    end
    -- Fallback to shipped data_static
    if file.Exists(GAME_NS .. rel, "GAME") then
        return file.Read(GAME_NS .. rel, "GAME")
    end
    -- Final fallback
    if file.Exists(rel, "GAME") then
        return file.Read(rel, "GAME")
    end
    return nil
end

-- Flex mapping table
-- Left column (canonical) matches the names used in the face flex JSON.
-- Other columns are alternative names used by other authors/models.
-- When resolving flex IDs for a model, we pick exactly ONE name per row,
-- prioritizing the canonical name.

DAP.FlexMapping = DAP.FlexMapping or nil -- [canonical] = {canonical, alias1, alias2, ...}

function DAP.LoadFlexMapping()
    local raw = readFileAny("flex_mapping_table.txt")
    local mapping = {}

    if raw and raw ~= "" then
        for line in string.gmatch(raw, "[^\r\n]+") do
            line = string.Trim(line)
            if line == "" then continue end
            if string.StartWith(line, "#") or string.StartWith(line, "//") then continue end

            local row = {}
            for token in string.gmatch(line, '"([^"]+)"') do
                token = string.Trim(token)
                if token ~= "" then table.insert(row, token) end
            end

            if #row >= 1 then
                mapping[row[1]] = row
            end
        end
    end

    DAP.FlexMapping = mapping
    dprint("Flex mapping rows:", table.Count(mapping))
    return mapping
end

hook.Add("Initialize", "DAP_LoadFlexMapping", function()
    DAP.LoadFlexMapping()
end)

-- Dance definitions
DAP.Dances = DAP.Dances or {}
DAP.Active = DAP.Active or {} -- [ent] = state
DAP.SelectedByPlayer = DAP.SelectedByPlayer or {} -- [ply] = { [ent]=true }

local function getSelection(ply)
    if not IsValid(ply) then return nil end
    local sel = DAP.SelectedByPlayer[ply]
    if not istable(sel) then
        sel = {}
        DAP.SelectedByPlayer[ply] = sel
    end
    return sel
end

-- Localized notifications: server sends a key + args, client displays based on its gmod_language.
function DAP.Notify(ply, key, ...)
    if not IsValid(ply) then return end
    net.Start("dap_notify")
        net.WriteString(tostring(key or ""))
        net.WriteTable({...})
    net.Send(ply)
end

function DAP.ToggleSelected(ply, ent)
    if not IsValid(ply) or not IsValid(ent) or ent:IsWorld() then return end
    local sel = getSelection(ply)
    if not sel then return end

    local label = tostring(ent:GetClass() or "entity")
    if sel[ent] then
        sel[ent] = nil
        DAP.Notify(ply, "sel_unselected", label)
    else
        sel[ent] = true
        DAP.Notify(ply, "sel_selected", label)
    end

    local n = 0
    for e,_ in pairs(sel) do
        if IsValid(e) then n = n + 1 else sel[e] = nil end
    end
    DAP.Notify(ply, "sel_count", n)
end

function DAP.ClearSelected(ply)
    if not IsValid(ply) then return end
    DAP.SelectedByPlayer[ply] = {}
    DAP.Notify(ply, "sel_cleared")
end

-- Best-effort AI disabled check. In most setups, "ai_disabled" is the authoritative server cvar.
-- We also try a few per-NPC signals for cases where only a single NPC is frozen/disabled.
function DAP.IsAIDisabled(ent)
    if not IsValid(ent) then return false end
    local cv = GetConVar("ai_disabled")
    if cv and cv:GetBool() then return true end

    if ent.IsNPC and ent:IsNPC() then
        if ent.IsAIEnabled and ent:IsAIEnabled() == false then return true end
        if ent.GetNPCState and ent:GetNPCState() == NPC_STATE_SCRIPT then return true end
        if ent.IsCurrentSchedule and ent:IsCurrentSchedule(SCHED_NPC_FREEZE) then return true end
        if ent.GetMoveType and ent:GetMoveType() == MOVETYPE_NONE then return true end
    end

    return false
end

-- If selection is non-empty:
--  - when selecting a dance, play on (selection + clicked entity)
--  - for pause/cancel, only apply to selection if the clicked entity is part of the selection
function DAP.GetTargetsForPlayer(ply, clickedEnt, selectionOnlyIfContainsClicked)
    local targets = {}

    local sel = DAP.SelectedByPlayer[ply]
    local hasSel = istable(sel) and next(sel) ~= nil

    if hasSel and selectionOnlyIfContainsClicked and IsValid(clickedEnt) and sel[clickedEnt] then
        for e,_ in pairs(sel) do
            if IsValid(e) then table.insert(targets, e) end
        end
        return targets
    end

    if hasSel and not selectionOnlyIfContainsClicked then
        for e,_ in pairs(sel) do
            if IsValid(e) then table.insert(targets, e) end
        end
        if IsValid(clickedEnt) and not sel[clickedEnt] then
            table.insert(targets, clickedEnt)
        end
        return targets
    end

    if IsValid(clickedEnt) then table.insert(targets, clickedEnt) end
    return targets
end

function DAP.LoadDances()
    local raw = readFileAny("define_dance.json")
    if not raw then
        dprint("define_dance.json not found (expected in data_static or data overrides)")
        DAP.Dances = {}
        return DAP.Dances
    end

    local tab = util.JSONToTable(raw)
    if not istable(tab) then
        dprint("Failed to parse define_dance.json")
        DAP.Dances = {}
        return DAP.Dances
    end

    DAP.Dances = tab
    return DAP.Dances
end

function DAP.GetDanceListForNet()
    if not next(DAP.Dances) then DAP.LoadDances() end
    local list = {}
    for id, def in pairs(DAP.Dances) do
        table.insert(list, {
            id = tostring(id),
            name = tostring(def and def.name or id)
        })
    end
    table.sort(list, function(a, b) return (a.name or "") < (b.name or "") end)
    return list
end

function DAP.SendDanceMenu(ply, ent)
    if not IsValid(ply) or not IsValid(ent) then return end
    net.Start("dap_open_menu")
        net.WriteEntity(ent)
        net.WriteTable(DAP.GetDanceListForNet())
    net.Send(ply)
end

local function buildFlexFramesFromJson(raw)
    local parsed = util.JSONToTable(raw)
    if not istable(parsed) then return nil end

    -- New compressed format:
    -- {
    --   schema="flex_anim_v2",
    --   mode="sparse",
    --   n_frames=...,
    --   flexes=[ "name0", "name1", ... ],
    --   frames=[ {["0"]=0.1, ["5"]=1.0}, {}, ... ]  -- only changed flexes per frame
    -- }
    if isstring(parsed.schema) and parsed.schema == "flex_anim_v2"
        and istable(parsed.flexes) and istable(parsed.frames) then

        local flexes = parsed.flexes
        local nFrames = tonumber(parsed.n_frames) or #parsed.frames
        if nFrames < 0 then nFrames = 0 end

        local frames = {} -- [frameNumber] = { [flexName] = weight } (SPARSE: only changed names)
        local allFlexNames = {} -- set of canonical names
        for _, nm in ipairs(flexes) do
            if nm ~= nil then
                allFlexNames[tostring(nm)] = true
            end
        end

        local maxFrame = math.max(0, nFrames - 1)
        for i = 0, maxFrame do
            local changeTab = parsed.frames[i + 1]
            if istable(changeTab) then
                local out = nil
                for k, v in pairs(changeTab) do
                    local idx = tonumber(k)
                    local w = tonumber(v) or 0
                    if idx ~= nil then
                        local nm = flexes[idx + 1]
                        if nm ~= nil then
                            out = out or {}
                            out[tostring(nm)] = w
                        end
                    else
                        -- If the producer ever stores names directly, accept them too.
                        out = out or {}
                        out[tostring(k)] = w
                    end
                end
                if out then
                    frames[i] = out
                end
            end
        end

        return frames, allFlexNames, maxFrame, true
    end

    -- Legacy format (uncompressed): array of { frame, flex_name=[...], value=[...] }
    local frames = {} -- [frameNumber] = { [flexName] = weight } (DENSE: full set)
    local allFlexNames = {} -- set
    local maxFrame = 0

    for _, entry in ipairs(parsed) do
        local frame = tonumber(entry.frame)
        local names = entry.flex_name
        local values = entry.value

        if frame and istable(names) and istable(values) then
            maxFrame = math.max(maxFrame, frame)
            frames[frame] = frames[frame] or {}

            for i, flexName in ipairs(names) do
                local nameStr = tostring(flexName)
                local w = tonumber(values[i]) or 0
                frames[frame][nameStr] = w
                allFlexNames[nameStr] = true
            end
        end
    end

    return frames, allFlexNames, maxFrame, false
end

local function buildFlexNameLowerMap(ent)
    local map = {}
    if not IsValid(ent) or not ent.GetFlexNum or not ent.GetFlexName then return map end
    local n = ent:GetFlexNum() or 0
    for i = 0, n - 1 do
        local nm = ent:GetFlexName(i)
        if isstring(nm) and nm ~= "" then
            map[string.lower(nm)] = i
        end
    end
    return map
end

local function findFlexId(ent, name, lowerMap)
    if not name or name == "" then return nil end
    local id = ent:GetFlexIDByName(name)
    if isnumber(id) and id >= 0 then return id end
    if istable(lowerMap) then
        local li = lowerMap[string.lower(name)]
        if isnumber(li) then return li end
    end
    return nil
end

local function resolveFlexIds(ent, allFlexNames)
    local ids = {}
    if not IsValid(ent) or not istable(allFlexNames) then return ids end
    if ent.GetFlexIDByName == nil or ent.SetFlexWeight == nil then return ids end

    -- Build a case-insensitive lookup from the model's flex list (helps with odd casing).
    local lowerMap = buildFlexNameLowerMap(ent)

    -- Ensure mapping table is loaded (ships in data_static/flex_mapping_table.txt)
    if DAP.FlexMapping == nil then
        DAP.LoadFlexMapping()
    end
    local mapping = DAP.FlexMapping or {}

    -- For each canonical name coming from the JSON, try canonical first, then its aliases.
    for canonical, _ in pairs(allFlexNames) do
        local row = mapping[canonical]
        if not istable(row) or #row == 0 then
            row = { canonical }
        end

        for _, candidate in ipairs(row) do
            local id = findFlexId(ent, candidate, lowerMap)
            if isnumber(id) and id >= 0 then
                -- Store under canonical key so frameData[canonical] still drives it.
                ids[canonical] = id
                break
            end
        end
    end

    return ids
end

local function applyFlexFrame(ent, state, frame)
    if not IsValid(ent) then return end
    if not state.enableFlex then return end
    if not istable(state.flexIds) or not istable(state.flexFrames) then return end

    local frameData = state.flexFrames[frame]
    if not istable(frameData) then frameData = {} end

    if state.flexSparse then
        -- Sparse (compressed): only apply changes for this frame; keep others as-is.
        for name, w in pairs(frameData) do
            local id = state.flexIds[name]
            if isnumber(id) and id >= 0 then
                ent:SetFlexWeight(id, tonumber(w) or 0)
            end
        end
    else
        -- Dense (legacy): drive all known flexes each frame (missing -> 0).
        for name, id in pairs(state.flexIds) do
            ent:SetFlexWeight(id, frameData[name] or 0)
        end
    end
end


-- Music groups (shared music for multi-NPC playback)
-- A single music channel is played per group, and it only stops when no dancers
-- remain active/valid in that group.
DAP.MusicGroups = DAP.MusicGroups or {} -- [groupId] = { musicFile, startAt, loop, volume, ents=set, paused=bool, broadcasted=bool }
DAP._NextMusicGroupId = DAP._NextMusicGroupId or 1

local function allocMusicGroupId()
    local id = tonumber(DAP._NextMusicGroupId) or 1
    id = math.floor(id)
    if id < 1 then id = 1 end
    DAP._NextMusicGroupId = id + 1
    if DAP._NextMusicGroupId > 0x7FFFFFFF then
        DAP._NextMusicGroupId = 1
    end
    return id
end

local function groupValidCount(g)
    if not g or not istable(g.ents) then return 0 end
    local n = 0
    for ent, _ in pairs(g.ents) do
        if IsValid(ent) then
            n = n + 1
        else
            g.ents[ent] = nil
        end
    end
    return n
end

function DAP.NewMusicGroup(musicFile, startAt, loop, volume)
    if not musicFile or musicFile == "" then return nil end
    local groupId = allocMusicGroupId()
    DAP.MusicGroups[groupId] = {
        musicFile = tostring(musicFile),
        startAt = startAt or CurTime(),
        loop = loop and true or false,
        volume = volume or 1,
        ents = {},
        paused = false,
        broadcasted = false,
    }
    return groupId
end

function DAP.MusicGroupAddEnt(groupId, ent)
    local g = DAP.MusicGroups[groupId]
    if not g or not istable(g.ents) then return end
    if not IsValid(ent) then return end
    g.ents[ent] = true
end

function DAP.BroadcastMusicGroupStart(groupId)
    local g = DAP.MusicGroups[groupId]
    if not g or g.broadcasted then return end

    local ents = {}
    for ent, _ in pairs(g.ents) do
        if IsValid(ent) then table.insert(ents, ent) end
    end

    if #ents <= 0 then
        DAP.MusicGroups[groupId] = nil
        return
    end

    net.Start("dap_music_group_start")
        net.WriteUInt(groupId, 32)
        net.WriteString(g.musicFile or "")
        net.WriteFloat(g.startAt or CurTime())
        net.WriteBool(g.loop and true or false)
        net.WriteFloat(g.volume or 1)
        net.WriteBool(g.paused and true or false)
        net.WriteUInt(#ents, 8)
        for _, ent in ipairs(ents) do
            net.WriteEntity(ent)
        end
    net.Broadcast()

    g.broadcasted = true
end

function DAP.BroadcastMusicGroupPause(groupId, paused)
    local g = DAP.MusicGroups[groupId]
    if not g then return end
    paused = paused and true or false
    if g.paused == paused then return end
    g.paused = paused

    net.Start("dap_music_group_pause")
        net.WriteUInt(groupId, 32)
        net.WriteBool(paused)
    net.Broadcast()
end

function DAP.BroadcastMusicGroupStop(groupId)
    if not groupId then return end
    net.Start("dap_music_group_stop")
        net.WriteUInt(groupId, 32)
    net.Broadcast()
end

function DAP.MusicGroupRemoveEnt(groupId, ent)
    local g = DAP.MusicGroups[groupId]
    if not g then return end

    if ent ~= nil then
        g.ents[ent] = nil
    end

    if groupValidCount(g) <= 0 then
        DAP.BroadcastMusicGroupStop(groupId)
        DAP.MusicGroups[groupId] = nil
    end
end

local function recalcGroupPaused(groupId)
    local g = DAP.MusicGroups[groupId]
    if not g or not istable(g.ents) then return end

    local shouldPause = false
    for ent, _ in pairs(g.ents) do
        local st = DAP.Active and DAP.Active[ent]
        if st and st.pauseReasons and (st.pauseReasons.manual or st.pauseReasons.game) then
            shouldPause = true
            break
        end
    end

    DAP.BroadcastMusicGroupPause(groupId, shouldPause)
end


function DAP.StopDance(ent)
    local state = DAP.Active[ent]
    if not state then return end

    local gid = state.musicGroupId

    if IsValid(ent) then
        -- Reset flexes we touched
        if istable(state.flexIds) then
            for _, id in pairs(state.flexIds) do
                ent:SetFlexWeight(id, 0)
            end
        end

        -- Restore position (if we applied an offset)
        if state.posApplied and state.origPos then
            ent:SetPos(state.origPos)
        end

        -- Restore original sequence
        if state.origSequence then
            ent:ResetSequence(state.origSequence)
            ent:SetCycle(state.origCycle or 0)
            ent:SetPlaybackRate(1)
        end
    end

    DAP.Active[ent] = nil

    -- Detach from music group (music stops only when the group becomes empty)
    if gid then
        DAP.MusicGroupRemoveEnt(gid, ent)
        recalcGroupPaused(gid)
    end
end

local function isPausedState(state)
    if not state or not istable(state.pauseReasons) then return false end
    return (state.pauseReasons.manual or state.pauseReasons.game) and true or false
end

function DAP.SetPauseReason(ent, reason, paused)
    local state = DAP.Active[ent]
    if not state then return false end
    if not IsValid(ent) then
        DAP.Active[ent] = nil
        return false
    end

    state.pauseReasons = state.pauseReasons or { manual = false, game = false }
    local before = isPausedState(state)

    state.pauseReasons[reason] = paused and true or false
    local after = isPausedState(state)

    if before == after then return after end

    if after then
        -- entering paused
        state.pauseStart = CurTime()
    else
        -- leaving paused
        local ps = state.pauseStart or CurTime()
        state.pausedAccum = (state.pausedAccum or 0) + (CurTime() - ps)
        state.pauseStart = nil
    end

    if state.musicGroupId then
        recalcGroupPaused(state.musicGroupId)
    end

    return after
end

function DAP.TogglePause(ent)
    local state = DAP.Active[ent]
    if not state then return false end
    local paused = isPausedState(state)
    return DAP.SetPauseReason(ent, "manual", not paused)
end

-- Build a sequence chain for long dances.
-- If the model contains base_2, base_3, ... we treat them as continuation segments.
-- Returns: { {name=..., id=..., dur=...}, ... }, totalDuration
local function buildSequenceChain(ent, baseName)
    local chain = {}
    if not IsValid(ent) or not isstring(baseName) or baseName == "" then
        return chain, 0
    end

    local function tryAdd(seqName)
        local id = ent:LookupSequence(seqName)
        if not isnumber(id) or id < 0 then return false end
        local dur = ent:SequenceDuration(id) or 0
        if not isnumber(dur) or dur <= 0 then return false end
        table.insert(chain, { name = seqName, id = id, dur = dur })
        return true
    end

    if not tryAdd(baseName) then
        return chain, 0
    end

    for i = 2, DAP_MAX_SEQ_SEGMENTS do
        local nm = baseName .. "_" .. i
        if not tryAdd(nm) then break end
    end

    local total = 0
    for _, seg in ipairs(chain) do
        total = total + (seg.dur or 0)
    end
    return chain, total
end

-- Given a chain and a time offset (seconds since start of the *sequence chain*),
-- return: segIndex, seg, localTimeInSeg
local function locateSequenceSegment(chain, t)
    if not istable(chain) or #chain <= 0 then return nil end
    t = tonumber(t) or 0
    if t < 0 then t = 0 end

    local acc = 0
    for i, seg in ipairs(chain) do
        local dur = seg.dur or 0
        if i == #chain or t < (acc + dur) then
            return i, seg, (t - acc)
        end
        acc = acc + dur
    end

    -- Fallback to the last segment
    local last = chain[#chain]
    return #chain, last, math.max(0, t - (acc - (last.dur or 0)))
end

function DAP.StartDance(ent, danceId, opts)
    if not IsValid(ent) then return false end
    if not next(DAP.Dances) then DAP.LoadDances() end

    opts = opts or {}
    local def = DAP.Dances[danceId]
    if not def then
        dprint("Unknown dance id:", danceId)
        return false
    end

    local enableMusic = (opts.enableMusic ~= false)
    local enableFlex = (opts.enableFlex ~= false)
    local loop = (opts.loop ~= nil) and (opts.loop and true or false) or cvLoop:GetBool()

    local startDelay = math.max(1.0, tonumber(opts.startDelay) or 1.0)
    local endEarly = math.max(0, tonumber(opts.endEarly) or 0)
    local zOffset = tonumber(opts.zOffset) or 0
    zOffset = math.Clamp(zOffset, -10, 10)


    -- Stop any existing dance
    DAP.StopDance(ent)

    local state = {
        id = danceId,

        startTime = CurTime(),
        startAt = CurTime() + startDelay,

        endEarly = endEarly,
        zOffset = zOffset,
        origPos = ent:GetPos(),
        posApplied = false,
        enableMusic = enableMusic,
        enableFlex = enableFlex,
        loop = loop,

        pauseReasons = { manual = false, game = false },
        pauseStart = nil,
        pausedAccum = 0,

        origSequence = ent:GetSequence(),
        origCycle = ent:GetCycle(),

        seqName = tostring(def.motion_sequence_name or ""),
        flexFile = tostring(def.motion_facial_anim_name or ""),
        musicFile = tostring(def.music_file_name or ""),

        flexFps = math.max(1, cvFlexFps:GetFloat()),

        lastFrame = nil,
    }

    -- Body sequence (supports long dances split across base, base_2, base_3, ...)
    local seqDur = 0
    if state.seqName ~= "" then
        local chain, total = buildSequenceChain(ent, state.seqName)
        if chain and #chain > 0 and total > 0 then
            state.seqChain = chain
            state.seqTotal = total
            seqDur = total

            -- Start on the first segment
            state.seqSegIndex = 1
            state.seqId = chain[1].id

            ent:ResetSequence(state.seqId)
            ent:SetCycle(0)
            ent:SetPlaybackRate(0) -- we drive the cycle ourselves
            ent:ResetSequenceInfo()
        else
            dprint("Entity does not have sequence:", state.seqName)
        end
    end

    -- Flex frames
    local flexDur = 0
    if enableFlex and state.flexFile ~= "" then
        local raw = readFileAny(state.flexFile)
        if raw then
            local frames, allFlexNames, maxFrame, isSparse = buildFlexFramesFromJson(raw)
            if frames and allFlexNames then
                state.flexFrames = frames
                state.flexSparse = isSparse and true or false
                state.maxFrame = maxFrame or 0
                state.flexIds = resolveFlexIds(ent, allFlexNames)
                if ent.SetFlexScale then ent:SetFlexScale(1) end

                -- For sparse flex animations, frames only store changes.
                -- Initialize all touched flexes to 0 so the baseline is deterministic.
                if istable(state.flexIds) then
                    for _, id in pairs(state.flexIds) do
                        if isnumber(id) and id >= 0 then
                            ent:SetFlexWeight(id, 0)
                        end
                    end
                end

                if state.maxFrame and state.maxFrame > 0 then
                    flexDur = (state.maxFrame + 1) / (state.flexFps or 30)
                end
            else
                dprint("Failed to parse flex file:", state.flexFile)
            end
        else
            dprint("Flex file not found:", state.flexFile)
        end
    end

    state.duration = math.max(seqDur or 0, flexDur or 0)
    if not state.duration or state.duration <= 0 then state.duration = 1 end
    state.stopAfter = math.max(0, state.duration - endEarly)

    -- When looping, allow "endEarly" to shorten the loop period (skip the tail each cycle)
    if state.loop then
        state.loopPeriod = math.Clamp(state.duration - endEarly, 0.0001, state.duration)
        if state.enableFlex and state.maxFrame and state.maxFrame > 0 then
            local fps = state.flexFps or 30
            state.loopFrames = math.max(1, math.min(state.maxFrame + 1, math.floor(state.loopPeriod * fps + 0.0001)))
        end
    end

    -- Music (client-side, group-based)
    if enableMusic and state.musicFile ~= "" then
        if opts and opts.musicGroupId then
            state.musicGroupId = opts.musicGroupId
            DAP.MusicGroupAddEnt(state.musicGroupId, ent)
            -- Caller may broadcast the group start after adding all dancers.
        else
            state.musicGroupId = DAP.NewMusicGroup(state.musicFile, state.startAt, state.loop, 1)
            if state.musicGroupId then
                DAP.MusicGroupAddEnt(state.musicGroupId, ent)
                DAP.BroadcastMusicGroupStart(state.musicGroupId)
            end
        end
    end

    DAP.Active[ent] = state
    return true
end

-- Per-frame driver (server)
hook.Add("Think", "DAP_DanceThink", function()
    for ent, state in pairs(DAP.Active) do
        if not IsValid(ent) then
            if state and state.musicGroupId then
                DAP.MusicGroupRemoveEnt(state.musicGroupId, ent)
                recalcGroupPaused(state.musicGroupId)
            end
            DAP.Active[ent] = nil
            continue
        end

        local now = CurTime()
        local effectiveNow = now
        if isPausedState(state) and state.pauseStart then
            effectiveNow = state.pauseStart
        end

        local startAt = state.startAt or state.startTime or now
        local elapsed = effectiveNow - startAt - (state.pausedAccum or 0)
        if elapsed < 0 then elapsed = 0 end

        -- Apply Z offset once the dance actually starts (after delay)
        if (not state.posApplied) and (state.zOffset and state.zOffset ~= 0) and now >= (state.startAt or now) then
            state.origPos = state.origPos or ent:GetPos()
            ent:SetPos(state.origPos + Vector(0, 0, state.zOffset))
            state.posApplied = true
        end

        -- End early (only when not looping)
        if not state.loop then
            if state.stopAfter and elapsed >= state.stopAfter then
                DAP.StopDance(ent)
                continue
            end
        end

        local duration = state.duration or 1

        -- Normalized time (seconds) within the active playback window.
        -- For looping, this is modulo the (possibly end-early-shortened) loop period.
        local tNorm = elapsed
        if duration > 0 then
            if state.loop then
                local loopPeriod = state.loopPeriod or duration
                loopPeriod = math.Clamp(loopPeriod, 0.0001, duration)
                tNorm = elapsed % loopPeriod
            else
                tNorm = math.Clamp(elapsed, 0, duration)
            end
        else
            tNorm = 0
        end

		-- Drive body animation using *body* duration (sequence chain length), not the
		-- overall dance duration (which may be extended by flex/music).
		-- This avoids slow playback when flex JSON duration exceeds Source's 5000-frame
		-- per-sequence ceiling (166.67s @ 30fps) and the body chain is shorter.
		local bodyDur = state.seqTotal or state.bodyDuration or duration
		if not bodyDur or bodyDur <= 0 then bodyDur = duration end
		local cycle = 0
		if bodyDur > 0 then
			cycle = math.Clamp(tNorm / bodyDur, 0, 1)
		end

        -- Body sequence
        -- If the dance is split across base, base_2, base_3, ... then we walk the chain
        -- and compute a per-segment cycle.
		if state.seqChain and state.seqTotal and state.seqTotal > 0 then
			-- Use real time for the body chain (seconds into the sequence chain).
			-- Do NOT scale body time to overall dance duration.
			local bodyT = tNorm

            local _, seg, localT = locateSequenceSegment(state.seqChain, bodyT)
            if seg and seg.id then
                if ent:GetSequence() ~= seg.id then
                    ent:ResetSequence(seg.id)
                    ent:SetPlaybackRate(0)
                    ent:ResetSequenceInfo()
                end

                ent:SetPlaybackRate(0)
                local segDur = seg.dur or 0
                local segCycle = 0
                if segDur > 0 then
                    segCycle = math.Clamp(localT / segDur, 0, 1)
                end
                ent:SetCycle(segCycle)
            end
        elseif state.seqId then
            -- Fallback: single segment sequence.
            if ent:GetSequence() ~= state.seqId then
                ent:ResetSequence(state.seqId)
                ent:SetPlaybackRate(0)
                ent:ResetSequenceInfo()
            end
            ent:SetPlaybackRate(0)
            ent:SetCycle(cycle)
        end

        -- Flex
        if state.enableFlex and state.maxFrame and state.maxFrame > 0 and state.flexFrames then
            local fps = state.flexFps or 30
            local frame = math.floor(elapsed * fps + 0.0001)

            if state.loop then
                local loopFrames = state.loopFrames or (state.maxFrame + 1)
                loopFrames = math.max(1, math.min(loopFrames, state.maxFrame + 1))
                frame = frame % loopFrames
            else
                if frame > state.maxFrame then frame = state.maxFrame end
            end

            if frame ~= state.lastFrame then
                state.lastFrame = frame
                applyFlexFrame(ent, state, frame)
            end
        end
    end
end)

-- Stop on NPC death (ensures music stops too)
hook.Add("OnNPCKilled", "DAP_StopOnNPCKilled", function(npc)
    if DAP.Active and DAP.Active[npc] then
        DAP.StopDance(npc)
    end
end)

-- Net: client selects a dance for an entity
net.Receive("dap_select_dance", function(_, ply)
    local clicked = net.ReadEntity()
    local danceId = tostring(net.ReadString() or "")

    local startDelay = tonumber(net.ReadFloat() or 0) or 0
    local endEarly = tonumber(net.ReadFloat() or 0) or 0
    local audioDelay = tonumber(net.ReadFloat() or 0) or 0
    audioDelay = math.Clamp(audioDelay, -1, 1)
    local zOffset = tonumber(net.ReadFloat() or 0) or 0
    local enableMusic = net.ReadBool()
    local enableFlex = net.ReadBool()
    local loop = cvLoop:GetBool()
    local requireAI = true

    -- v3+ clients always send: loop, require_ai (as bools).
    -- Note: net.BytesLeft() reports whole bytes and may be 0 even when bool bits remain,
    -- so we must read these unconditionally for the current protocol.
    loop = net.ReadBool()
    requireAI = net.ReadBool()

    -- Ignore any extra trailing bits/bools safely (consume up to 8 extra bools if present)
    for _ = 1, 8 do
        if net.BytesLeft and net.BytesLeft() <= 0 then break end
        net.ReadBool()
    end

    if not IsValid(ply) or not IsValid(clicked) then return end
    if not ply:Alive() then return end
    if clicked:IsPlayer() then return end
    if danceId == "" then return end

    local targets = DAP.GetTargetsForPlayer(ply, clicked, false)

    local opts = {
            startDelay = startDelay,
            endEarly = endEarly,
            audioDelay = audioDelay,
            zOffset = zOffset,
            enableMusic = enableMusic,
            enableFlex = enableFlex,
            loop = loop,
        }

    -- Create a shared music group so multi-NPC selection does not start multiple channels.
    if enableMusic then
        if not next(DAP.Dances) then DAP.LoadDances() end
        local def = DAP.Dances[danceId]
        local musicFile = def and tostring(def.music_file_name or "") or ""
        if musicFile ~= "" then
            local startAt = CurTime() + startDelay + (audioDelay or 0)
            opts.musicGroupId = DAP.NewMusicGroup(musicFile, startAt, loop, 1)
        end
    end

    local warnedAI = false

    for _, ent in ipairs(targets) do
        if IsValid(ent) and not ent:IsPlayer() and ent.GetModel and ent:GetModel() and ent:GetModel() ~= "" then
            local m = string.lower(ent:GetModel() or "")
            if not string.find(m, "sheepylord", 1, true) then
                DAP.Notify(ply, "warn_model_not_sheepylord", ent:GetModel() or "")
            end

            if requireAI and ent.IsNPC and ent:IsNPC() then
                if not DAP.IsAIDisabled(ent) then
                    if not warnedAI then
                        warnedAI = true
                        DAP.Notify(ply, "warn_ai_not_disabled")
                    end
                    continue
                end
            end

            DAP.StartDance(ent, danceId, opts)
        end
    end

    -- Start the group's music after we have added all valid dancers
    if opts.musicGroupId then
        DAP.BroadcastMusicGroupStart(opts.musicGroupId)
    end
end)

-- Pause/resume everything when the game is paused (singleplayer only).
net.Receive("dap_game_pause", function(_, ply)
    if not game.SinglePlayer() then return end
    local paused = net.ReadBool()

    for ent, state in pairs(DAP.Active) do
        if IsValid(ent) and state then
            DAP.SetPauseReason(ent, "game", paused and true or false)
        end
    end
end)

concommand.Add("dap_reload_dances", function(ply)
    if IsValid(ply) and not ply:IsAdmin() then return end
    DAP.LoadDances()
    dprint("Dances reloaded")
end)

concommand.Add("dap_reload_flex_mapping", function(ply)
    if IsValid(ply) and not ply:IsAdmin() then return end
    DAP.LoadFlexMapping()
    dprint("Flex mapping reloaded")
end)
