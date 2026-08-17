-- ============================================================
--  HUB SCRIPT — built on Fluent UI
--  Search "CHANGE THIS" to personalise every section
--
--  KEY INDEX FORMAT (key_index.lua hosted on pastefy):
--    KeyIndex = {
--        ["mykey"] = {
--            {userId, expires},  -- 0 = permanent
--        },
--    }
-- ============================================================

local plr   = game:GetService("Players").LocalPlayer
local uis   = game:GetService("UserInputService")
local stgui = game:GetService("StarterGui")

-- CHANGE THIS: loading notification
if not getgenv().DisableNotification then
    stgui:SetCore("SendNotification", {
        Title    = "[My Hub]",                         -- CHANGE THIS
        Icon     = "rbxassetid://17280176207",         -- CHANGE THIS: your icon asset ID
        Text     = "My Hub is loading, please wait…", -- CHANGE THIS
        Duration = 5,
        Button1  = "Dismiss",
        Callback = function() end,
    })
end

-- ── External libraries ────────────────────────────────────────
local Fluent = loadstring(game:HttpGet(
    "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"
))()
local SaveManager = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"
))()
local InterfaceManager = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"
))()

-- ── Keys ──────────────────────────────────────────────────────
-- CHANGE THIS: point to your master key raw URL
scriptkey = game:HttpGet("https://pastefy.app/K3CkiCrr/raw")

-- CHANGE THIS: point to your key_index.lua raw URL (update this after
-- running whitelist_manager and pasting the new content into pastefy)
loadstring(game:HttpGet("https://pastefy.app/02uj0pdM/raw"))()

-- ── Access validation (expiry-aware) ─────────────────────────
--  KeyIndex format: { ["keystring"] = { {userId, expires}, … } }
--  expires = 0 → permanent | Unix timestamp → timed access
local function getPlayerAccess(userId, inputKey)
    local group = KeyIndex[inputKey]
    if not group then
        return false, "invalid"
    end

    for _, entry in ipairs(group) do
        local entryId, entryExpires

        if type(entry) == "table" then
            -- New format: {userId, expires}
            entryId      = entry[1]
            entryExpires = entry[2]
        else
            -- Legacy format fallback: plain userId number
            entryId      = entry
            entryExpires = 0
        end

        if entryId == userId then
            if entryExpires == 0 or os.time() < entryExpires then
                return true, "ok"
            else
                return false, "expired"
            end
        end
    end

    return false, "not_whitelisted"
end

-- ── Window ────────────────────────────────────────────────────
local Window = Fluent:CreateWindow({
    Title       = "My Hub " .. Fluent.Version, -- CHANGE THIS
    SubTitle    = "by YourName",               -- CHANGE THIS
    TabWidth    = 160,
    Size        = UDim2.fromOffset(580, 460),
    Acrylic     = true,
    Theme       = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl,
})

local Tabs = {
    Main     = Window:AddTab({ Title = "Key System", Icon = "key"      }),
    Settings = Window:AddTab({ Title = "Settings",   Icon = "settings" }),
}

local Options = Fluent.Options
Window:SelectTab(1)

local scriptkeyInput = ""

-- ── Key input ─────────────────────────────────────────────────
local Input = Tabs.Main:AddInput("KeyInput", {
    Title       = "Key",
    Default     = "",
    Placeholder = "Paste your key here",
    Numeric     = false,
    Finished    = false,
    Callback    = function(Value)
        scriptkeyInput = Value
    end,
})

Input:OnChanged(function()
    -- optional debug: print("Key field:", Input.Value)
end)

-- ── Verify button ─────────────────────────────────────────────
Tabs.Main:AddButton({
    Title = "Verify",
    Callback = function()

        -- Level 1: master key — bypasses userId check, works for anyone
        if scriptkeyInput == scriptkey then
            loadstring(game:HttpGet("https://pastefy.app/Vwf4Y4XJ/raw"))() -- CHANGE THIS: your payload URL
            Window:Destroy()
            return
        end

        -- Level 2: per-user key with expiry check
        local ok, reason = getPlayerAccess(plr.UserId, scriptkeyInput)

        if ok then
            loadstring(game:HttpGet("https://pastefy.app/Vwf4Y4XJ/raw"))() -- CHANGE THIS: same payload URL
            Window:Destroy()
            return
        end

        -- Rejected — show reason
        local title, content
        if reason == "expired" then
            title   = "Key Expired"
            content = "Your key has expired. Contact the hub owner to renew your access."
        elseif reason == "not_whitelisted" then
            title   = "Not Whitelisted"
            content = "You are not whitelisted for that key. Contact the hub owner."
        else
            title   = "Invalid Key"
            content = "The key you entered is incorrect. Check it and try again."
        end

        Window:Dialog({
            Title   = title,
            Content = content,
            Buttons = {{ Title = "OK", Callback = function() end }},
        })
    end,
})

-- ── Loaded notification ───────────────────────────────────────
Fluent:Notify({
    Title    = "My Hub",              -- CHANGE THIS
    Content  = "Script loaded successfully.",
    Duration = 8,
})

-- ── Save / interface managers ─────────────────────────────────
SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})

InterfaceManager:SetFolder("MyHubScripts")          -- CHANGE THIS: your folder name
SaveManager:SetFolder("MyHubScripts/specific-game") -- CHANGE THIS: your folder name

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)

SaveManager:LoadAutoloadConfig()
