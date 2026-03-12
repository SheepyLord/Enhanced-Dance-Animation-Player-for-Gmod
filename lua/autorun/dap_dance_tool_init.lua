-- Dance Animation Player - Dance Selection Tool bootstrap
-- Sends the client UI, tool, and music client runtime to clients.

if SERVER then
    AddCSLuaFile("weapons/gmod_tool/stools/dap_dance_player.lua")
    AddCSLuaFile("autorun/client/dap_i18n.lua")
    AddCSLuaFile("autorun/client/dap_dance_menu.lua")
    AddCSLuaFile("autorun/client/dap_dance_music.lua")
end
