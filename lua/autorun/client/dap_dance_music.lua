-- Dance Animation Player - client music runtime (group-based)
--
-- Server sends ONE music instance per dance group (even if multiple NPCs are selected).
-- The client keeps the sound playing as long as at least one dancer entity in that group
-- remains valid; the sound position follows the first valid dancer.
--
-- Uses sound.PlayFile so we can pause and stop reliably.
-- Also pauses/resumes locally when the game UI/console is open (singleplayer-friendly).

DanceAnimPlayer = DanceAnimPlayer or {}
local DAP = DanceAnimPlayer

DAP.ClientMusicGroups = DAP.ClientMusicGroups or {} -- [groupId] = { chan, ents, startAt, started, pausedFromServer, pausedByGame, loop, volume }

local function safeStopChannel(chan)
    if not chan then return end
    pcall(function() chan:Stop() end)
end

local function isGamePausedLocal()
    if game and game.IsPaused and game.IsPaused() then return true end
    if gui and gui.IsGameUIVisible and gui.IsGameUIVisible() then return true end
    if gui and gui.IsConsoleVisible and gui.IsConsoleVisible() then return true end
    if engine and engine.IsPaused and engine.IsPaused() then return true end
    return false
end

local function effectivePaused(st)
    return (st and (st.pausedFromServer or st.pausedByGame)) and true or false
end

local function pickAnchor(ents)
    if not istable(ents) then return nil end
    for _, ent in ipairs(ents) do
        if IsValid(ent) then return ent end
    end
    return nil
end

local function stopGroup(groupId)
    local st = DAP.ClientMusicGroups[groupId]
    if not st then return end
    safeStopChannel(st.chan)
    DAP.ClientMusicGroups[groupId] = nil
end

local function startChannelAligned(st)
    if not st or not st.chan then return end
    if st.started then return end

    local now = CurTime()
    local startAt = st.startAt or now
    local offset = now - startAt
    if offset < 0 then offset = 0 end
    -- Cap offset to avoid extreme seeks if time jumps; user slider is only +/-1s.
    if offset > 5 then offset = 5 end

    -- Try to seek before play (some channels support it), then ensure Play().
    if st.chan.SetTime then pcall(function() st.chan:SetTime(offset) end) end
    pcall(function() st.chan:Play() end)
    -- Some implementations require seeking after play; attempt again harmlessly.
    if st.chan.SetTime then pcall(function() st.chan:SetTime(offset) end) end

    st.started = true
end

local function applyPauseState(st)
    if not st or not st.chan then return end

    if effectivePaused(st) then
        if st.started then
            pcall(function() st.chan:Pause() end)
        end
        return
    end

    if CurTime() >= (st.startAt or 0) then
        if not st.started then
            startChannelAligned(st)
        else
            pcall(function() st.chan:Play() end)
        end
    end
end

-- Group start: one message -> one channel
net.Receive("dap_music_group_start", function()
    local groupId = net.ReadUInt(32)
    local musicFile = net.ReadString() or ""
    local startAt = net.ReadFloat() or CurTime()
    local loop = net.ReadBool()
    local volume = net.ReadFloat() or 1
    local pausedFromServer = net.ReadBool()

    local count = net.ReadUInt(8) or 0
    local ents = {}
    for i = 1, count do
        ents[i] = net.ReadEntity()
    end

    if musicFile == "" then return end

    stopGroup(groupId)

    local st = {
        groupId = groupId,
        ents = ents,
        chan = nil,
        startAt = startAt,
        started = false,
        pausedFromServer = pausedFromServer and true or false,
        pausedByGame = isGamePausedLocal(),
        loop = loop and true or false,
        volume = math.Clamp(volume or 1, 0, 1),
    }

    DAP.ClientMusicGroups[groupId] = st

    local path = tostring(musicFile)
    if not string.StartWith(path, "sound/") then
        path = "sound/" .. path
    end

    -- "3d" makes it positional; "noplay" allows us to start after delay
    sound.PlayFile(path, "3d noplay", function(chan, errId, errName)
        if not chan then return end

        -- If group was replaced/stopped before callback, kill this channel
        if DAP.ClientMusicGroups[groupId] ~= st then
            safeStopChannel(chan)
            return
        end

        local anchor = pickAnchor(st.ents)
        if not IsValid(anchor) then
            safeStopChannel(chan)
            DAP.ClientMusicGroups[groupId] = nil
            return
        end

        st.chan = chan
        pcall(function()
            chan:SetPos(anchor:GetPos())
            chan:SetVolume(st.volume)
            if chan.EnableLooping then chan:EnableLooping(st.loop) end
        end)

        applyPauseState(st)
    end)
end)

net.Receive("dap_music_group_pause", function()
    local groupId = net.ReadUInt(32)
    local paused = net.ReadBool()

    local st = DAP.ClientMusicGroups[groupId]
    if not st then return end

    st.pausedFromServer = paused and true or false
    applyPauseState(st)
end)

net.Receive("dap_music_group_stop", function()
    local groupId = net.ReadUInt(32)
    stopGroup(groupId)
end)

-- Auto-pause/resume for music when the game UI/console is open.
local lastGamePaused = nil

hook.Add("Think", "DAP_ClientMusicGroupThink", function()
    local gp = isGamePausedLocal()
    if lastGamePaused == nil then lastGamePaused = gp end

    if gp ~= lastGamePaused then
        lastGamePaused = gp

        -- Update all groups
        for _, st in pairs(DAP.ClientMusicGroups) do
            st.pausedByGame = gp and true or false
            applyPauseState(st)
        end

        -- Tell server to pause animations too (singleplayer only; server will ignore otherwise)
        if game and game.SinglePlayer and game.SinglePlayer() then
            net.Start("dap_game_pause")
                net.WriteBool(gp and true or false)
            net.SendToServer()
        end
    end

    for groupId, st in pairs(DAP.ClientMusicGroups) do
        local anchor = pickAnchor(st.ents)
        if not IsValid(anchor) then
            stopGroup(groupId)
        else
            if st.chan then
                pcall(function() st.chan:SetPos(anchor:GetPos()) end)

                -- Start after delay (if not paused)
                if (not st.started) and (not effectivePaused(st)) and CurTime() >= (st.startAt or 0) then
                    startChannelAligned(st)
                end
            end
        end
    end
end)
