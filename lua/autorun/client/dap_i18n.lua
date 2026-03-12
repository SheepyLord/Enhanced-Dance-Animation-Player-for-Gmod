-- Dance Animation Player - client i18n + notifications

DanceAnimPlayer = DanceAnimPlayer or {}
local DAP = DanceAnimPlayer

local function isChinese()
    local cv = GetConVar("gmod_language")
    local lang = cv and cv:GetString() or ""
    lang = string.lower(lang or "")

    -- Common GMod language identifiers for Chinese
    if string.find(lang, "zh", 1, true) then return true end
    if lang == "schinese" or lang == "tchinese" then return true end
    if string.find(lang, "chinese", 1, true) then return true end

    return false
end

DAP.IsChinese = isChinese

DAP.Phrases = {
    en = {
        tool_name = "Enhanced Dance Animation Player",
        tool_desc = "Choose and play a dance on an NPC (Dance + Expression + Musik!). Made by Sheepylord.",
        tool_hint = "Left click an NPC to choose a dance. Right click to pause. Reload to cancel. Hold E for multi-select.",
        tool_left = "Open dance list (Hold E: toggle multi-select)",
        tool_right = "Pause / resume (selection-aware)",
        tool_reload = "Cancel / stop (Hold E: clear selection)",

        panel_help_1 = "Dance Player settings apply when you select a dance from the list.",
        panel_help_2 = "Multi-select: Hold E + LeftClick to select/unselect NPCs. Hold E + Reload to clear selection.",
        panel_start_delay = "Start delay (seconds)",
        panel_end_early = "End early (seconds)",
        panel_audio_delay = "Audio delay (seconds, -1 early / +1 late) [Account for Device Latency]",
        panel_zoffset = "Model Z offset while playing",
        panel_enable_music = "Enable music",
        panel_enable_flex = "Enable facial flex animation",
        panel_loop = "Loop dance",
        panel_require_ai = "Require NPC AI disabled",

        menu_title = "Dance Player",
        menu_target = "Target: %s",
        menu_col_dance = "Dance",
        menu_col_id = "ID",
        menu_audio_delay = "Audio delay (seconds)",
        menu_play = "Play selected dance",
        menu_none = "No dances found (check data_static/define_dance.json)",
        menu_available = "%d dances available",
        menu_tip = "Tip: Hold E + LeftClick to multi-select NPCs before choosing a dance.",

        sel_selected = "Selected: %s",
        sel_unselected = "Unselected: %s",
        sel_count = "Selected NPCs: %d (Hold E + LeftClick to toggle, Hold E + Reload to clear)",
        sel_cleared = "Selection cleared.",

        warn_model_not_sheepylord = "Warning: target model is not made by Sheepylord: %s, the anaimation may not work properly.",
        warn_ai_not_disabled = "NPC AI is not disabled. Disable AI first (e.g., run ai_disable or set ai_disabled 1), then try again.",
        warn_skipped_some = "Some targets were skipped because NPC AI is not disabled.",
    },
    zh = {
        tool_name = "增强舞蹈动画播放器",
        tool_desc = "在NPC上选择并播放舞蹈（动作序列 + 表情Flex + 音乐）。由 Sheepylord 制作。",
        tool_hint = "左键点击NPC选择舞蹈。右键暂停/继续。R键取消。按住E可多选。",
        tool_left = "打开舞蹈列表（按住E：切换多选）",
        tool_right = "暂停 / 继续（对多选生效）",
        tool_reload = "取消 / 停止（按住E：清空多选）",

        panel_help_1 = "这些设置会在你从列表里选择舞蹈时生效。",
        panel_help_2 = "多选：按住E + 左键选择/取消选择NPC；按住E + R键清空选择。",
        panel_start_delay = "开始延迟（秒）",
        panel_end_early = "提前结束（秒）",
        panel_audio_delay = "音乐延迟（秒，-1 提前 / +1 延后）[考虑设备延迟]",
        panel_zoffset = "播放时模型高度偏移",
        panel_enable_music = "启用音乐",
        panel_enable_flex = "启用表情Flex动画",
        panel_loop = "循环播放",
        panel_require_ai = "需要先禁用NPC AI",

        menu_title = "舞蹈播放器",
        menu_target = "目标：%s",
        menu_col_dance = "舞蹈",
        menu_col_id = "ID",
        menu_audio_delay = "音乐延迟（秒）",
        menu_play = "播放选中的舞蹈",
        menu_none = "未找到舞蹈（检查 data_static/define_dance.json）",
        menu_available = "可用舞蹈：%d 个",
        menu_tip = "提示：先按住E + 左键多选NPC，再选择舞蹈可同时播放。",

        sel_selected = "已选择：%s",
        sel_unselected = "已取消选择：%s",
        sel_count = "已选择NPC：%d（按住E+左键切换，按住E+R键清空）",
        sel_cleared = "已清空选择。",

        warn_model_not_sheepylord = "警告：目标模型不是由 Sheepylord 制作：%s，动画可能无法正常工作。",
        warn_ai_not_disabled = "NPC AI 未禁用。请先禁用AI（例如运行 ai_disable 或设置 ai_disabled 1），然后再试。",
        warn_skipped_some = "部分目标因为未禁用NPC AI 而被跳过。",
    }
}

function DAP.L(key, ...)
    local lang = isChinese() and "zh" or "en"
    local phrases = DAP.Phrases[lang] or DAP.Phrases.en
    local base = DAP.Phrases.en

    local fmt = (phrases and phrases[key]) or (base and base[key]) or tostring(key)
    if select("#", ...) > 0 then
        local ok, out = pcall(string.format, fmt, ...)
        if ok and out then return out end
    end
    return fmt
end

local function installLanguagePhrases(lang)
    -- IMPORTANT:
    -- language.Add() stores only ONE string per token (not per-language).
    -- The spawnmenu tool list often caches the *resolved* name early.
    -- So we (1) re-install on language changes and (2) force a toolmenu reload.

    local phrases = (lang == "zh") and DAP.Phrases.zh or DAP.Phrases.en
    phrases = phrases or DAP.Phrases.en

    language.Add("tool.dap_dance_player.name", phrases.tool_name or "Dance Animation Player")
    language.Add("tool.dap_dance_player.desc", phrases.tool_desc or "Choose and play a dance on an NPC.")
    language.Add("tool.dap_dance_player.0", phrases.tool_hint or "Left click an NPC to choose a dance.")
    language.Add("tool.dap_dance_player.left", phrases.tool_left or "Open dance list")
    language.Add("tool.dap_dance_player.right", phrases.tool_right or "Pause / resume")
    language.Add("tool.dap_dance_player.reload", phrases.tool_reload or "Cancel / stop")
end

local function installAndReload()
    local lang = isChinese() and "zh" or "en"
    installLanguagePhrases(lang)

    -- Refresh the spawnmenu tool list so it picks up the updated phrase.
    if spawnmenu and spawnmenu.ReloadToolMenu then
        spawnmenu.ReloadToolMenu()
    end
end

-- Install phrases as early as possible, then again after config/lang settles.
installAndReload()
timer.Simple(0, installAndReload)
timer.Simple(1, installAndReload)

hook.Add("Initialize", "DAP_InstallLanguagePhrases", installAndReload)
hook.Add("OnGamemodeLoaded", "DAP_InstallLanguagePhrases2", installAndReload)
hook.Add("InitPostEntity", "DAP_InstallLanguagePhrases3", function()
    timer.Simple(0, installAndReload)
end)

-- Re-apply when the spawnmenu opens (covers cases where the tool list was built before our override)
hook.Add("OnSpawnMenuOpen", "DAP_InstallLanguagePhrases_OnOpen", function()
    timer.Simple(0, installAndReload)
end)

-- Update phrases when player changes gmod_language
if cvars and cvars.AddChangeCallback then
    cvars.AddChangeCallback("gmod_language", function()
        timer.Simple(0, installAndReload)
        timer.Simple(0.25, installAndReload)
    end, "DAP_LangChange")
end

-- Server-to-client notifications (localized client-side)
net.Receive("dap_notify", function()
    local key = net.ReadString() or ""
    local args = net.ReadTable() or {}
    local msg = DAP.L(key, unpack(args))

    if chat and chat.AddText then
        chat.AddText(Color(0, 200, 255), "[DancePlayer] ", Color(255, 2, 255), msg)
    else
        print("[DancePlayer]", msg)
    end
end)
