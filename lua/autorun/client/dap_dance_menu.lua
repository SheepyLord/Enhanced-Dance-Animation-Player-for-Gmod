-- Dance Animation Player - client menu UI

local function cvFloat(name, default)
    local cv = GetConVar(name)
    if cv then return cv:GetFloat() end
    return default
end

local function cvBool(name, default)
    local cv = GetConVar(name)
    if cv then return cv:GetBool() end
    return default
end

local function sendSelect(ent, danceId)
    if not IsValid(ent) then return end
    if not isstring(danceId) then danceId = tostring(danceId or "") end

    local startDelay = cvFloat("dap_dance_player_start_delay", 1) or 1
    local endEarly = cvFloat("dap_dance_player_end_early", 1) or 1
    local audioDelay = cvFloat("dap_dance_player_audio_delay", 0) or 0
    audioDelay = math.Clamp(audioDelay, -1, 1)
    if math and math.Round then audioDelay = math.Round(audioDelay, 2) end
    local zOffset = cvFloat("dap_dance_player_zoffset", 2.4) or 2.4
    zOffset = math.Clamp(zOffset, -10, 10)

    local enableMusic = cvBool("dap_dance_player_enable_music", true)
    local enableFlex = cvBool("dap_dance_player_enable_flex", true)
    local loop = cvBool("dap_dance_player_loop", true)
    local requireAI = cvBool("dap_dance_player_require_ai", true)

    net.Start("dap_select_dance")
        net.WriteEntity(ent)
        net.WriteString(danceId)
        net.WriteFloat(startDelay)
        net.WriteFloat(endEarly)
        net.WriteFloat(audioDelay)
        net.WriteFloat(zOffset)
        net.WriteBool(enableMusic)
        net.WriteBool(enableFlex)
        net.WriteBool(loop)
        net.WriteBool(requireAI)
    net.SendToServer()
end

local function openDanceMenu(ent, dances)
    if not IsValid(ent) then return end
    if not istable(dances) then dances = {} end

    -- Sort by ID by default (numeric if possible, otherwise lexicographic).
    -- This keeps the menu deterministic even if define_dance.json order changes.
    table.sort(dances, function(a, b)
        local ida = a and (a.id or a.ID or a.dance_id)
        local idb = b and (b.id or b.ID or b.dance_id)
        local na = tonumber(ida)
        local nb = tonumber(idb)
        if na and nb then
            if na == nb then
                return tostring(a.name or "") < tostring(b.name or "")
            end
            return na < nb
        end
        local sa = tostring(ida or "")
        local sb = tostring(idb or "")
        if sa == sb then
            return tostring(a.name or "") < tostring(b.name or "")
        end
        return sa < sb
    end)


    local DAP = DanceAnimPlayer
    local L = (DAP and DAP.L) or function(_, s) return s end

    local frame = vgui.Create("DFrame")
    frame:SetTitle(L("menu_title"))
    frame:SetSize(420, 570)
    frame:Center()
    frame:MakePopup()

    local targetName = ent:GetClass()
    if ent.GetName and ent:GetName() and ent:GetName() ~= "" then
        targetName = ent:GetName()
    end

    local header = vgui.Create("DLabel", frame)
    header:SetPos(10, 30)
    header:SetSize(400, 40)
    header:SetText(L("menu_target", targetName))

    local list = vgui.Create("DListView", frame)
    list:SetPos(10, 70)
    list:SetSize(400, 380)
    list:AddColumn(L("menu_col_dance"))
    list:AddColumn(L("menu_col_id")):SetFixedWidth(120)

    for _, d in ipairs(dances) do
        list:AddLine(tostring(d.name or d.id), tostring(d.id))
    end

    local sAudio = vgui.Create("DNumSlider", frame)
    sAudio:SetPos(10, 465)
    sAudio:SetSize(400, 30)
    sAudio:SetText(L("menu_audio_delay"))
    sAudio:SetMin(-1)
    sAudio:SetMax(1)
    sAudio:SetDecimals(2)
    if sAudio.SetConVar then sAudio:SetConVar("dap_dance_player_audio_delay") end


    local btnPlay = vgui.Create("DButton", frame)
    btnPlay:SetPos(10, 505)
    btnPlay:SetSize(400, 35)
    btnPlay:SetText(L("menu_play"))
    btnPlay.DoClick = function()
        local line = list:GetSelectedLine()
        if not line then return end
        local row = list:GetLine(line)
        if not row then return end

        local danceId = row:GetValue(2)
        if not danceId or danceId == "" then return end
        sendSelect(ent, danceId)
        frame:Close()
    end

    if #dances == 0 then
        header:SetText(L("menu_target", targetName) .. "  |  " .. L("menu_none"))
        btnPlay:SetEnabled(false)
    else
        header:SetText(L("menu_target", targetName) .. "  |  " .. L("menu_available", #dances))
    end

    local hint = vgui.Create("DLabel", frame)
    hint:SetPos(10, 545)
    hint:SetSize(400, 14)
    hint:SetText(L("menu_tip"))
end

net.Receive("dap_open_menu", function()
    local ent = net.ReadEntity()
    local dances = net.ReadTable()
    openDanceMenu(ent, dances)
end)
