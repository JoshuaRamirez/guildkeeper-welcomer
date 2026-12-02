-- Welcomer.lua
-- GuildKeeper Welcomer: a GuildKeeper plugin. GuildKeeper holds the code; this folder only switches on welcoming
-- (GuildKeeper.Activate, GuildKeeper/Core/Core.lua). Switching on what is already on changes nothing, so this
-- folder can be ticked beside any other GuildKeeper plugin. Design:
-- Forever/Docs/GuildKeeper-Welcomer-Thin-Client-Design-2026-11-30.md.

local ADDON = ...
local GK = rawget(_G, "GuildKeeper")
if not (type(GK) == "table" and type(GK.Activate) == "function") then return end -- no GuildKeeper: nothing to switch on

for _, capability in ipairs({ "welcoming" }) do
	GK.Activate(capability, ADDON)
end
