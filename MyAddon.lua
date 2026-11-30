-- My Addon
-- One or two lines about what the addon does and how.

local ADDON_NAME = ...
local PREFIX = "|cff33ff99My Addon:|r "

local DEFAULTS = {
    enabled = true,
}

local db

local function Print(msg)
    print(PREFIX .. msg)
end

---------------------------------------------------------------------------
-- Saved settings
---------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:SetScript("OnEvent", function(self, event, name)
    if event == "ADDON_LOADED" and name == ADDON_NAME then
        MyAddonDB = MyAddonDB or {}
        db = MyAddonDB
        for k, v in pairs(DEFAULTS) do
            if db[k] == nil then db[k] = v end
        end
        self:UnregisterEvent("ADDON_LOADED")
    end
end)

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------
SLASH_MYADDON1 = "/myaddon"
SlashCmdList.MYADDON = function(msg)
    local cmd = (msg or ""):lower():match("^%s*(%S*)")
    if cmd == "on" or cmd == "off" then
        db.enabled = (cmd == "on")
        Print(db.enabled and "enabled" or "disabled")
    else
        Print("status: " .. (db.enabled and "on" or "off"))
        Print("/myaddon on | off")
    end
end
