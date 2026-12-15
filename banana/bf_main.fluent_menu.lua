--[[
  ============================================================================
  BANANA CAT HUB (Blox Fruits) — FLUENT UI MENU & COMPATIBILITY ADAPTER
  ============================================================================
  Architecture : Standalone Fluent UI + Banana-to-Fluent Adapter wrapping
                 `banana/bf_main.reconstructed.lua` (Option A).
  Coverage     : All 158 `Settings[...]` keys, 6 named `:SetStage()` toggle
                 handles, `Options[name].FunctionCreate` (`applyWebConfig_31`),
                 `HoldSkillsSection` / `SelectSkillsSection`, `UI.CreateNoti`,
                 `Upval[67][1]` fighting-style/teleport flags, SaveManager &
                 InterfaceManager, and `pcall`-guarded `Hub.*` task loops.
  Lua / Luau   : Written in strict Lua 5.1 / Luau-compatible subset so it can
                 be syntax-checked both locally and inside Roblox Luau.
  ============================================================================
--]]

local BananaFluent = {}

local function getEnv()
    if type(getgenv) == "function" then
        local ok, env = pcall(getgenv)
        if ok and type(env) == "table" then
            return env
        end
    end
    return _G
end

local Env = getEnv()
local UserConfig = ...
if type(UserConfig) ~= "table" then
    UserConfig = Env.BananaFluentConfig or {}
end

local function isArray(tbl)
    if type(tbl) ~= "table" then
        return false
    end
    local count = 0
    for k, _ in pairs(tbl) do
        if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then
            return false
        end
        count = count + 1
    end
    return count == #tbl
end

local function shallowCopy(tbl)
    local out = {}
    if type(tbl) ~= "table" then
        return out
    end
    for k, v in pairs(tbl) do
        out[k] = v
    end
    return out
end

local function toBool(val)
    if type(val) == "boolean" then
        return val
    end
    if type(val) == "string" then
        local lower = string.lower(val)
        if lower == "true" or lower == "1" then
            return true
        end
        return false
    end
    return val and true or false
end

local function toNumberOrDefault(val, fallback)
    local num = tonumber(val)
    if num ~= nil then
        return num
    end
    return fallback
end

-- Extract only truthy keys as `{ [k] = true }` (required by `next, Settings['Select Mob']`).
local function normalizeMultiMap(val)
    local out = {}
    if type(val) ~= "table" then
        return out
    end
    if isArray(val) then
        for _, item in ipairs(val) do
            if type(item) == "string" and item ~= "" then
                out[item] = true
            end
        end
        return out
    end
    for k, v in pairs(val) do
        if v then
            out[k] = true
        end
    end
    return out
end

local function normalizePriorityList(val)
    local out = {}
    if type(val) == "table" then
        if isArray(val) then
            for _, item in ipairs(val) do
                if type(item) == "string" and item ~= "" then
                    table.insert(out, item)
                end
            end
            return out
        end
        for k, v in pairs(val) do
            if v and type(k) == "string" and k ~= "" then
                table.insert(out, k)
            end
        end
        table.sort(out)
    elseif type(val) == "string" and val ~= "" then
        for part in string.gmatch(val, "[^,]+") do
            local trimmed = string.gsub(part, "^%s*(.-)%s*$", "%1")
            if trimmed ~= "" then
                table.insert(out, trimmed)
            end
        end
    end
    return out
end

-- Normalize existing global `Settings` so reconstructed `""` defaults do not break checks.
Settings = Settings or Env.Settings or {}
Env.Settings = Settings

local DEFAULT_SETTING_TYPES = {
    ["% Health Player"] = { kind = "number", default = 40 },
    ["Distance Teleport Y"] = { kind = "number", default = 800 },
    ["Time Delay Kill"] = { kind = "number", default = 5 },
    ["Time Hop Server"] = { kind = "number", default = 5 },
    ["Value Collect Chest to Hop"] = { kind = "number", default = 20 },
    ["Value Speed Boat"] = { kind = "string", default = "200" },
    ["Values Azure Ember"] = { kind = "string", default = "10" },
    ["Use Method Teleport"] = { kind = "boolean", default = false },
    ["Select Boat"] = { kind = "string", default = "Brigade" },
    ["Select Boss"] = { kind = "string", default = "" },
    ["Select Friend"] = { kind = "string", default = "" },
    ["Select Method Kill Golem"] = { kind = "string", default = "Normal" },
    ["Select Owner Boat Find Leviathan"] = { kind = "string", default = "" },
    ["Select Player PVP"] = { kind = "string", default = "" },
    ["Select Raid"] = { kind = "string", default = "Flame" },
    ["Select Weapon"] = { kind = "string", default = "Melee" },
    ["Select Weapon Kill Golem"] = { kind = "string", default = "Melee" },
    ["Select Card Priority"] = { kind = "array", default = {} },
    ["Select Method Hop CDK1"] = { kind = "multimap", default = {} },
    ["Select Mob"] = { kind = "multimap", default = {} },
    ["Select Players Multi"] = { kind = "multimap", default = {} },
    ["Select Quest Fishing"] = { kind = "multimap", default = {} },
}

local function initSettingValue(key, kind, fallback)
    local cur = Settings[key]
    if kind == "number" then
        Settings[key] = toNumberOrDefault(cur, fallback)
    elseif kind == "boolean" then
        if type(cur) ~= "boolean" then
            Settings[key] = fallback and true or false
        end
    elseif kind == "multimap" then
        Settings[key] = normalizeMultiMap(cur)
    elseif kind == "array" then
        local arr = normalizePriorityList(cur)
        if #arr == 0 and type(fallback) == "table" then
            arr = shallowCopy(fallback)
        end
        Settings[key] = arr
    else
        if cur == nil then
            Settings[key] = fallback or ""
        end
    end
    return Settings[key]
end

for key, spec in pairs(DEFAULT_SETTING_TYPES) do
    initSettingValue(key, spec.kind, spec.default)
end

-- ============================================================================
-- 1. FLUENT LIBRARY & ADDONS LOADER
-- ============================================================================
local DEFAULT_FLUENT_URL = "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"
local DEFAULT_SAVE_URL = "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"
local DEFAULT_IFACE_URL = "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"

local function loadRemoteLua(url, label)
    if not game or type(game.HttpGet) ~= "function" then
        error("BananaFluent: `game:HttpGet` unavailable while loading " .. label)
    end
    local raw = game:HttpGet(url)
    local loader = loadstring or load
    local fn, err = loader(raw)
    if not fn then
        error("BananaFluent: failed to compile " .. label .. ": " .. tostring(err))
    end
    return fn()
end

local Fluent = UserConfig.Fluent or loadRemoteLua(UserConfig.FluentUrl or DEFAULT_FLUENT_URL, "Fluent")
local SaveManager = UserConfig.SaveManager or loadRemoteLua(UserConfig.SaveManagerUrl or DEFAULT_SAVE_URL, "SaveManager")
local InterfaceManager = UserConfig.InterfaceManager or loadRemoteLua(UserConfig.InterfaceManagerUrl or DEFAULT_IFACE_URL, "InterfaceManager")

-- Share Fluent.Options with global `Options` so both `applyWebConfig_31` and `SaveManager` see every widget.
Fluent.Options = Fluent.Options or {}
Options = Fluent.Options
Env.Options = Options

-- ============================================================================
-- 2. SAFE ROBLOX SERVICES & EXECUTION HELPERS
-- ============================================================================
local Players = game and game:GetService("Players") or nil
local LocalPlayer = Players and Players.LocalPlayer or nil

local function spawnTask(fn)
    if task and type(task.spawn) == "function" then
        return task.spawn(fn)
    end
    local co = coroutine.create(fn)
    coroutine.resume(co)
    return co
end

local function waitSeconds(sec)
    if task and type(task.wait) == "function" then
        return task.wait(sec)
    end
    return sec
end

local function getMinimizeKey()
    if Enum and Enum.KeyCode and Enum.KeyCode.LeftControl then
        return Enum.KeyCode.LeftControl
    end
    return "LeftControl"
end

local function makeWindowSize()
    if UDim2 and type(UDim2.fromOffset) == "function" then
        return UDim2.fromOffset(620, 480)
    end
    return { 620, 480 }
end

-- ============================================================================
-- 3. RUNTIME SHIMS, NOTIFIER & SCHEDULER STATE
-- ============================================================================
local NOTIFY_TITLE = "Banana Cat Hub"
local warnedKeys = {}
local HubCore = nil
local RuntimeCore = nil
local SkillHandles = {
    HoldDelay = {},
    SelectSkills = {},
}
local FightingStyleFlags = {
    ["Teleport Mirage"] = false,
    ["Teleport To Island"] = false,
    ["Teleport To Npc"] = false,
    ["Teleport Prehistoric Island"] = false,
    ["Sanguine Art"] = false,
    ["God Human"] = false,
    ["Dragon Talon"] = false,
    ["Electric Claw"] = false,
    ["Sharkman Karate"] = false,
    ["Death Step"] = false,
    ["SuperHuman"] = false,
    ["DragonClaw"] = false,
    ["Electro"] = false,
    ["Fishman Karate"] = false,
    ["Black Leg"] = false,
}

local function notifyUser(title, desc, duration)
    if Fluent and type(Fluent.Notify) == "function" then
        pcall(function()
            Fluent:Notify({
                Title = title or NOTIFY_TITLE,
                Content = tostring(desc or ""),
                Duration = tonumber(duration) or 5,
            })
        end)
    else
        print("[" .. tostring(title or NOTIFY_TITLE) .. "]", tostring(desc or ""))
    end
end

UI = UI or {}
UI.CreateNoti = function(opts)
    if type(opts) == "table" then
        notifyUser(opts.Title, opts.Desc or opts.Content, opts.ShowTime or opts.Duration)
    else
        notifyUser(NOTIFY_TITLE, opts, 5)
    end
end
Env.UI = UI
Env.CreateNoti = UI.CreateNoti

local function installDefaultGlobal(name, val)
    if rawget(Env, name) == nil then
        Env[name] = val
    end
    if rawget(_G, name) == nil then
        _G[name] = val
    end
end

-- `StackFarmOther` gates `farmSelectedMobs_15045`, `clearSeaEvents_601`, `autoChestAndDarkbeard_15212`.
if rawget(Env, "StackFarmOther") == nil and rawget(_G, "StackFarmOther") == nil then
    Env.StackFarmOther = true
    _G.StackFarmOther = true
end

installDefaultGlobal("WarnOnce", function(tag, message)
    local key = tostring(tag or message)
    if not warnedKeys[key] then
        warnedKeys[key] = true
        notifyUser(NOTIFY_TITLE, message or key, 5)
    end
end)

installDefaultGlobal("stripFont", function(text)
    if type(text) ~= "string" then
        return ""
    end
    local cleaned = string.gsub(text, "&lt;", "<")
    cleaned = string.gsub(cleaned, "&gt;", ">")
    cleaned = string.gsub(cleaned, "<[^>]+>", "")
    return cleaned
end)

installDefaultGlobal("DisplayNameToKey", setmetatable({}, {
    __index = function(_, key)
        return key
    end,
}))

installDefaultGlobal("EnsureAllTrueDefaults", function(key, items)
    if type(Settings[key]) ~= "table" or next(Settings[key]) == nil then
        local map = {}
        if type(items) == "table" then
            for _, item in ipairs(items) do
                map[item] = true
            end
        end
        Settings[key] = map
    end
    return Settings[key]
end)

installDefaultGlobal("PrepareMultiSelectList", function(baseList, savedMap, preferTrue)
    local out = {}
    if type(baseList) == "table" then
        for k, v in pairs(baseList) do
            if type(savedMap) == "table" and savedMap[k] ~= nil then
                out[k] = savedMap[k] and true or false
            elseif preferTrue then
                out[k] = v and true or false
            else
                out[k] = false
            end
        end
    end
    return out
end)

-- Supports both 2-arg `SaveSettings(key, val)` and 3-arg `SaveSettings(key, subKeyOrMap, state)` (`addSelectSkillsDropdown_22`).
local SaveSettingsImpl
local function syncOptionFromScript(key, val)
    local opt = Options[key]
    if not opt then
        return
    end
    if type(val) == "boolean" and opt.FunctionCreate and opt.FunctionCreate.SetStage then
        opt.FunctionCreate.SetStage(val)
    elseif opt.FunctionCreate and opt.FunctionCreate.SetValue then
        opt.FunctionCreate.SetValue(val)
    end
end

SaveSettingsImpl = function(key, valOrSub, subState)
    if key == nil then
        return
    end
    if subState ~= nil then
        if type(valOrSub) == "string" then
            if type(Settings[key]) ~= "table" then
                Settings[key] = {}
            end
            Settings[key][valOrSub] = subState and true or nil
        elseif type(valOrSub) == "table" then
            Settings[key] = normalizeMultiMap(valOrSub)
        else
            Settings[key] = subState
        end
    elseif type(valOrSub) == "table" and key == "Select Card Priority" then
        Settings[key] = normalizePriorityList(valOrSub)
    elseif type(valOrSub) == "table" and string.sub(tostring(key), 1, 13) == "Select Skills" then
        Settings[key] = normalizeMultiMap(valOrSub)
    else
        Settings[key] = valOrSub
    end
    syncOptionFromScript(key, Settings[key])
end

Env.SaveSettings = SaveSettingsImpl
_G.SaveSettings = SaveSettingsImpl
SaveSettings = SaveSettingsImpl

-- ============================================================================
-- 4. HUB TASK SCHEDULER & CORE LOADER (`bf_main.reconstructed.lua`)
-- ============================================================================
local TaskScheduler = {
    active = {},
    generations = {},
    errorsReported = {},
    destroyed = false,
}

-- Maps Settings keys (or groups) to Hub module functions & tick cadence.
local TASK_BINDINGS = {
    ["Kill Mob"] = { path = { "Quests_Farm", "farmSelectedMobs_15045" }, interval = 0.1 },
    ["Kill Boss"] = { path = { "Quests_Farm", "farmBosses_11583" }, interval = 0.1 },
    ["Kill All Boss"] = { path = { "Quests_Farm", "farmBosses_11583" }, interval = 0.1, id = "KillBossLoop" },
    ["Auto Quest Dragon Hunter"] = { path = { "Quests_Farm", "autoDragonHunterQuest_11946" }, interval = 0.1 },
    ["Auto Crafting Volcanic Magnet"] = { path = { "Quests_Farm", "autoCraftVolcanicMagnet_11814" }, interval = 0.15 },

    ["Auto Sea Event"] = { path = { "Sea_Leviathan", "autoSeaEvent_5218" }, interval = 0.1, id = "SeaEventMain" },
    ["Auto Sea Event Clear"] = { path = { "Sea_Leviathan", "clearSeaEvents_601" }, interval = 0.1, flag = "Auto Sea Event", id = "SeaEventCombat" },
    ["Speed Boat Auto Drive"] = { path = { "Sea_Leviathan", "autoDriveBoat_12362" }, interval = 0.1 },
    ["Auto Find Leviathan"] = { path = { "Sea_Leviathan", "autoLeviathan_11933" }, interval = 0.15, id = "LeviathanFind" },
    ["Multi Find Leviathan"] = { path = { "Sea_Leviathan", "autoLeviathan_11933" }, interval = 0.15, id = "LeviathanFind" },
    ["Auto Fire Shoot Heart Leviathan"] = { path = { "Sea_Leviathan", "fireLeviathanHarpoon_3596" }, interval = 0.25 },

    ["Auto Find Prehistoric Island"] = { path = { "Islands_Events", "findPrehistoricIsland_10573" }, interval = 0.2 },
    ["Auto Event Prehistoric Island"] = { path = { "Islands_Events", "runPrehistoricEvent_13384" }, interval = 0.15 },
    ["Fully Event Prehistoric Island"] = { path = { "Islands_Events", "runPrehistoricFull_10961" }, interval = 0.15 },
    ["Fully Trial Draco"] = { path = { "Islands_Events", "autoPrehistoricAndDracoTrial_7988" }, interval = 0.15 },
    ["Auto Pull Lever"] = { path = { "Islands_Events", "autoPullLever_11019" }, interval = 0.2 },
    ["Hop Server Kitsune Island"] = { path = { "Islands_Events", "hopKitsuneIsland_7667" }, interval = 0.25 },
    ["Auto Collect Bone"] = { runtimeFn = "runCollectBoneStep", interval = 0.3 },
    ["Auto Collect Egg"] = { runtimeFn = "runCollectEggStep", interval = 0.3 },

    ["Auto Upgrade Race V2-V3"] = { path = { "Races_Trials", "autoUpgradeRaceV2V3_7725" }, interval = 0.2 },
    ["Auto Upgrade Race V2-V3 Draco"] = { path = { "Races_Trials", "autoUpgradeDracoV2V3_4581" }, interval = 0.2 },
    ["Auto Quest Dojo Trainer"] = { path = { "Races_Trials", "autoDojoAndTrainDraco_1719" }, interval = 0.2, id = "DojoTrainLoop" },
    ["Auto Finish Train Quest"] = { path = { "Races_Trials", "autoDojoAndTrainDraco_1719" }, interval = 0.2, id = "DojoTrainLoop" },
    ["Auto Finish Train Draco Quest"] = { path = { "Races_Trials", "autoDojoAndTrainDraco_1719" }, interval = 0.2, id = "DojoTrainLoop" },
    ["Auto Trial"] = { path = { "Races_Trials", "autoMultiTrial_11350" }, interval = 0.15, id = "TrialLoop" },
    ["Multi Trial"] = { path = { "Races_Trials", "autoMultiTrial_11350" }, interval = 0.15, id = "TrialLoop" },
    ["Auto Get Cyborg"] = { path = { "Races_Trials", "autoGetCyborg_11495" }, interval = 0.2, id = "CyborgLoop" },
    ["Auto Get Fully Cyborg"] = { path = { "Races_Trials", "autoGetCyborg_11495" }, interval = 0.2, id = "CyborgLoop" },
    ["Auto Get Ghoul"] = { path = { "Races_Trials", "autoGetGhoul_16154" }, interval = 0.2 },

    ["Auto Get Rainbow Haki"] = { path = { "Weapons_Quests", "autoRainbowHaki_12733" }, interval = 0.2 },
    ["Auto Upgrade Sword Inventory"] = { path = { "Weapons_Quests", "autoUpgradeWeaponInv_291" }, interval = 0.25, id = "UpgradeWeaponLoop" },
    ["Auto Upgrade Gun Inventory"] = { path = { "Weapons_Quests", "autoUpgradeWeaponInv_291" }, interval = 0.25, id = "UpgradeWeaponLoop" },
    ["Auto Saber"] = { path = { "Weapons_Quests", "autoSaber_4256" }, interval = 0.2 },
    ["Auto UP Observation V2"] = { path = { "Weapons_Quests", "autoObsV2_14811" }, interval = 0.2 },
    ["Auto Tushita"] = { path = { "Weapons_Quests", "autoTushita_14597" }, interval = 0.2 },
    ["Auto Yoru Mini"] = { path = { "Weapons_Quests", "autoYoruMini_3794" }, interval = 0.2 },
    ["Auto Yama"] = { path = { "Weapons_Quests", "autoYama_11803" }, interval = 0.2 },
    ["Auto Soul Guitar"] = { path = { "Weapons_Quests", "autoSoulGuitar_5879" }, interval = 0.2 },
    ["Auto CDK"] = { path = { "Weapons_Quests", "autoCDK_12460" }, interval = 0.15 },

    ["Auto Raid"] = { path = { "Raid_Dungeon", "autoRaid_7910" }, interval = 0.15, id = "RaidLoop" },
    ["Auto Multi Raid"] = { path = { "Raid_Dungeon", "autoRaid_7910" }, interval = 0.15, id = "RaidLoop" },
    ["Auto Chest"] = { path = { "Raid_Dungeon", "autoChestAndDarkbeard_15212" }, interval = 0.1, id = "ChestLoop" },
    ["Auto Chest Hop"] = { path = { "Raid_Dungeon", "autoChestAndDarkbeard_15212" }, interval = 0.1, id = "ChestLoop" },
    ["Auto Attack Dungeon"] = { path = { "Raid_Dungeon", "chooseDungeonCard_6844" }, interval = 0.35 },
    ["Auto Collect Berry"] = { runtimeFn = "runCollectBerryStep", interval = 0.3 },

    ["Auto Fishing"] = { path = { "Events_ESP", "runFishingQuest_73" }, interval = 0.35 },
    ["ESP Player"] = { path = { "Events_ESP", "updatePlayerESP_8853" }, interval = 0.5 },
    ["ESP Fruit"] = { path = { "Islands_Events", "espDroppedFruits_654" }, interval = 0.5 },
    ["ESP Berry"] = { path = { "Events_ESP", "updateBerryESP_8188" }, interval = 0.5 },
    ["ESP Island"] = { path = { "Events_ESP", "updateIslandESP_13611" }, interval = 0.5 },

    ["Start Farm"] = { runtimeFn = "runStartFarmStep", interval = 0.1 },
    ["Bring Mob"] = { runtimeFn = "runBringMobAmbientStep", interval = 0.25 },
    ["Teleport Player"] = { runtimeFn = "runTeleportPlayerStep", interval = 0.15 },
    ["Follow Player Select"] = { runtimeFn = "runFollowPlayerStep", interval = 0.15 },
    ["Teleport To Fruit"] = { runtimeFn = "runTeleportFruitStep", interval = 0.25 },
    ["Auto Turn On V4"] = { runtimeFn = "runAutoTurnOnV4Step", interval = 0.5 },
    ["Auto Turn On V3 Near Door"] = { runtimeFn = "runAutoTurnOnV3Step", interval = 0.5 },
    ["Farm Observation"] = { runtimeFn = "runFarmObservationStep", interval = 0.25 },
}

local UNRECOVERED_EVENT_TOGGLES = {
    ["Auto Attack All Mob and Boss"] = true, ["Auto Attack Leviathan"] = true,
    ["Auto Buy Chip and Attack Law"] = true, ["Auto Celestial Soldier"] = true,
    ["Auto Collect Candy Spill"] = true, ["Auto Collect Soul Ember"] = true,
    ["Auto Destroy IDK"] = true, ["Auto Elite Hunter"] = true,
    ["Auto Event Halloween"] = true, ["Auto Factory"] = true,
    ["Auto Farm Jack o' Lantern & Pumpkin Snowman"] = true, ["Auto Farm Pumpkins"] = true,
    ["Auto Find Mirage"] = true, ["Auto Fix Volcano"] = true,
    ["Auto Halloween Bosses"] = true, ["Auto Kill Golem"] = true,
    ["Auto New World"] = true, ["Auto Pirate Raid"] = true,
    ["Auto Present Event"] = true, ["Auto Rip Commander"] = true,
    ["Auto Secret Quest"] = true, ["Auto Secret Quest Boss"] = true,
    ["Auto Secret Quest Side"] = true, ["Auto Sharkman Master"] = true,
    ["Auto Shipwright"] = true, ["Auto Spawn Kitsune Island"] = true,
    ["Auto Summon Great Pumpkin"] = true, ["Auto Summon Rip Indra"] = true,
    ["Auto Summon Soul Ember"] = true, ["Auto TTK"] = true,
    ["Auto Third World"] = true, ["Auto Touch Pad Haki"] = true,
    ["Auto Trial Draco"] = true, ["Auto Tween To Prehistoric Island"] = true,
    ["Attack Dough King"] = true, ["Attack Rip Indra"] = true,
    ["Attack Soul Reaper"] = true, ["Summon Darkbeard"] = true,
    ["Teleport Acient Clock"] = true, ["Teleport Frozen Dimension"] = true,
    ["Teleport To Kitsune Island"] = true,
}

local function resolveHubFn(path)
    if type(HubCore) ~= "table" or type(path) ~= "table" then
        return nil
    end
    local mod = HubCore[path[1]]
    if type(mod) ~= "table" then
        return nil
    end
    local fn = mod[path[2]]
    if type(fn) == "function" then
        return fn
    end
    return nil
end

local function evaluateGroupEnabled(groupId, primaryKey, binding)
    if binding.flag then
        return Settings[binding.flag] == true
    end
    if groupId == "KillBossLoop" then
        return Settings["Kill Boss"] == true or Settings["Kill All Boss"] == true
    elseif groupId == "LeviathanFind" then
        return Settings["Auto Find Leviathan"] == true or Settings["Multi Find Leviathan"] == true
    elseif groupId == "DojoTrainLoop" then
        return Settings["Auto Quest Dojo Trainer"] == true
            or Settings["Auto Finish Train Quest"] == true
            or Settings["Auto Finish Train Draco Quest"] == true
    elseif groupId == "TrialLoop" then
        return Settings["Auto Trial"] == true or Settings["Multi Trial"] == true
    elseif groupId == "CyborgLoop" then
        return Settings["Auto Get Cyborg"] == true or Settings["Auto Get Fully Cyborg"] == true
    elseif groupId == "UpgradeWeaponLoop" then
        return Settings["Auto Upgrade Sword Inventory"] == true or Settings["Auto Upgrade Gun Inventory"] == true
    elseif groupId == "RaidLoop" then
        return Settings["Auto Raid"] == true or Settings["Auto Multi Raid"] == true
    elseif groupId == "ChestLoop" then
        return Settings["Auto Chest"] == true or Settings["Auto Chest Hop"] == true
    end
    return Settings[primaryKey] == true
end

local function resolveTaskRunner(b)
    if b.runtimeFn and type(RuntimeCore) == "table" and type(RuntimeCore[b.runtimeFn]) == "function" then
        local rfn = RuntimeCore[b.runtimeFn]
        return function()
            return rfn(HubCore)
        end
    end
    return resolveHubFn(b.path)
end

local warnedUnrecovered = {}
function TaskScheduler.syncKey(settingKey, enabled)
    if settingKey == "Speed Boat Auto Drive" then
        _G.autoDrive = enabled and true or false
        Env.autoDrive = enabled and true or false
    end
    if enabled and UNRECOVERED_EVENT_TOGGLES[settingKey] and not warnedUnrecovered[settingKey] then
        warnedUnrecovered[settingKey] = true
        notifyUser(
            NOTIFY_TITLE,
            "'" .. tostring(settingKey) .. "' nam trong phan bytecode r_bc chua giai ma (khong co ham goc).",
            4
        )
    end
    local bindings = {}
    if TASK_BINDINGS[settingKey] then
        table.insert(bindings, { key = settingKey, b = TASK_BINDINGS[settingKey] })
    end
    if settingKey == "Auto Sea Event" and TASK_BINDINGS["Auto Sea Event Clear"] then
        table.insert(bindings, { key = "Auto Sea Event Clear", b = TASK_BINDINGS["Auto Sea Event Clear"] })
    end

    for _, item in ipairs(bindings) do
        local b = item.b
        local taskId = b.id or item.key
        local shouldRun = evaluateGroupEnabled(taskId, item.key, b)
        if shouldRun then
            if not TaskScheduler.active[taskId] and not TaskScheduler.destroyed then
                TaskScheduler.active[taskId] = true
                local nextGen = (TaskScheduler.generations[taskId] or 0) + 1
                TaskScheduler.generations[taskId] = nextGen
                spawnTask(function()
                    while not TaskScheduler.destroyed
                        and TaskScheduler.active[taskId]
                        and TaskScheduler.generations[taskId] == nextGen
                        and evaluateGroupEnabled(taskId, item.key, b) do
                        local fn = resolveTaskRunner(b)
                        if not fn then
                            waitSeconds(0.5)
                        else
                            local ok, err = pcall(fn)
                            if not ok then
                                if not TaskScheduler.errorsReported[taskId] then
                                    TaskScheduler.errorsReported[taskId] = true
                                    notifyUser(
                                        NOTIFY_TITLE,
                                        "Task '" .. tostring(taskId) .. "' loi runtime: " .. tostring(err),
                                        5
                                    )
                                end
                                waitSeconds(1)
                            else
                                waitSeconds(b.interval or 0.15)
                            end
                        end
                    end
                    if TaskScheduler.generations[taskId] == nextGen then
                        TaskScheduler.active[taskId] = nil
                        if next(TaskScheduler.active) == nil and type(Env.TweenManager) == "table" and type(Env.TweenManager.CancelCurrent) == "function" then
                            pcall(Env.TweenManager.CancelCurrent)
                        end
                    end
                end)
            end
        else
            TaskScheduler.active[taskId] = nil
            TaskScheduler.generations[taskId] = (TaskScheduler.generations[taskId] or 0) + 1
            if next(TaskScheduler.active) == nil and type(Env.TweenManager) == "table" and type(Env.TweenManager.CancelCurrent) == "function" then
                pcall(Env.TweenManager.CancelCurrent)
            end
        end
    end
end

-- Patch VM `Upval[...]` tables on loaded `Hub` closures when `debug.getupvalue` exists.
local function patchHubUpvalues(hub)
    local getUpvalFn = (type(debug) == "table" and type(debug.getupvalue) == "function" and debug.getupvalue)
        or (type(getupvalue) == "function" and getupvalue)
        or nil
    if type(hub) ~= "table" or not getUpvalFn then
        return false
    end
    local targetFn = hub.Movement_Noclip and hub.Movement_Noclip.isAnyAutoEnabled_67
    if type(targetFn) ~= "function" then
        return false
    end
    local upvalTable = nil
    local idx = 1
    while true do
        local name, val = getUpvalFn(targetFn, idx)
        if not name then
            break
        end
        if name == "Upval" and type(val) == "table" then
            upvalTable = val
            break
        end
        idx = idx + 1
    end
    if type(upvalTable) ~= "table" then
        return false
    end

    upvalTable[67] = { [1] = FightingStyleFlags }
    upvalTable[7988] = { [1] = Options["Auto Turn On V4"] }
    upvalTable[1251] = { [1] = LocalPlayer or { Name = "" } }
    upvalTable[8973] = { [1] = LocalPlayer or { Name = "" } }
    upvalTable[16110] = { [1] = LocalPlayer or { Name = "" } }
    upvalTable[9128] = { [1] = {} }
    upvalTable[73] = { [1] = { ["Caught"] = true, ["Quest"] = true } }
    return true
end

local function loadRuntimeLayer()
    if type(UserConfig.Runtime) == "table" then
        RuntimeCore = UserConfig.Runtime
    elseif type(Env.BananaRuntime) == "table" then
        RuntimeCore = Env.BananaRuntime
    elseif UserConfig.AutoLoadRuntime ~= false then
        local candidates = { "banana/bf_main.runtime.lua", "bf_main.runtime.lua" }
        for _, path in ipairs(candidates) do
            if type(isfile) == "function" and type(readfile) == "function" and isfile(path) then
                local okRead, src = pcall(readfile, path)
                if okRead and type(src) == "string" and #src > 0 then
                    local loader = loadstring or load
                    local fn = loader(src)
                    if fn then
                        local okRun, res = pcall(fn)
                        if okRun and type(res) == "table" then
                            RuntimeCore = res
                            break
                        end
                    end
                end
            elseif type(loadfile) == "function" then
                local fn = loadfile(path)
                if fn then
                    local okRun, res = pcall(fn)
                    if okRun and type(res) == "table" then
                        RuntimeCore = res
                        break
                    end
                end
            end
        end
    end
    if type(RuntimeCore) == "table" then
        Env.BananaRuntime = RuntimeCore
        if type(RuntimeCore.installGlobals) == "function" then
            pcall(RuntimeCore.installGlobals, Options, FightingStyleFlags)
        end
        return true
    end
    return false
end

local function loadHubCore(explicitPath, forceLoad)
    if not RuntimeCore or forceLoad then
        loadRuntimeLayer()
    end
    if type(UserConfig.Hub) == "table" and not forceLoad then
        HubCore = UserConfig.Hub
    elseif type(Env.BananaHub) == "table" and not forceLoad then
        HubCore = Env.BananaHub
    elseif forceLoad or UserConfig.AutoLoadHub ~= false then
        local candidates = {}
        if type(explicitPath) == "string" and explicitPath ~= "" then
            table.insert(candidates, explicitPath)
        end
        if type(UserConfig.CorePath) == "string" and UserConfig.CorePath ~= "" then
            table.insert(candidates, UserConfig.CorePath)
        end
        table.insert(candidates, "banana/bf_main.reconstructed.lua")
        table.insert(candidates, "bf_main.reconstructed.lua")

        for _, path in ipairs(candidates) do
            if type(isfile) == "function" and type(readfile) == "function" and isfile(path) then
                local okRead, src = pcall(readfile, path)
                if okRead and type(src) == "string" and #src > 0 then
                    local loader = loadstring or load
                    local fn, compileErr = loader(src)
                    if fn then
                        local okRun, res = pcall(fn)
                        if okRun and type(res) == "table" then
                            HubCore = res
                            break
                        else
                            warn("[BananaFluent] Error running core " .. path .. ": " .. tostring(res))
                        end
                    else
                        warn("[BananaFluent] Error compiling core " .. path .. ": " .. tostring(compileErr))
                    end
                end
            elseif type(loadfile) == "function" then
                local fn = loadfile(path)
                if fn then
                    local okRun, res = pcall(fn)
                    if okRun and type(res) == "table" then
                        HubCore = res
                        break
                    end
                end
            end
        end
    end

    if type(HubCore) == "table" then
        Env.BananaHub = HubCore
        if RuntimeCore and type(RuntimeCore.bindHub) == "function" then
            pcall(RuntimeCore.bindHub, HubCore, Options, FightingStyleFlags)
        else
            patchHubUpvalues(HubCore)
        end
        return true
    end
    return false
end

-- ============================================================================
-- 5. BANANA-TO-FLUENT CONTROL ADAPTER
-- ============================================================================
local NamedToggleHandles = {}
local DynamicPlayerDropdowns = {}
local RegisteredSettings = {}
local PrioritySelectedOrder = {}

local function getOnlinePlayerNames()
    local list = {}
    if not Players then
        return list
    end
    local ok, children = pcall(function()
        return Players:GetPlayers()
    end)
    if not ok or type(children) ~= "table" then
        children = Players:GetChildren()
    end
    local myName = LocalPlayer and LocalPlayer.Name or nil
    for _, plr in ipairs(children or {}) do
        if plr and plr.Name and plr.Name ~= myName then
            table.insert(list, plr.Name)
        end
    end
    table.sort(list)
    if #list == 0 then
        table.insert(list, "(No Other Players)")
    end
    return list
end

local function refreshPlayerDropdowns()
    local names = getOnlinePlayerNames()
    for _, item in ipairs(DynamicPlayerDropdowns) do
        local dd = item.dropdown
        if dd and type(dd.SetValues) == "function" then
            pcall(function()
                dd:SetValues(names)
            end)
        end
        if dd and type(dd.BuildDropdownList) == "function" then
            pcall(function()
                dd:BuildDropdownList()
            end)
        end
    end
    return names
end

-- Attaches `Options[key].type` + `.FunctionCreate` (`applyWebConfig_31`) without clobbering Fluent `.Type`.
local function attachBananaContract(optionObj, settingKey, controlType, setterFn, subValueFn)
    if type(optionObj) ~= "table" then
        return optionObj
    end
    optionObj.type = controlType
    local fnTable = {}
    local function setStage(a, b)
        local raw = (a == fnTable or a == optionObj) and b or a
        setterFn(toBool(raw))
    end
    local function setValue(a, b)
        local raw = (a == fnTable or a == optionObj) and b or a
        setterFn(raw)
    end
    -- Note: `applyWebConfig_31` enters `SetStage` only when `FunctionCreate.SetValue` is nil on toggles.
    if controlType ~= "toggle" then
        fnTable.SetValue = setValue
    end
    fnTable.SetStage = setStage
    fnTable.SetSubValue = subValueFn or function() end
    optionObj.FunctionCreate = fnTable
    if not optionObj.SetStage then
        optionObj.SetStage = function(selfOrVal, val)
            if selfOrVal == optionObj then
                setStage(val)
            else
                setStage(selfOrVal)
            end
        end
    end
    Options[settingKey] = optionObj
    RegisteredSettings[settingKey] = optionObj
    return optionObj
end

local function setOptionValueCompat(handle, value)
    if type(handle.SetValue) == "function" then
        handle:SetValue(value)
    else
        handle.Value = value
    end
end

local function addToggleControl(container, spec)
    local key = spec.key
    local initial = spec.targetTable and toBool(spec.targetTable[key]) or toBool(Settings[key])
    if not spec.targetTable then
        Settings[key] = initial
    end

    local toggle = container:AddToggle(key, {
        Title = spec.title or key,
        Description = spec.desc or "",
        Default = initial,
    })

    local guard = false
    local function applyBool(val, skipUiSync)
        if guard then
            return
        end
        guard = true
        local b = toBool(val)
        if spec.targetTable then
            spec.targetTable[key] = b
        else
            Settings[key] = b
        end
        if not skipUiSync then
            setOptionValueCompat(toggle, b)
        end
        if type(spec.onChange) == "function" then
            pcall(spec.onChange, b)
        end
        if not spec.targetTable then
            TaskScheduler.syncKey(key, b)
        end
        guard = false
    end

    if type(toggle.OnChanged) == "function" then
        toggle:OnChanged(function(val)
            local resolved = val
            if resolved == nil then
                resolved = toggle.Value
            end
            applyBool(resolved, true)
        end)
    end

    attachBananaContract(toggle, key, "toggle", function(val)
        applyBool(val, false)
    end)

    if spec.globalName then
        Env[spec.globalName] = toggle
        _G[spec.globalName] = toggle
        NamedToggleHandles[spec.globalName] = toggle
    end

    return toggle
end

local function addDropdownControl(container, spec)
    local key = spec.key
    local values = spec.dynamicPlayers and getOnlinePlayerNames() or shallowCopy(spec.values or {})
    if #values == 0 then
        values = { "(None)" }
    end

    local multi = spec.multi == true
    local defaultVal
    if spec.priority then
        PrioritySelectedOrder = shallowCopy(Settings[key] or {})
        defaultVal = {}
        for _, name in ipairs(PrioritySelectedOrder) do
            defaultVal[name] = true
        end
        multi = true
    elseif multi then
        defaultVal = shallowCopy(Settings[key] or {})
    else
        defaultVal = Settings[key]
        if not defaultVal or defaultVal == "" or defaultVal == "(No Other Players)" then
            defaultVal = spec.default or values[1]
            if defaultVal == "(No Other Players)" then
                defaultVal = ""
            end
            Settings[key] = defaultVal
        else
            local found = false
            for _, v in ipairs(values) do
                if v == defaultVal then
                    found = true
                    break
                end
            end
            if not found then
                table.insert(values, 1, defaultVal)
            end
        end
    end

    local dd = container:AddDropdown(key, {
        Title = spec.title or key,
        Description = spec.desc or "",
        Values = values,
        Multi = multi,
        Default = defaultVal,
    })

    local guard = false
    local function applyValue(val, skipUiSync)
        if guard then
            return
        end
        guard = true
        if spec.priority then
            local updated
            if isArray(val) then
                updated = normalizePriorityList(val)
            else
                local selectedMap = normalizeMultiMap(val)
                updated = {}
                for _, existing in ipairs(PrioritySelectedOrder) do
                    if selectedMap[existing] then
                        table.insert(updated, existing)
                        selectedMap[existing] = nil
                    end
                end
                local rest = {}
                for k, _ in pairs(selectedMap) do
                    table.insert(rest, k)
                end
                table.sort(rest)
                for _, k in ipairs(rest) do
                    table.insert(updated, k)
                end
            end
            PrioritySelectedOrder = updated
            Settings[key] = shallowCopy(updated)
            if not skipUiSync then
                local uiMap = {}
                for _, item in ipairs(updated) do
                    uiMap[item] = true
                end
                setOptionValueCompat(dd, uiMap)
            end
            if type(spec.onChange) == "function" then
                pcall(spec.onChange, shallowCopy(updated))
            end
        elseif multi then
            local cleaned = normalizeMultiMap(val)
            Settings[key] = cleaned
            if not skipUiSync then
                setOptionValueCompat(dd, cleaned)
            end
            if type(spec.onChange) == "function" then
                pcall(spec.onChange, shallowCopy(cleaned))
            end
        else
            local picked = tostring(val or "")
            if picked == "(No Other Players)" then
                picked = ""
            end
            Settings[key] = picked
            if not skipUiSync then
                setOptionValueCompat(dd, val)
            end
            if type(spec.onChange) == "function" then
                pcall(spec.onChange, picked)
            end
        end
        guard = false
    end

    if type(dd.OnChanged) == "function" then
        dd:OnChanged(function(val)
            local resolved = val
            if resolved == nil then
                resolved = dd.Value
            end
            applyValue(resolved, true)
        end)
    end

    local bType = spec.priority and "priority_dropdown" or "dropdown"
    attachBananaContract(dd, key, bType, function(val)
        applyValue(val, false)
    end)

    if spec.dynamicPlayers then
        table.insert(DynamicPlayerDropdowns, { key = key, dropdown = dd })
    end

    return dd
end

local function addSliderControl(container, spec)
    local key = spec.key
    local initial = toNumberOrDefault(Settings[key], spec.default or spec.min or 0)
    Settings[key] = initial

    local slider = container:AddSlider(key, {
        Title = spec.title or key,
        Description = spec.desc or "",
        Default = initial,
        Min = spec.min or 0,
        Max = spec.max or 100,
        Rounding = spec.rounding or 0,
    })

    local guard = false
    local function applyNumber(val, skipUiSync)
        if guard then
            return
        end
        guard = true
        local num = toNumberOrDefault(val, spec.default or 0)
        Settings[key] = num
        if not skipUiSync then
            setOptionValueCompat(slider, num)
        end
        if type(spec.onChange) == "function" then
            pcall(spec.onChange, num)
        end
        guard = false
    end

    if type(slider.OnChanged) == "function" then
        slider:OnChanged(function(val)
            local resolved = val
            if resolved == nil then
                resolved = slider.Value
            end
            applyNumber(resolved, true)
        end)
    end

    attachBananaContract(slider, key, "slider", function(val)
        applyNumber(val, false)
    end)

    return slider
end

local function addInputControl(container, spec)
    local key = spec.key
    local initial = tostring(Settings[key] or spec.default or "")
    Settings[key] = initial

    local input = container:AddInput(key, {
        Title = spec.title or key,
        Description = spec.desc or "",
        Default = initial,
        Placeholder = spec.placeholder or "",
        Numeric = spec.numeric == true,
        Finished = spec.finished == true,
    })

    local guard = false
    local function applyText(val, skipUiSync)
        if guard then
            return
        end
        guard = true
        local strVal = tostring(val or "")
        Settings[key] = strVal
        if not skipUiSync then
            setOptionValueCompat(input, strVal)
        end
        if type(spec.onChange) == "function" then
            pcall(spec.onChange, strVal)
        end
        guard = false
    end

    if type(input.OnChanged) == "function" then
        input:OnChanged(function(val)
            local resolved = val
            if resolved == nil then
                resolved = input.Value
            end
            applyText(resolved, true)
        end)
    end

    attachBananaContract(input, key, "box", function(val)
        applyText(val, false)
    end)

    return input
end

-- Helper for comma-separated custom multi lists (Mobs / Fishing Quests) alongside their multi dropdowns.
local function addCustomListInput(container, targetKey, ddHandle, title, placeholder)
    local id = targetKey .. " (Custom CSV)"
    local inp = container:AddInput(id, {
        Title = title,
        Description = "Nhap nhieu ten cach nhau boi dau phay (,) de them vao " .. targetKey,
        Default = "",
        Placeholder = placeholder or "VD: Mob A, Mob B",
        Finished = true,
    })
    if type(inp.OnChanged) == "function" then
        inp:OnChanged(function(val)
            local raw = tostring(val ~= nil and val or inp.Value or "")
            if raw == "" then
                return
            end
            local merged = shallowCopy(Settings[targetKey] or {})
            local valueList = {}
            for k, _ in pairs(merged) do
                table.insert(valueList, k)
            end
            for part in string.gmatch(raw, "[^,]+") do
                local item = string.gsub(part, "^%s*(.-)%s*$", "%1")
                if item ~= "" then
                    merged[item] = true
                    table.insert(valueList, item)
                end
            end
            table.sort(valueList)
            if ddHandle and type(ddHandle.SetValues) == "function" then
                pcall(function()
                    ddHandle:SetValues(valueList)
                end)
            end
            if Options[targetKey] and Options[targetKey].FunctionCreate then
                Options[targetKey].FunctionCreate.SetValue(merged)
            else
                Settings[targetKey] = merged
            end
        end)
    end
    return inp
end

-- ============================================================================
-- 6. WINDOW & TAB SCHEMA (ALL 158 SETTINGS + FIGHTING STYLES)
-- ============================================================================
local Window = Fluent:CreateWindow({
    Title = "Banana Cat Hub",
    SubTitle = "Blox Fruits (Fluent Edition)",
    TabWidth = 165,
    Size = makeWindowSize(),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = getMinimizeKey(),
})

local Tabs = {
    Home = Window:AddTab({ Title = "Home & Core", Icon = "home" }),
    MainFarm = Window:AddTab({ Title = "Main Farm", Icon = "sword" }),
    Weapons = Window:AddTab({ Title = "Weapons & Quests", Icon = "shield" }),
    SeaEvents = Window:AddTab({ Title = "Sea & Leviathan", Icon = "compass" }),
    Islands = Window:AddTab({ Title = "Islands & Draco", Icon = "flame" }),
    Races = Window:AddTab({ Title = "Races & Trials", Icon = "zap" }),
    Raids = Window:AddTab({ Title = "Raid & Dungeon", Icon = "skull" }),
    EventsESP = Window:AddTab({ Title = "Events, ESP & PvP", Icon = "eye" }),
    Skills = Window:AddTab({ Title = "Skills & Styles", Icon = "sparkles" }),
    Settings = Window:AddTab({ Title = "UI Settings", Icon = "settings" }),
}

local function makeSection(tab, name)
    local sec = tab:AddSection(name)
    if type(sec) == "table" and type(sec.AddToggle) == "function" then
        return sec
    end
    return tab
end

local WEAPON_CHOICES = { "Melee", "Sword", "Gun", "Blox Fruit" }
local BOSS_CHOICES = {
    "The Gorilla King", "Chef", "Yeti", "Mob Leader", "Vice Admiral", "Warden",
    "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God",
    "Cyborg", "Saber Expert", "Diamond", "Jeremy", "Fajita", "Don Swan",
    "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral",
    "Tide Keeper", "Stone", "Island Empress", "Kilo Admiral", "Captain Elephant",
    "Beautiful Pirate", "Cake Queen", "Longma", "Soul Reaper", "Dough King",
    "rip_indra True Form", "Tyrant of the Skies",
}
local MOB_PRESETS = {
    "Bandit", "Monkey", "Pirate", "Brute", "Desert Bandit", "Snow Bandit",
    "Factory Staff", "Swan Pirate", "Lab Subordinate", "Marine Captain",
    "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy",
    "Peanut Scout", "Ice Cream Chef", "Cocoa Warrior", "Cookie Crafter",
    "Isle Outlaw", "Mythological Pirate", "Dragon Crew Warrior", "Dragon Crew Archer",
    "Hydra Enforcer", "Venomous Assailant",
}
local BOAT_CHOICES = {
    "Brigade", "GrandBrigade", "Dinghy", "Sloop", "Beast Hunter",
    "Swan Boat", "Lantern", "Guardian", "Miracle", "Enforcer", "The Sentinel",
}
local RAID_CHOICES = {
    "Flame", "Ice", "Quake", "Light", "Dark", "Spider",
    "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough",
}
local GOLEM_METHODS = {
    "Normal",
    "Instant Kill [ Risk and can bug no die mob ]",
}
local DUNGEON_CARDS = {
    "Sword Mastery", "Melee Mastery", "Fruit Mastery", "Damage Reduction",
    "Attack Speed", "Max Health", "Life Steal", "Cooldown Reduction",
    "Crit Chance", "Movement Speed",
}
local FISHING_QUESTS = {
    "Caught", "Fish", "Shark", "Piranha", "Whale", "Angler",
}

local TAB_LAYOUT = {
    {
        tab = Tabs.Home,
        sections = {
            {
                name = "Global Combat & Tween",
                items = {
                    { kind = "dropdown", key = "Select Weapon", title = "Select Weapon", values = WEAPON_CHOICES, default = "Melee" },
                    { kind = "toggle", key = "FastTween (risk)", title = "Fast Tween (Risk)" },
                    { kind = "toggle", key = "Teleport Y", title = "Teleport Y Offset" },
                    { kind = "slider", key = "Distance Teleport Y", title = "Distance Teleport Y", min = 100, max = 2000, default = 800, rounding = 0 },
                    { kind = "slider", key = "% Health Player", title = "Safe Dodge % Health", min = 1, max = 100, default = 40, rounding = 0 },
                    { kind = "toggle", key = "Use Home Teleport", title = "Use Home Teleport" },
                    { kind = "toggle", key = "Tween Safe if have Items", title = "Tween Safe If Have Items" },
                    { kind = "slider", key = "Time Hop Server", title = "Time Hop Server (s)", min = 1, max = 60, default = 5, rounding = 0 },
                },
            },
        },
    },
    {
        tab = Tabs.MainFarm,
        sections = {
            {
                name = "Level, Mob & World Progress",
                items = {
                    { kind = "toggle", key = "Start Farm", title = "Start Auto Farm Level" },
                    { kind = "toggle", key = "Kill Mob", title = "Auto Kill Selected Mobs" },
                    { kind = "dropdown", key = "Select Mob", title = "Select Mob (Multi)", values = MOB_PRESETS, multi = true },
                    { kind = "toggle", key = "Bring Mob", title = "Bring Mob" },
                    { kind = "toggle", key = "Bring Mob Count", title = "Bring Mob Limit Count" },
                    { kind = "toggle", key = "Farm Observation", title = "Farm Observation Haki" },
                    { kind = "toggle", key = "Auto UP Observation V2", title = "Auto Upgrade Observation V2" },
                    { kind = "toggle", key = "Auto New World", title = "Auto Second Sea (New World)" },
                    { kind = "toggle", key = "Auto Third World", title = "Auto Third World" },
                },
            },
            {
                name = "Bosses & Special Quests",
                items = {
                    { kind = "dropdown", key = "Select Boss", title = "Select Boss", values = BOSS_CHOICES, default = "Darkbeard" },
                    { kind = "toggle", key = "Kill Boss", title = "Auto Kill Selected Boss" },
                    { kind = "toggle", key = "Kill All Boss", title = "Auto Kill All Bosses" },
                    { kind = "toggle", key = "Hop Server Find Boss", title = "Hop Server Find Boss" },
                    { kind = "toggle", key = "Auto Elite Hunter", title = "Auto Elite Hunter" },
                    { kind = "toggle", key = "Auto Attack All Mob and Boss", title = "Auto Attack All Mob & Boss" },
                    { kind = "toggle", key = "Auto Secret Quest", title = "Auto Secret Quest" },
                    { kind = "toggle", key = "Auto Secret Quest Side", title = "Auto Secret Quest Side" },
                    { kind = "toggle", key = "Auto Secret Quest Boss", title = "Auto Secret Quest Boss" },
                    { kind = "toggle", key = "Auto Upgrade Sword Inventory", title = "Auto Upgrade Sword Inventory" },
                    { kind = "toggle", key = "Auto Upgrade Gun Inventory", title = "Auto Upgrade Gun Inventory" },
                },
            },
        },
    },
    {
        tab = Tabs.Weapons,
        sections = {
            {
                name = "Swords, Guns & Haki",
                items = {
                    { kind = "toggle", key = "Auto Saber", title = "Auto Saber" },
                    { kind = "toggle", key = "Auto Yama", title = "Auto Yama" },
                    { kind = "toggle", key = "Auto Tushita", title = "Auto Tushita" },
                    { kind = "toggle", key = "Auto CDK", title = "Auto Cursed Dual Katana (CDK)" },
                    { kind = "dropdown", key = "Select Method Hop CDK1", title = "CDK1 Hop Options", values = { "Find Cake Queen" }, multi = true },
                    { kind = "toggle", key = "Auto TTK", title = "Auto True Triple Katana (TTK)" },
                    { kind = "toggle", key = "Auto Soul Guitar", title = "Auto Soul Guitar" },
                    { kind = "toggle", key = "Auto Yoru Mini", title = "Auto Yoru Mini (Dark Blade)" },
                    { kind = "toggle", key = "Auto Yoru Mini (Hop Server)", title = "Auto Yoru Mini (Hop Server)" },
                    { kind = "toggle", key = "Auto Get Rainbow Haki", title = "Auto Get Rainbow Haki" },
                },
            },
            {
                name = "Chests & Raid Boss Summons",
                items = {
                    { kind = "toggle", key = "Auto Chest", title = "Auto Collect Chests" },
                    { kind = "toggle", key = "Auto Chest Hop", title = "Auto Chest Hop Server" },
                    { kind = "toggle", key = "Use Method Teleport", title = "Chest Instant Teleport (Off = Tween)" },
                    { kind = "slider", key = "Value Collect Chest to Hop", title = "Chests Collected Before Hop", min = 1, max = 100, default = 20, rounding = 0 },
                    { kind = "toggle", key = "Collect Chest When Server Spawn God's Chalice or Fist of Darkness", title = "Auto Chest on Chalice / Fist Spawn" },
                    { kind = "toggle", key = "Summon Darkbeard", title = "Auto Summon Darkbeard" },
                    { kind = "toggle", key = "Attack Darkbeard", title = "Auto Attack Darkbeard" },
                    { kind = "toggle", key = "Auto Touch Pad Haki", title = "Auto Touch Color Haki Pads" },
                    { kind = "toggle", key = "Auto Summon Rip Indra", title = "Auto Summon Rip Indra" },
                    { kind = "toggle", key = "Attack Rip Indra", title = "Auto Attack Rip Indra" },
                    { kind = "toggle", key = "Attack Soul Reaper", title = "Auto Attack Soul Reaper" },
                    { kind = "toggle", key = "Attack Dough King", title = "Auto Attack Dough King" },
                    { kind = "toggle", key = "Auto Factory", title = "Auto Factory Raid" },
                    { kind = "toggle", key = "Auto Pirate Raid", title = "Auto Pirate Raid (Castle)" },
                },
            },
        },
    },
    {
        tab = Tabs.SeaEvents,
        sections = {
            {
                name = "Sea Events & Boat",
                items = {
                    { kind = "toggle", key = "Auto Sea Event", title = "Auto Sea Event" },
                    { kind = "toggle", key = "Auto Sea Event With Friend", title = "Auto Sea Event With Friend" },
                    { kind = "dropdown", key = "Select Friend", title = "Select Friend", dynamicPlayers = true },
                    { kind = "dropdown", key = "Select Boat", title = "Select Boat", values = BOAT_CHOICES, default = "Brigade" },
                    { kind = "toggle", key = "Reset Character Buy Boat", title = "Reset Character When Buying Boat" },
                    { kind = "toggle", key = "Tween Until Have Sea Event", title = "Tween Boat Until Sea Event" },
                    { kind = "toggle", key = "Speed Boat Auto Drive", title = "Speed Boat / Auto Drive" },
                    { kind = "input", key = "Value Speed Boat", title = "Boat Speed Value", default = "200", placeholder = "200", numeric = true },
                    { kind = "toggle", key = "Teleport Boat Other CFrame if Rough Sea", title = "Teleport Boat on Rough Sea" },
                    { kind = "toggle", key = "Auto Repair Ur Ship", title = "Auto Repair Your Ship" },
                    { kind = "toggle", key = "Auto Shipwright", title = "Auto Shipwright Subclass" },
                    { kind = "toggle", key = "Auto Sharkman Master", title = "Auto Sharkman Master" },
                    { kind = "toggle", key = "Will Back When over 10km", title = "Turn Back If Over 10km" },
                },
            },
            {
                name = "Sea Combat & Leviathan",
                items = {
                    { kind = "toggle", key = "Use Click M1 Fruit For Sea Event", title = "Use Fruit M1 for Sea Event" },
                    { kind = "toggle", key = "Use Click M1 Skull Guitar For Sea Event", title = "Use Skull Guitar M1 for Sea Event" },
                    { kind = "toggle", key = "Use Dragonstorm For Sea Event", title = "Use Dragonstorm for Sea Event" },
                    { kind = "toggle", key = "Auto Change Dragonstorm When Kill Boat", title = "Swap Dragonstorm on Ghost Ships" },
                    { kind = "toggle", key = "Auto Change Dragonstorm With Skull Guitar", title = "Swap Dragonstorm & Skull Guitar" },
                    { kind = "toggle", key = "Auto Find Leviathan", title = "Auto Find Leviathan" },
                    { kind = "toggle", key = "Multi Find Leviathan", title = "Multi-Account Find Leviathan" },
                    { kind = "toggle", key = "Auto Buy Boat Beast Hunter", title = "Auto Buy Beast Hunter Boat" },
                    { kind = "dropdown", key = "Select Owner Boat Find Leviathan", title = "Select Beast Hunter Owner", dynamicPlayers = true },
                    { kind = "toggle", key = "Auto Attack Leviathan", title = "Auto Attack Leviathan" },
                    { kind = "toggle", key = "Auto Fire Shoot Heart Leviathan", title = "Auto Shoot Leviathan Heart Harpoon" },
                    { kind = "toggle", key = "Teleport Frozen Dimension", title = "Teleport Frozen Dimension" },
                    { kind = "toggle", key = "Auto Destroy IDK", title = "Auto Destroy Sea Danger/IDK" },
                    { kind = "input", key = "Webhook Find Leviathan", title = "Webhook: Find Leviathan", placeholder = "https://discord.com/api/webhooks/..." },
                    { kind = "input", key = "Webhook Destroy IDK", title = "Webhook: Destroy IDK", placeholder = "https://discord.com/api/webhooks/..." },
                },
            },
        },
    },
    {
        tab = Tabs.Islands,
        sections = {
            {
                name = "Prehistoric Island & Volcano",
                items = {
                    { kind = "toggle", key = "Auto Find Prehistoric Island", title = "Auto Find Prehistoric Island", globalName = "ToggleAutoFindPrehistoricIsland" },
                    { kind = "toggle", key = "Auto Tween To Prehistoric Island", title = "Auto Tween To Prehistoric Island" },
                    { kind = "toggle", key = "Auto Event Prehistoric Island", title = "Auto Event Prehistoric Island" },
                    { kind = "toggle", key = "Fully Event Prehistoric Island", title = "Fully Event Prehistoric Island" },
                    { kind = "toggle", key = "Auto Fix Volcano", title = "Auto Fix Volcano Cracks" },
                    { kind = "toggle", key = "Fix Volcano Safe", title = "Fix Volcano Safe Mode" },
                    { kind = "toggle", key = "Auto Kill Golem", title = "Auto Kill Lava Golem" },
                    { kind = "dropdown", key = "Select Method Kill Golem", title = "Method Kill Golem", values = GOLEM_METHODS, default = "Normal" },
                    { kind = "dropdown", key = "Select Weapon Kill Golem", title = "Weapon Kill Golem", values = WEAPON_CHOICES, default = "Melee" },
                    { kind = "toggle", key = "Kill Aura Only Raid And Volcano", title = "Kill Aura (Raid & Volcano)" },
                    { kind = "slider", key = "Time Delay Kill", title = "Kill Aura Delay (s)", min = 0, max = 30, default = 5, rounding = 1 },
                    { kind = "toggle", key = "Auto Crafting Volcanic Magnet", title = "Auto Craft Volcanic Magnet", globalName = "ToggleAutoCraftingVolcanicMagnet" },
                    { kind = "toggle", key = "Ignore Craft Volcanic Magnet", title = "Ignore Craft Magnet (Prehistoric)" },
                    { kind = "toggle", key = "Ignore Craft Volcanic Magnet Draco", title = "Ignore Craft Magnet (Draco)" },
                    { kind = "toggle", key = "Ignore Collect Bone", title = "Ignore Collect Dino Bones" },
                    { kind = "toggle", key = "Auto Collect Bone", title = "Auto Collect Dino Bones" },
                    { kind = "toggle", key = "Auto Collect Egg", title = "Auto Collect Dragon Eggs" },
                    { kind = "input", key = "Webhook Find Prehistoric Island", title = "Webhook: Prehistoric Island", placeholder = "https://discord.com/api/webhooks/..." },
                },
            },
            {
                name = "Dojo, Mirage & Kitsune Island",
                items = {
                    { kind = "toggle", key = "Auto Quest Dojo Trainer", title = "Auto Quest Dojo Trainer" },
                    { kind = "toggle", key = "Auto Quest Dragon Hunter", title = "Auto Quest Dragon Hunter" },
                    { kind = "toggle", key = "Auto Finish Train Draco Quest", title = "Auto Finish Train Draco Quest" },
                    { kind = "toggle", key = "Auto Find Mirage", title = "Auto Find Mirage Island" },
                    { kind = "toggle", key = "Auto Pull Lever", title = "Auto Pull Mirage Lever" },
                    { kind = "toggle", key = "Teleport Acient Clock", title = "Teleport Ancient Clock" },
                    { kind = "toggle", key = "Hop Server Kitsune Island", title = "Hop Server Kitsune Island" },
                    { kind = "toggle", key = "Teleport To Kitsune Island", title = "Teleport To Kitsune Island" },
                    { kind = "toggle", key = "Auto Spawn Kitsune Island", title = "Auto Spawn Kitsune Island" },
                    { kind = "toggle", key = "Auto Collect Soul Ember", title = "Auto Collect Azure/Soul Ember" },
                    { kind = "toggle", key = "Auto Summon Soul Ember", title = "Auto Pray Soul Ember Statue" },
                    { kind = "input", key = "Values Azure Ember", title = "Azure Ember Target Amount", default = "10", placeholder = "10", numeric = true },
                },
            },
        },
    },
    {
        tab = Tabs.Races,
        sections = {
            {
                name = "Race Evolution & Unlock",
                items = {
                    { kind = "toggle", key = "Auto Upgrade Race V2-V3", title = "Auto Upgrade Race V2-V3" },
                    { kind = "toggle", key = "Auto Upgrade Race V2-V3 Draco", title = "Auto Upgrade Draco V2-V3" },
                    { kind = "toggle", key = "Auto Get Ghoul", title = "Auto Get Ghoul Race" },
                    { kind = "toggle", key = "Hop Server Get Ghoul", title = "Hop Server Get Ghoul" },
                    { kind = "toggle", key = "Auto Get Cyborg", title = "Auto Get Cyborg Race" },
                    { kind = "toggle", key = "Auto Get Fully Cyborg", title = "Auto Get Fully Cyborg", globalName = "ToggleAutoGetFullyCyborg" },
                    { kind = "toggle", key = "Auto Get Cyborg Hop Collect Chest", title = "Cyborg Hop Collect Chest" },
                },
            },
            {
                name = "Temple of Time & Draco Trials",
                items = {
                    { kind = "toggle", key = "Auto Trial", title = "Auto Race Trial (V4)", globalName = "ToggleAutoTrial" },
                    { kind = "toggle", key = "Multi Trial", title = "Multi-Account Race Trial" },
                    { kind = "toggle", key = "Hop Server [Trial Or Pull Lever]", title = "Hop Server [Trial / Pull Lever]", globalName = "TurnOffHOPSVPullAndTrial" },
                    { kind = "toggle", key = "Auto Turn On V3 Near Door", title = "Auto Activate V3 Near Trial Door" },
                    { kind = "toggle", key = "Auto Turn On V4", title = "Auto Turn On V4" },
                    { kind = "toggle", key = "Auto Choose Gears", title = "Auto Choose V4 Gears", globalName = "ToggleAutoChooseGears" },
                    { kind = "toggle", key = "Auto Finish Train Quest", title = "Auto Finish V4 Train Quest" },
                    { kind = "toggle", key = "Stack Train With Trial Race", title = "Stack Train With Trial Race" },
                    { kind = "toggle", key = "Auto Reset Character", title = "Auto Reset After Trial" },
                    { kind = "toggle", key = "Auto Trial Draco", title = "Auto Draco Trial" },
                    { kind = "toggle", key = "Fully Trial Draco", title = "Fully Prehistoric + Draco Trial" },
                },
            },
        },
    },
    {
        tab = Tabs.Raids,
        sections = {
            {
                name = "Raids & Law Microchip",
                items = {
                    { kind = "dropdown", key = "Select Raid", title = "Select Raid Chip", values = RAID_CHOICES, default = "Flame" },
                    { kind = "toggle", key = "Auto Raid", title = "Auto Raid" },
                    { kind = "toggle", key = "Auto Multi Raid", title = "Auto Multi Raid" },
                    { kind = "toggle", key = "Account Buy Chip", title = "Account Auto Buy Chip" },
                    { kind = "toggle", key = "Account Pick Slot Raid", title = "Account Pick Raid Slot" },
                    { kind = "toggle", key = "Get Fruit In Inventory Low Beli", title = "Use Low-Beli Fruit for Chip" },
                    { kind = "toggle", key = "Auto Buy Chip and Attack Law", title = "Auto Buy Chip & Attack Law" },
                },
            },
            {
                name = "Dungeon & Buff Cards",
                items = {
                    { kind = "toggle", key = "Auto Attack Dungeon", title = "Auto Attack & Pick Cards Dungeon" },
                    { kind = "dropdown", key = "Select Card Priority", title = "Select Card Priority", values = DUNGEON_CARDS, priority = true },
                },
            },
        },
    },
    {
        tab = Tabs.EventsESP,
        sections = {
            {
                name = "Seasonal Events, Berry & Fishing",
                items = {
                    { kind = "toggle", key = "Auto Present Event", title = "Auto Present Box Event" },
                    { kind = "toggle", key = "Auto Celestial Soldier", title = "Auto Celestial Soldier" },
                    { kind = "toggle", key = "Auto Rip Commander", title = "Auto Rip Commander" },
                    { kind = "toggle", key = "Auto Event Halloween", title = "Auto Event Halloween" },
                    { kind = "toggle", key = "Auto Farm Pumpkins", title = "Auto Farm Pumpkins" },
                    { kind = "toggle", key = "Auto Farm Jack o' Lantern & Pumpkin Snowman", title = "Auto Jack o' Lantern & Pumpkin Snowman" },
                    { kind = "toggle", key = "Auto Halloween Bosses", title = "Auto Halloween Bosses" },
                    { kind = "toggle", key = "Auto Summon Great Pumpkin", title = "Auto Summon Great Pumpkin" },
                    { kind = "toggle", key = "Auto Collect Candy Spill", title = "Auto Collect Candy Spill" },
                    { kind = "toggle", key = "Auto Collect Berry", title = "Auto Collect Berries" },
                    { kind = "toggle", key = "Auto Fishing", title = "Auto Fishing" },
                    { kind = "dropdown", key = "Select Quest Fishing", title = "Select Quest Fishing", values = FISHING_QUESTS, multi = true },
                },
            },
            {
                name = "ESP & Players / PvP",
                items = {
                    { kind = "toggle", key = "ESP Player", title = "ESP Player" },
                    { kind = "toggle", key = "ESP Fruit", title = "ESP Blox Fruit" },
                    { kind = "toggle", key = "ESP Berry", title = "ESP Berry Bush" },
                    { kind = "toggle", key = "ESP Island", title = "ESP Islands" },
                    { kind = "toggle", key = "Teleport To Fruit", title = "Teleport To Dropped Fruit" },
                    { kind = "dropdown", key = "Select Player PVP", title = "Select Player PvP", dynamicPlayers = true },
                    { kind = "dropdown", key = "Select Players Multi", title = "Select Players Multi", dynamicPlayers = true, multi = true },
                    { kind = "toggle", key = "Teleport Player", title = "Teleport To Selected Player" },
                    { kind = "toggle", key = "Follow Player Select", title = "Follow Selected Player" },
                },
            },
        },
    },
}

-- Track created dropdowns so custom CSV inputs can enrich Mob / Fishing options.
local builtControls = {}
for _, tabDef in ipairs(TAB_LAYOUT) do
    for _, secDef in ipairs(tabDef.sections) do
        local container = makeSection(tabDef.tab, secDef.name)
        for _, item in ipairs(secDef.items) do
            if item.kind == "toggle" then
                builtControls[item.key] = addToggleControl(container, item)
            elseif item.kind == "dropdown" then
                builtControls[item.key] = addDropdownControl(container, item)
                if item.key == "Select Mob" then
                    addCustomListInput(container, "Select Mob", builtControls[item.key], "Them Mob thu cong", "VD: Cake Queen, Reborn Skeleton")
                elseif item.key == "Select Quest Fishing" then
                    addCustomListInput(container, "Select Quest Fishing", builtControls[item.key], "Them Quest Fishing thu cong", "VD: Golden Shark, Leviathan")
                end
            elseif item.kind == "slider" then
                builtControls[item.key] = addSliderControl(container, item)
            elseif item.kind == "input" then
                builtControls[item.key] = addInputControl(container, item)
            end
        end
    end
end

-- Home & Core control buttons & status paragraph
local HomeActions = makeSection(Tabs.Home, "Core Module & Quick Actions")
local CoreStatusParagraph = HomeActions:AddParagraph({
    Title = "Core Integration Status",
    Content = "Dang kiem tra nguon bf_main.reconstructed.lua...",
})

HomeActions:AddButton({
    Title = "Load / Reload Hub Core",
    Description = "Nap lai banana/bf_main.reconstructed.lua va dong bo Upval",
    Callback = function()
        local loaded = loadHubCore(nil, true)
        local statusMsg = loaded and "Da ket noi Hub Core (11 modules)!" or "Khong tim thay file core -> dang chay o UI Mode."
        if CoreStatusParagraph and type(CoreStatusParagraph.SetDesc) == "function" then
            pcall(function()
                CoreStatusParagraph:SetDesc(statusMsg)
            end)
        elseif CoreStatusParagraph then
            CoreStatusParagraph.Content = statusMsg
        end
        notifyUser(NOTIFY_TITLE, statusMsg, 4)
    end,
})

HomeActions:AddButton({
    Title = "Stop All Active Auto Toggles",
    Description = "Tat toan bo toggle dang bat va dung TaskScheduler",
    Callback = function()
        for key, opt in pairs(RegisteredSettings) do
            if opt.type == "toggle" and opt.FunctionCreate then
                opt.FunctionCreate.SetStage(false)
            end
        end
        for styleKey, _ in pairs(FightingStyleFlags) do
            if Options[styleKey] and Options[styleKey].FunctionCreate then
                Options[styleKey].FunctionCreate.SetStage(false)
            end
        end
        notifyUser(NOTIFY_TITLE, "Da tat toan bo toggle!", 3)
    end,
})

local function refreshWorldEnemies(silent)
    if not RuntimeCore then
        return 0, 0
    end
    local mobList = type(RuntimeCore.getSeaMobs) == "function" and RuntimeCore.getSeaMobs(HubCore) or {}
    if #mobList > 0 and Options["Select Mob"] and type(Options["Select Mob"].SetValues) == "function" then
        pcall(function() Options["Select Mob"]:SetValues(mobList) end)
    end
    local bossList = type(RuntimeCore.getSeaBosses) == "function" and RuntimeCore.getSeaBosses(HubCore) or {}
    if #bossList > 0 and Options["Select Boss"] and type(Options["Select Boss"].SetValues) == "function" then
        pcall(function() Options["Select Boss"]:SetValues(bossList) end)
    end
    if not silent then
        notifyUser(NOTIFY_TITLE, "Da tai " .. tostring(#mobList) .. " mobs va " .. tostring(#bossList) .. " bosses o Sea hien tai.", 3)
    end
    return #mobList, #bossList
end

local FarmRefreshSection = makeSection(Tabs.MainFarm, "Live Sea Refresh")
FarmRefreshSection:AddButton({
    Title = "Refresh Sea Mobs & Bosses",
    Description = "Tu dong quet quai & boss trong Sea hien tai vao Select Mob / Select Boss",
    Callback = function()
        refreshWorldEnemies(false)
    end,
})

local PvPRefreshSection = makeSection(Tabs.EventsESP, "Player List Actions")
PvPRefreshSection:AddButton({
    Title = "Refresh Online Players",
    Description = "Cap nhat danh sach nguoi choi cho Friend / Leviathan / PvP / Multi",
    Callback = function()
        local list = refreshPlayerDropdowns()
        if HubCore and HubCore.UI_Config and type(HubCore.UI_Config.refreshMultiPlayerSelection_16110) == "function" then
            pcall(function()
                local merged = HubCore.UI_Config.refreshMultiPlayerSelection_16110(false)
                if type(merged) == "table" and Options["Select Players Multi"] and Options["Select Players Multi"].FunctionCreate then
                    Options["Select Players Multi"].FunctionCreate.SetValue(merged)
                end
            end)
        end
        notifyUser(NOTIFY_TITLE, "Da lam moi " .. tostring(#list) .. " player entries.", 3)
    end,
})

-- ============================================================================
-- 7. SKILLS SECTIONS (`HoldSkillsSection`, `SelectSkillsSection`) & STYLES (`upv1`)
-- ============================================================================
local HoldSkillUIContainer = makeSection(Tabs.Skills, "Skill Hold Delays (HoldSkillsSection)")
local SelectSkillUIContainer = makeSection(Tabs.Skills, "Auto Skill Selection (SelectSkillsSection)")
local StyleFlagUIContainer = makeSection(Tabs.Skills, "Quick Teleports & Fighting Styles (Upval[67])")

local function attachSliderDropdownContract(settingTitle, keyToSlider)
    local proxy = {
        Type = "BananaSliderGroup",
        type = "slider_dropdown",
        Value = {},
        FunctionCreate = {
            SetValue = function(tbl)
                if type(tbl) == "table" then
                    for subKey, val in pairs(tbl) do
                        if keyToSlider[subKey] and keyToSlider[subKey].FunctionCreate then
                            keyToSlider[subKey].FunctionCreate.SetValue(val)
                        end
                    end
                end
            end,
            SetStage = function() end,
            SetSubValue = function(_, subKey, val)
                if keyToSlider[subKey] and keyToSlider[subKey].FunctionCreate then
                    keyToSlider[subKey].FunctionCreate.SetValue(val)
                end
            end,
        },
    }
    Options[settingTitle] = proxy
    return proxy
end

HoldSkillsSection = {
    CreateDropdown = function(cfg, callback)
        if type(cfg) ~= "table" or type(cfg.List) ~= "table" then
            return nil
        end
        local title = cfg.Title or "Set Delay"
        local weaponType = string.match(title, "^Set Delay%s+(.+)$") or title
        local keyToSlider = {}
        local orderedKeys = {}
        for k, _ in pairs(cfg.List) do
            table.insert(orderedKeys, k)
        end
        table.sort(orderedKeys)

        for _, k in ipairs(orderedKeys) do
            local entry = cfg.List[k]
            local keyName = entry.KeyName or k
            local settingKey = "Skill " .. tostring(keyName) .. " " .. tostring(weaponType)
            if not Options[settingKey] then
                local slider = addSliderControl(HoldSkillUIContainer, {
                    key = settingKey,
                    title = tostring(weaponType) .. " Hold " .. tostring(keyName) .. " (s)",
                    min = entry.Min or 0,
                    max = entry.Max or 5,
                    default = entry.Default or 0.5,
                    rounding = entry.Precise and 1 or 0,
                    onChange = function(val)
                        entry.Default = val
                        if type(callback) == "function" then
                            pcall(callback, title, entry)
                        end
                    end,
                })
                keyToSlider[keyName] = slider
            else
                keyToSlider[keyName] = Options[settingKey]
            end
        end

        SkillHandles.HoldDelay[title] = attachSliderDropdownContract(title, keyToSlider)
        return SkillHandles.HoldDelay[title]
    end,
}
Env.HoldSkillsSection = HoldSkillsSection

SelectSkillsSection = {
    CreateDropdown = function(cfg, callback)
        if type(cfg) ~= "table" then
            return nil
        end
        local title = cfg.Title or "Select Skills"
        local values = {}
        if type(cfg.List) == "table" then
            for k, _ in pairs(cfg.List) do
                table.insert(values, k)
            end
        end
        table.sort(values)
        if #values == 0 then
            values = { "Z", "X", "C", "V", "F" }
        end

        local dd = Options[title]
        if not dd then
            dd = addDropdownControl(SelectSkillUIContainer, {
                key = title,
                title = title,
                values = values,
                multi = true,
                onChange = function(selectedMap)
                    if type(callback) == "function" then
                        pcall(callback, selectedMap)
                    end
                end,
            })
        end
        SkillHandles.SelectSkills[title] = dd
        return dd
    end,
}
Env.SelectSkillsSection = SelectSkillsSection

-- Populate `Upval[67][1]` fighting style & quick-teleport toggles in `Skills & Styles`.
local STYLE_KEYS_ORDERED = {
    "Teleport Mirage", "Teleport To Island", "Teleport To Npc", "Teleport Prehistoric Island",
    "Sanguine Art", "God Human", "Dragon Talon", "Electric Claw", "Sharkman Karate",
    "Death Step", "SuperHuman", "DragonClaw", "Electro", "Fishman Karate", "Black Leg",
}
for _, styleKey in ipairs(STYLE_KEYS_ORDERED) do
    addToggleControl(StyleFlagUIContainer, {
        key = styleKey,
        title = styleKey,
        targetTable = FightingStyleFlags,
    })
end

-- Seed default weapon-skill groups if the loaded Core did not register them yet.
local DEFAULT_WEAPON_SKILLS = {
    { weapon = "Melee", skills = { "Z", "X", "C" } },
    { weapon = "Sword", skills = { "Z", "X" } },
    { weapon = "Gun", skills = { "Z", "X" } },
    { weapon = "Blox Fruit", skills = { "Z", "X", "C", "V", "F" } },
}

local function initializeSkillWidgets()
    for _, def in ipairs(DEFAULT_WEAPON_SKILLS) do
        if HubCore and HubCore.UI_Config then
            if type(HubCore.UI_Config.addHoldSkillDelays_125) == "function" then
                pcall(HubCore.UI_Config.addHoldSkillDelays_125, def.weapon, def.skills)
            end
            if type(HubCore.UI_Config.addSelectSkillsDropdown_22) == "function" then
                pcall(HubCore.UI_Config.addSelectSkillsDropdown_22, def.weapon, def.skills)
            end
        else
            local delayList = {}
            local selectMap = {}
            for _, s in ipairs(def.skills) do
                delayList[s] = {
                    Title = s,
                    KeyName = s,
                    Min = 0,
                    Max = 5,
                    Default = Settings["Skill " .. s .. " " .. def.weapon] or 0.5,
                    Precise = true,
                }
                selectMap[s] = true
            end
            EnsureAllTrueDefaults("Select Skills " .. def.weapon, def.skills)
            HoldSkillsSection.CreateDropdown({ Title = "Set Delay " .. def.weapon, List = delayList, Slider = true }, function(_, entry)
                if entry and entry.KeyName then
                    SaveSettings("Skill " .. entry.KeyName .. " " .. def.weapon, entry.Default)
                end
            end)
            SelectSkillsSection.CreateDropdown({
                Title = "Select Skills " .. def.weapon,
                List = selectMap,
                Search = true,
                Selected = true,
                Default = Settings["Select Skills " .. def.weapon],
            }, function(selected)
                SaveSettings("Select Skills " .. def.weapon, selected)
            end)
        end
    end
end

-- ============================================================================
-- 8. SAVE MANAGER, INTERFACE MANAGER, EVENTS & BOOTSTRAP
-- ============================================================================
local RobloxMiscSection = makeSection(Tabs.Settings, "Roblox UI & Runtime")
local CoreGuiToggle = RobloxMiscSection:AddToggle("RobloxCoreGuiEnabled", {
    Title = "Show Roblox CoreGui",
    Description = "Goi Hub.UI_Config.setRobloxGuiEnabled_41",
    Default = true,
})
if type(CoreGuiToggle.OnChanged) == "function" then
    CoreGuiToggle:OnChanged(function(val)
        local enabled = val ~= nil and val or CoreGuiToggle.Value
        if HubCore and HubCore.UI_Config and type(HubCore.UI_Config.setRobloxGuiEnabled_41) == "function" then
            pcall(HubCore.UI_Config.setRobloxGuiEnabled_41, enabled)
        end
    end)
end

SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "RobloxCoreGuiEnabled", "Select Mob (Custom CSV)", "Select Quest Fishing (Custom CSV)" })
InterfaceManager:SetFolder("BananaCatHub_Fluent")
SaveManager:SetFolder("BananaCatHub_Fluent/BloxFruits")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)

if Players then
    pcall(function()
        if Players.PlayerAdded and type(Players.PlayerAdded.Connect) == "function" then
            Players.PlayerAdded:Connect(refreshPlayerDropdowns)
        end
        if Players.PlayerRemoving and type(Players.PlayerRemoving.Connect) == "function" then
            Players.PlayerRemoving:Connect(refreshPlayerDropdowns)
        end
    end)
end

local coreLoaded = loadHubCore()
if RuntimeCore and type(RuntimeCore.bindHub) == "function" and type(HubCore) == "table" then
    pcall(RuntimeCore.bindHub, HubCore, Options, FightingStyleFlags)
end
pcall(refreshWorldEnemies, true)
initializeSkillWidgets()

if CoreStatusParagraph then
    local msg = coreLoaded
        and "Ket noi thanh cong banana/bf_main.reconstructed.lua (11 Hub modules + 158 Settings)."
        or "Chua tim thay bf_main.reconstructed.lua -> dang chay UI + Settings Adapter doc lap."
    if type(CoreStatusParagraph.SetDesc) == "function" then
        pcall(function()
            CoreStatusParagraph:SetDesc(msg)
        end)
    else
        CoreStatusParagraph.Content = msg
    end
end

if type(Window.SelectTab) == "function" then
    Window:SelectTab(1)
end

if type(SaveManager.LoadAutoloadConfig) == "function" then
    pcall(function()
        SaveManager:LoadAutoloadConfig()
    end)
end

notifyUser(
    NOTIFY_TITLE,
    coreLoaded and "Fluent Menu san sang (Da nap Hub Core)!" or "Fluent Menu san sang (Che do UI Mode)!",
    5
)

function BananaFluent.Unload()
    TaskScheduler.destroyed = true
    for k, _ in pairs(TaskScheduler.active) do
        TaskScheduler.active[k] = nil
    end
    if RuntimeCore and type(RuntimeCore.Unload) == "function" then
        pcall(RuntimeCore.Unload)
    end
end

BananaFluent.Window = Window
BananaFluent.Tabs = Tabs
BananaFluent.Fluent = Fluent
BananaFluent.Options = Options
BananaFluent.Settings = Settings
BananaFluent.Hub = HubCore
BananaFluent.TaskScheduler = TaskScheduler
BananaFluent.NamedToggleHandles = NamedToggleHandles
BananaFluent.FightingStyleFlags = FightingStyleFlags
BananaFluent.RefreshPlayers = refreshPlayerDropdowns
BananaFluent.LoadHubCore = loadHubCore

return BananaFluent
