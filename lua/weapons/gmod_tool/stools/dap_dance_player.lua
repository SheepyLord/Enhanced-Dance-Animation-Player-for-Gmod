-- Dance Animation Player - STool
-- Left click an NPC (or any entity with a model) to open a menu of dances defined in data_static/define_dance.json.
-- Selecting a dance plays: body sequence + facial flex JSON + music on the target(s).
--
-- Multi-select:
--   Hold E + LeftClick to toggle selection.
--   Hold E + Reload to clear selection.
-- Playing:
--   LeftClick (no E) -> open dance list
--   RightClick -> pause/resume (affects selection only if the clicked NPC is part of the selection)
--   Reload -> cancel/stop (affects selection only if the clicked NPC is part of the selection)

if SERVER then
    AddCSLuaFile()
end

TOOL.Category = "Animation"
TOOL.Name = "#tool.dap_dance_player.name"
TOOL.Command = nil
TOOL.ConfigName = ""

TOOL.ClientConVar = {
    start_delay = "2",
    end_early = "1",
    audio_delay = "0",
    zoffset = "0.5",
    enable_music = "1",
    enable_flex = "1",
    loop = "1",
    require_ai = "1",
}

if CLIENT then
    -- Fallback English phrases (i18n module will overwrite with localized text)
    language.Add("tool.dap_dance_player.name", "Dance Player")
    language.Add("tool.dap_dance_player.desc", "Select and play a dance sequence + facial flex + music on NPCs")
    language.Add("tool.dap_dance_player.0", "Left click an NPC to open the dance list.")
    language.Add("tool.dap_dance_player.left", "Open dance list / select target(s)")
    language.Add("tool.dap_dance_player.right", "Pause / resume")
    language.Add("tool.dap_dance_player.reload", "Cancel / stop")

    TOOL.Information = {
        { name = "left" },
        { name = "right" },
        { name = "reload" }
    }
end

local function validTarget(ent)
    if not IsValid(ent) or ent:IsWorld() then return false end
    if ent:IsPlayer() then return false end
    if not ent.GetModel or not ent:GetModel() or ent:GetModel() == "" then return false end
    return true
end

function TOOL:LeftClick(trace)
    if CLIENT then return true end

    local ply = self:GetOwner()
    local ent = trace.Entity
    if not validTarget(ent) then return false end

    -- Multi-select toggle
    if IsValid(ply) and ply:KeyDown(IN_USE) then
        if DanceAnimPlayer and DanceAnimPlayer.ToggleSelected then
            DanceAnimPlayer.ToggleSelected(ply, ent)
            return true
        end
        return true
    end

    if DanceAnimPlayer and DanceAnimPlayer.SendDanceMenu then
        DanceAnimPlayer.SendDanceMenu(ply, ent)
        return true
    end

    return false
end

function TOOL:RightClick(trace)
    if CLIENT then return true end

    local ply = self:GetOwner()
    local ent = trace.Entity
    if not validTarget(ent) then return false end

    if not (DanceAnimPlayer and DanceAnimPlayer.GetTargetsForPlayer and DanceAnimPlayer.TogglePause) then return false end

    local targets = DanceAnimPlayer.GetTargetsForPlayer(ply, ent, true)
    if not istable(targets) or #targets == 0 then return false end

    for _, t in ipairs(targets) do
        DanceAnimPlayer.TogglePause(t)
    end

    return true
end

function TOOL:Reload(trace)
    if CLIENT then return true end

    local ply = self:GetOwner()
    local ent = trace.Entity
    if not validTarget(ent) then return false end

    if IsValid(ply) and ply:KeyDown(IN_USE) then
        if DanceAnimPlayer and DanceAnimPlayer.ClearSelected then
            DanceAnimPlayer.ClearSelected(ply)
            return true
        end
        return true
    end

    if not (DanceAnimPlayer and DanceAnimPlayer.GetTargetsForPlayer and DanceAnimPlayer.StopDance) then return false end

    local targets = DanceAnimPlayer.GetTargetsForPlayer(ply, ent, true)
    for _, t in ipairs(targets) do
        DanceAnimPlayer.StopDance(t)
    end

    return true
end

if CLIENT then
    function TOOL.BuildCPanel(panel)
        local DAP = DanceAnimPlayer
        local L = (DAP and DAP.L) or function(_, s) return s end

        panel:Help(L("panel_help_1"))
        panel:Help(L("panel_help_2"))
        panel:NumSlider(L("panel_start_delay"), "dap_dance_player_start_delay", 0.5, 10, 1)
        panel:NumSlider(L("panel_end_early"), "dap_dance_player_end_early", 0, 10, 1)
        local sAudio = panel:NumSlider(L("panel_audio_delay"), "dap_dance_player_audio_delay", -2, 2, 2)
        if IsValid(sAudio) and sAudio.SetDecimals then sAudio:SetDecimals(2) end
        panel:NumSlider(L("panel_zoffset"), "dap_dance_player_zoffset", -10, 10, 1)
        panel:CheckBox(L("panel_enable_music"), "dap_dance_player_enable_music")
        panel:CheckBox(L("panel_enable_flex"), "dap_dance_player_enable_flex")
        panel:CheckBox(L("panel_loop"), "dap_dance_player_loop")
        panel:CheckBox(L("panel_require_ai"), "dap_dance_player_require_ai")
    end
end
