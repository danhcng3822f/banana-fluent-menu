--[[
  ============================================================================
  BANANA CAT HUB (Blox Fruits) — RUNTIME HELPERS, UPVAL PATCHER & RUNNERS
  ============================================================================
  Provides the external helper functions, `Upval[pid][slot]` state cells,
  PlaceId constants, `TweenManager` + `toTarget`, combat/inventory/boss/sea/ESP
  implementations, and missing utility runners required by
  `banana/bf_main.reconstructed.lua` when running inside Blox Fruits.
  Written in strict Lua 5.1 / Luau-compatible syntax.
  ============================================================================
--]]

local Runtime = {}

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

local function getServiceSafe(name)
    if not game or type(game.GetService) ~= "function" then
        return nil
    end
    local ok, svc = pcall(function()
        return game:GetService(name)
    end)
    if ok then
        return svc
    end
    return nil
end

local Players = getServiceSafe("Players")
local RunServiceSvc = getServiceSafe("RunService")
local TweenService = getServiceSafe("TweenService")
local ReplicatedStorage = getServiceSafe("ReplicatedStorage")
local CollectionService = getServiceSafe("CollectionService")
local HttpService = getServiceSafe("HttpService")
local TeleportService = getServiceSafe("TeleportService")
local VirtualInputManager = getServiceSafe("VirtualInputManager")
local Lighting = getServiceSafe("Lighting")
local okVU, VirtualUser = pcall(function()
    return game and game:GetService("VirtualUser") or nil
end)
if not okVU then
    VirtualUser = nil
end

local function getLocalPlayer()
    return Players and Players.LocalPlayer or nil
end

local function getCommF()
    local rs = ReplicatedStorage or getServiceSafe("ReplicatedStorage")
    if not rs then
        return nil
    end
    local remotes = rs:FindFirstChild("Remotes")
    if not remotes then
        return nil
    end
    return remotes:FindFirstChild("CommF_")
end

local function installGlobal(name, val, overwrite)
    if overwrite or rawget(Env, name) == nil then
        Env[name] = val
    end
    if overwrite or rawget(_G, name) == nil then
        _G[name] = val
    end
end

local function installCommFProxy()
    -- CommF_ may not exist when the script loads; resolve dynamically on every call.
    local proxy = setmetatable({}, {
        __index = function(_, key)
            local cf = getCommF()
            if cf then
                local val = cf[key]
                if type(val) == "function" then
                    return function(_, ...)
                        return val(cf, ...)
                    end
                end
                return val
            end
            return nil
        end,
    })
    installGlobal("CommF", proxy, true)
    return proxy
end

-- PlaceId mapping verified from `bf_main.reconstructed.lua` (Third=CheckPlaceId, Second=CheckPlaceId2, First=CheckPlaceId3).
Env.CheckPlaceId = 7449423635
Env.CheckPlaceId2 = 4442272183
Env.CheckPlaceId3 = 2753915549
installGlobal("RunService", RunServiceSvc, false)
installCommFProxy()
installGlobal("Vector2", Vector2, false)
installGlobal("Random", Random, false)
installGlobal("coroutine", coroutine, false)
installGlobal("StackFarmOther", true, false)

if rawget(Env, "questpoint") == nil then
    Env.questpoint = {}
end
if rawget(Env, "limit_type") == nil then
    Env.limit_type = function() end
end

local function stripMobLevel(name)
    if type(name) ~= "string" then
        return ""
    end
    local stripped = string.gsub(name, " %[Lv%. %d+%]", "")
    stripped = string.gsub(stripped, " %pLv%. %d+%p", "")
    stripped = string.gsub(stripped, "^%s*(.-)%s*$", "%1")
    return stripped
end

local function isPartValid(inst)
    return inst ~= nil and inst.Parent ~= nil
end

local function isMobAliveImpl(mob)
    if not mob or not mob.Parent then
        return false
    end
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    local hum = mob:FindFirstChildOfClass("Humanoid") or mob:FindFirstChild("Humanoid")
    if not hrp or not hum then
        return false
    end
    return hum.Health > 0
end

-- ============================================================================
-- 1. NOCLIP, FLOAT & TWEEN MANAGER (`toTarget`, `TweenManager`, `TweenState`)
-- ============================================================================
local activeTweenObj = nil
local activeTweenTargetCF = nil
local activeTweenHrp = nil
local activeTweenStartedAt = 0
local activeTweenDuration = 0
local activeFloatVel = nil
local noclipConn = nil

local function ensureFloatForceImpl(hrp)
    if not hrp or not hrp.Parent then
        return nil
    end
    local existing = hrp:FindFirstChild("FloatForce")
    if existing then
        return existing
    end
    local ok, bv = pcall(function()
        local inst = Instance.new("BodyVelocity")
        inst.Name = "FloatForce"
        inst.MaxForce = Vector3.new(100000, 100000, 100000)
        inst.Velocity = Vector3.new(0, 0, 0)
        inst.Parent = hrp
        return inst
    end)
    if ok then
        activeFloatVel = bv
        return bv
    end
    return nil
end

local function clearFloatForce(hrp)
    if hrp then
        local existing = hrp:FindFirstChild("FloatForce")
        if existing then
            pcall(function()
                existing:Destroy()
            end)
        end
    end
    if activeFloatVel and activeFloatVel.Parent then
        pcall(function()
            activeFloatVel:Destroy()
        end)
    end
    activeFloatVel = nil
end

local function cancelCurrentTweenImpl()
    if activeTweenObj then
        pcall(function()
            activeTweenObj:Cancel()
        end)
        activeTweenObj = nil
    end
    activeTweenTargetCF = nil
    activeTweenHrp = nil
    activeTweenStartedAt = 0
    activeTweenDuration = 0
    Env.Tween = nil
    Env.noclip = false
    local lp = getLocalPlayer()
    local char = lp and lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    clearFloatForce(hrp)
end

local function cancelTweenOnlyImpl()
    if activeTweenObj then
        pcall(function()
            activeTweenObj:Cancel()
        end)
        activeTweenObj = nil
    end
    activeTweenTargetCF = nil
    activeTweenHrp = nil
    activeTweenStartedAt = 0
    activeTweenDuration = 0
    Env.Tween = nil
end

local function playToTargetTweenImpl(hrp, targetCF, speed, stopDist)
    if not hrp or not hrp.Parent or typeof(targetCF) ~= "CFrame" then
        return nil
    end
    local dist = (targetCF.Position - hrp.Position).Magnitude
    local spd = tonumber(speed) or (Settings and Settings["FastTween (risk)"] and 350 or 275)
    if spd <= 0 then
        spd = 275
    end
    local stopR = tonumber(stopDist) or 15
    if dist <= stopR then
        cancelTweenOnlyImpl()
        hrp.CFrame = targetCF
        hrp.Position = targetCF.Position
        return nil
    end

    ensureFloatForceImpl(hrp)
    Env.noclip = true

    if not TweenService then
        hrp.CFrame = targetCF
        hrp.Position = targetCF.Position
        return nil
    end

    -- Reuse an in-flight tween when the target has not moved meaningfully.
    -- Recreating it every scheduler tick (0.1s) / farm frame cancels progress
    -- and leaves the character standing still.
    local now = tick()
    if activeTweenObj and activeTweenHrp == hrp and activeTweenTargetCF
        and (targetCF.Position - activeTweenTargetCF.Position).Magnitude <= 20
        and (now - activeTweenStartedAt) < (activeTweenDuration or 0) then
        return activeTweenObj
    end

    local duration = math.max(dist / spd, 0.05)
    local info = TweenInfo.new(duration, Enum.EasingStyle.Linear)
    cancelTweenOnlyImpl()
    local ok, tw = pcall(function()
        return TweenService:Create(hrp, info, { CFrame = targetCF })
    end)
    if ok and tw then
        activeTweenObj = tw
        activeTweenTargetCF = targetCF
        activeTweenHrp = hrp
        activeTweenStartedAt = tick()
        activeTweenDuration = duration
        Env.Tween = tw
        tw:Play()
        return tw
    end
    return nil
end

local TweenManagerImpl = {
    currentTween = nil,
    CancelCurrent = cancelCurrentTweenImpl,
    CancelTweenOnly = cancelTweenOnlyImpl,
}

local TweenStateImpl = {
    EntranceInFlight = false,
    LastCall = 0,
    LastTP = 0,
    LastCF = nil,
    ActiveConnection = nil,
    QuestClaimCount = 0,
    EntranceName = nil,
    EntranceBusyUntil = 0,
    EntranceSuppressedUntil = {},
    EntranceFailures = {},
    RouteConfig = {
        Enabled = false,
        EndpointAllowance = 120,
        TweenSpeed = 275,
        ReplanDistance = 40,
        FastTweenRollbackDistance = 30,
        SpeedFloor = 60,
        SnapDrift = 12,
        StepMax = 40,
        FastTweenRecoveryAcceleration = 400,
    },
    EnsureFloatForce = ensureFloatForceImpl,
    PlayToTargetTween = playToTargetTweenImpl,
    IsSpecialRoutePoint = function() return false end,
    FindRouteBlocker = function() return nil end,
    HandlePortalBoundary = function() return false end,
    BackoffFastTween = function() end,
    BuildRoute = function() return nil end,
}

-- A plain `hrp.CFrame = dest` gets reconciled back: the Humanoid keeps driving
-- the root and the server accepts only ~16 studs of displacement per frame,
-- anything further is rewound -> the character "snaps back" (giat lai).
-- So walk the root toward the target in repeated Heartbeat writes, <=250 studs
-- each, and stop once the residual is under 5 studs or the budget runs out.
local HOP_MAX = 250
local HOP_FRAMES = 180

local function hardTeleportImpl(hrp, hum, destCF)
    if not hrp or not hrp.Parent or typeof(destCF) ~= "CFrame" then
        return false
    end
    cancelTweenOnlyImpl()

    local rot = destCF - destCF.Position
    local prevState = nil
    if hum then
        pcall(function() prevState = hum:GetState() end)
        pcall(function() hum.PlatformStand = true end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Physics) end)
    end

    local function freeze()
        pcall(function()
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end)
        pcall(function() hrp.Velocity = Vector3.zero end)
    end

    local function put(cf)
        if hrp.Parent then
            freeze()
            hrp.CFrame = cf
            hrp.Position = cf.Position
        end
    end

    local function restore()
        if hum then
            pcall(function() hum.PlatformStand = false end)
            if prevState then pcall(function() hum:ChangeState(prevState) end) end
        end
    end

    if not (RunServiceSvc and RunServiceSvc.Heartbeat) then
        put(destCF)
        restore()
        return true
    end

    local frames = 0
    local conn
    conn = RunServiceSvc.Heartbeat:Connect(function()
        frames = frames + 1
        if not hrp.Parent then
            if conn then pcall(function() conn:Disconnect() end) end
            return
        end
        local rem = destCF.Position - hrp.Position
        local dist = rem.Magnitude
        if dist <= 5 then
            put(destCF)
            if conn then pcall(function() conn:Disconnect() end) end
            restore()
            return
        end
        local step = math.min(dist, HOP_MAX)
        put(CFrame.new(hrp.Position + rem.Unit * step) * rot)
        if frames >= HOP_FRAMES then
            if conn then pcall(function() conn:Disconnect() end) end
            restore()
            -- Still short: hand the remainder to the tween so it converges
            -- instead of leaving the character parked mid-way.
            if (destCF.Position - hrp.Position).Magnitude > 40 then
                playToTargetTweenImpl(hrp, destCF, 350, 6)
            end
        end
    end)
    return true
end

local function toTargetImpl(targetCF, instantSnap, _ignoreFruitBusy)
    if typeof(targetCF) ~= "CFrame" then
        return
    end
    local lp = getLocalPlayer()
    local char = lp and lp.Character
    if not char then
        return
    end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then
        return
    end

    if hum.Sit then
        cancelTweenOnlyImpl()
        hum.Jump = true
        task.wait(0.05)
    end

    local destCF = targetCF
    if Settings and Settings["Teleport Y"] then
        local hpThresh = tonumber(Settings["% Health Player"]) or 40
        local maxHp = hum.MaxHealth > 0 and hum.MaxHealth or 100
        if (hum.Health / maxHp) * 100 < hpThresh then
            local offsetY = tonumber(Settings["Distance Teleport Y"]) or 800
            destCF = destCF * CFrame.new(0, offsetY, 0)
        end
    end

    local dist = (destCF.Position - hrp.Position).Magnitude
    local snapRadius = instantSnap and 35 or 60
    if dist <= snapRadius then
        hardTeleportImpl(hrp, hum, destCF)
        return
    end

    local speed = (Settings and Settings["FastTween (risk)"]) and 350 or 275
    if Settings and Settings["Use Method Teleport"] and dist > 250 and dist < 2500 then
        hardTeleportImpl(hrp, hum, destCF)
        return
    end

    playToTargetTweenImpl(hrp, destCF, speed, 8)
end

local function installNoclipStepped()
    if noclipConn or not RunServiceSvc or not RunServiceSvc.Stepped then
        return
    end
    noclipConn = RunServiceSvc.Stepped:Connect(function()
        if not Env.noclip then
            return
        end
        local lp = getLocalPlayer()
        local char = lp and lp.Character
        if not char then
            return
        end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end)
end

-- ============================================================================
-- 2. COMBAT, WEAPONS, MOBS & ITEMS
-- ============================================================================
local lastBusoTime = -10
local lastKenTime = -10
local lastClickTime = -10
local cachedInv = nil
local cachedInvAt = -10

local function getCachedInventory()
    local now = tick()
    if cachedInv and (now - cachedInvAt) < 2.5 then
        return cachedInv
    end
    local cf = getCommF()
    if not cf then
        return cachedInv or {}
    end
    local ok, data = pcall(function()
        return cf:InvokeServer("getInventory")
    end)
    if ok and type(data) == "table" then
        cachedInv = data
        cachedInvAt = now
    end
    return cachedInv or {}
end

local function findToolByCategory(category)
    local lp = getLocalPlayer()
    if not lp then
        return nil
    end
    local containers = {}
    if lp.Character then
        table.insert(containers, lp.Character)
    end
    local bp = lp:FindFirstChild("Backpack")
    if bp then
        table.insert(containers, bp)
    end

    local wanted = category or (Settings and Settings["Select Weapon"]) or "Melee"
    for _, container in ipairs(containers) do
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then
                if item.ToolTip == wanted or item.Name == wanted then
                    return item
                end
            end
        end
    end

    if wanted == "Blox Fruit" then
        for _, container in ipairs(containers) do
            for _, item in ipairs(container:GetChildren()) do
                if item:IsA("Tool") and (item.ToolTip == "Blox Fruit" or string.find(item.Name, "Fruit", 1, true)) then
                    return item
                end
            end
        end
    end

    -- Fallback: first available tool if category was not matched literally
    for _, container in ipairs(containers) do
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") and (item.ToolTip == "Melee" or item.ToolTip == "Sword" or item.ToolTip == "Gun" or item.ToolTip == "Blox Fruit") then
                return item
            end
        end
    end
    return nil
end

local function nameWeaponImpl(category, _allowFruitObj)
    local tool = findToolByCategory(category)
    return tool and tool.Name or nil
end

local function equipToolImpl(toolOrName)
    local lp = getLocalPlayer()
    local char = lp and lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not lp or not char or not hum or hum.Health <= 0 then
        return nil
    end

    local tool = nil
    if typeof(toolOrName) == "Instance" and toolOrName:IsA("Tool") then
        tool = toolOrName
    elseif type(toolOrName) == "string" and toolOrName ~= "" then
        tool = char:FindFirstChild(toolOrName) or (lp:FindFirstChild("Backpack") and lp.Backpack:FindFirstChild(toolOrName))
    end
    if not tool then
        tool = findToolByCategory(Settings and Settings["Select Weapon"] or "Melee")
    end
    if tool and tool.Parent ~= char then
        pcall(function()
            hum:EquipTool(tool)
        end)
    end
    return tool
end

local function usedualFlockImpl()
    local lp = getLocalPlayer()
    local char = lp and lp.Character
    if not char or char:FindFirstChild("HasBuso") then
        return
    end
    local now = tick()
    if (now - lastBusoTime) < 3 then
        return
    end
    lastBusoTime = now
    local cf = getCommF()
    if cf then
        pcall(function()
            cf:InvokeServer("Buso")
        end)
    end
end

local function turnOnObservationImpl()
    local lp = getLocalPlayer()
    if not lp or not lp.Character then
        return
    end
    local now = tick()
    if (now - lastKenTime) < 3 then
        return
    end
    lastKenTime = now
    local rs = ReplicatedStorage or getServiceSafe("ReplicatedStorage")
    local remotes = rs and rs:FindFirstChild("Remotes")
    local commE = remotes and remotes:FindFirstChild("CommE")
    if commE then
        pcall(function()
            commE:FireServer("Ken", true)
        end)
    end
end

local function collectTargetList(nameOrTbl)
    local targets = {}
    if type(nameOrTbl) == "string" and nameOrTbl ~= "" then
        targets[stripMobLevel(nameOrTbl)] = true
        targets[nameOrTbl] = true
    elseif type(nameOrTbl) == "table" then
        for k, v in pairs(nameOrTbl) do
            if type(k) == "number" and type(v) == "string" and v ~= "" then
                targets[stripMobLevel(v)] = true
                targets[v] = true
            elseif type(k) == "string" and v and k ~= "" then
                targets[stripMobLevel(k)] = true
                targets[k] = true
            end
        end
    end
    return targets
end

local function detectMobImpl(nameOrTbl)
    local enemies = workspace and workspace:FindFirstChild("Enemies")
    if not enemies then
        return nil
    end
    local lp = getLocalPlayer()
    local myHrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    local wanted = collectTargetList(nameOrTbl)
    local matchAny = next(wanted) == nil

    local bestMob = nil
    local bestDist = math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if isMobAliveImpl(mob) then
            local clean = stripMobLevel(mob.Name)
            if matchAny or wanted[mob.Name] or wanted[clean] then
                local dist = myHrp and (mob.HumanoidRootPart.Position - myHrp.Position).Magnitude or 0
                if dist < bestDist then
                    bestDist = dist
                    bestMob = mob
                end
            end
        end
    end
    if not bestMob and not matchAny then
        -- Fallback: scan descendants in case mobs are nested under sub-folders.
        local okDesc, desc = pcall(function() return enemies:GetDescendants() end)
        if okDesc and type(desc) == "table" then
            for _, mob in ipairs(desc) do
                if mob ~= enemies and isMobAliveImpl(mob) then
                    local clean = stripMobLevel(mob.Name)
                    if wanted[mob.Name] or wanted[clean] then
                        local dist = myHrp and (mob.HumanoidRootPart.Position - myHrp.Position).Magnitude or 0
                        if dist < bestDist then
                            bestDist = dist
                            bestMob = mob
                        end
                    end
                end
            end
        end
    end
    return bestMob
end

local function getEnemySpawnsList()
    local list = {}
    local wo = workspace and workspace:FindFirstChild("_WorldOrigin")
    local spawns = wo and wo:FindFirstChild("EnemySpawns")
    if spawns then
        for _, child in ipairs(spawns:GetChildren()) do
            table.insert(list, child)
        end
    end
    if #list == 0 and workspace then
        -- Fallback: some builds nest EnemySpawns under Map or Enemies.
        local map = workspace:FindFirstChild("Map")
        local alt = map and map:FindFirstChild("EnemySpawns")
        if alt then
            for _, child in ipairs(alt:GetChildren()) do
                table.insert(list, child)
            end
        end
    end
    return list
end

local function detectPartSpawnMobImpl(nameOrTbl, skipIgnored)
    local wanted = collectTargetList(nameOrTbl)
    local lp = getLocalPlayer()
    local myHrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    local bestPart = nil
    local bestDist = math.huge
    for _, sp in ipairs(getEnemySpawnsList()) do
        if sp:IsA("BasePart") then
            local clean = stripMobLevel(sp.Name)
            if wanted[sp.Name] or wanted[clean] then
                if not skipIgnored or not sp:FindFirstChild("Ignored") then
                    local dist = myHrp and (sp.Position - myHrp.Position).Magnitude or 0
                    if dist < bestDist then
                        bestDist = dist
                        bestPart = sp
                    end
                end
            end
        end
    end
    return bestPart
end

local nameTableIdx = 0
local function detectNameTablePartImpl(list)
    if type(list) ~= "table" or #list == 0 then
        return ""
    end
    nameTableIdx = (nameTableIdx % #list) + 1
    return list[nameTableIdx]
end

local function deleteIgnoredInFolder(folder)
    if not folder then
        return
    end
    for _, item in ipairs(folder:GetChildren()) do
        local ign = item:FindFirstChild("Ignored")
        if ign then
            pcall(function()
                ign:Destroy()
            end)
        end
    end
end

local function sizePartImpl(mob)
    if not mob or not mob.Parent then
        return
    end
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if hrp then
        pcall(function()
            hrp.CanCollide = false
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end)
    end
end

local function getBladeHitsImpl(_char, _hrpList, radius, _checkAlive)
    local out = {}
    local enemies = workspace and workspace:FindFirstChild("Enemies")
    if not enemies then
        return out
    end
    local lp = getLocalPlayer()
    local myHrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not myHrp then
        return out
    end
    local maxR = tonumber(radius) or 65
    for _, mob in ipairs(enemies:GetChildren()) do
        if isMobAliveImpl(mob) then
            local part = mob:FindFirstChild("HumanoidRootPart")
            if part and (part.Position - myHrp.Position).Magnitude <= maxR then
                table.insert(out, part)
            end
        end
    end
    return out
end

Env.getBladeHits = Env.getBladeHits or getBladeHitsImpl

local function clickM1Impl(target)
    local now = tick()
    if (now - lastClickTime) < 0.085 then
        return
    end
    lastClickTime = now

    local weaponCat = (Settings and Settings["Select Weapon"]) or "Melee"
    equipToolImpl(nameWeaponImpl(weaponCat))

    local hitPart = nil
    local targets = {}
    if typeof(target) == "Instance" then
        hitPart = target:IsA("BasePart") and target or target:FindFirstChild("HumanoidRootPart") or target:FindFirstChild("Head")
    end
    for _, part in ipairs(getBladeHitsImpl(nil, nil, 65)) do
        if not hitPart then
            hitPart = part
        end
        table.insert(targets, { part.Parent, part })
    end
    -- Ensure the explicit target is always included even when out of blade radius.
    if hitPart and hitPart.Parent then
        local found = false
        for _, entry in ipairs(targets) do
            if entry[2] == hitPart then
                found = true
                break
            end
        end
        if not found then
            table.insert(targets, { hitPart.Parent, hitPart })
        end
    end

    local rs = ReplicatedStorage or getServiceSafe("ReplicatedStorage")
    local modules = rs and rs:FindFirstChild("Modules")
    local net = modules and modules:FindFirstChild("Net")
    local regAttack = net and net:FindFirstChild("RE/RegisterAttack")
    local regHit = net and net:FindFirstChild("RE/RegisterHit")

    if regAttack and regHit and hitPart then
        pcall(function()
            regAttack:FireServer(0)
            regHit:FireServer(hitPart, targets)
        end)
        return
    end

    if VirtualUser then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:Button1Down(Vector2.new(1280, 672))
        end)
    end
end

local function isKeyEnabledForWeapon(weaponType, keyName)
    local selMap = Settings and Settings["Select Skills " .. tostring(weaponType)]
    if type(selMap) ~= "table" or next(selMap) == nil then
        return true
    end
    return selMap[keyName] == true
end

local function autoAllSkillImpl(weaponOverride)
    if not VirtualInputManager then
        return
    end
    local weaponCat = weaponOverride or (Settings and Settings["Select Weapon"]) or "Melee"
    for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do
        if isKeyEnabledForWeapon(weaponCat, k) then
            local holdSec = tonumber(Settings and Settings["Skill " .. k .. " " .. weaponCat]) or 0.1
            holdSec = math.max(0.05, math.min(holdSec, 1.5))
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, k, false, game)
                task.wait(holdSec)
                VirtualInputManager:SendKeyEvent(false, k, false, game)
            end)
        end
    end
end

local function isNetworkOwnerCompat(part)
    if not part or not part.Parent then
        return false
    end
    if type(isnetworkowner) == "function" then
        local ok, res = pcall(isnetworkowner, part)
        if ok then
            return res
        end
    end
    local lp = getLocalPlayer()
    local myHrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    return myHrp and (myHrp.Position - part.Position).Magnitude <= 350 or false
end

local function detectItemPlrImpl(name)
    local lp = getLocalPlayer()
    if not lp or type(name) ~= "string" then
        return nil
    end
    local char = lp.Character
    if char and char:FindFirstChild(name) then
        return char:FindFirstChild(name)
    end
    local bp = lp:FindFirstChild("Backpack")
    if bp and bp:FindFirstChild(name) then
        return bp:FindFirstChild(name)
    end
    return nil
end

local function checkCountItemImpl(itemName, minCount)
    if detectItemPlrImpl(itemName) then
        return true
    end
    local needed = tonumber(minCount) or 1
    for _, item in ipairs(getCachedInventory()) do
        if type(item) == "table" and (item.Name == itemName or item.Type == itemName) then
            local cnt = tonumber(item.Count) or 1
            if cnt >= needed then
                return true
            end
        end
    end
    return false
end

local DEFAULT_BOSSES = {
    "The Gorilla King", "Chef", "Yeti", "Mob Leader", "Vice Admiral", "Warden",
    "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God",
    "Cyborg", "Saber Expert", "Diamond", "Jeremy", "Fajita", "Don Swan",
    "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral",
    "Tide Keeper", "Stone", "Island Empress", "Kilo Admiral", "Captain Elephant",
    "Beautiful Pirate", "Cake Queen", "Longma", "Soul Reaper", "Dough King",
    "rip_indra True Form", "Tyrant of the Skies",
}

local function checkNameBossImpl(nameOrTbl)
    local wanted = collectTargetList(nameOrTbl)
    local enemies = workspace and workspace:FindFirstChild("Enemies")
    if enemies then
        for _, mob in ipairs(enemies:GetChildren()) do
            if isMobAliveImpl(mob) and (wanted[mob.Name] or wanted[stripMobLevel(mob.Name)]) then
                return mob
            end
        end
    end
    if ReplicatedStorage then
        for _, obj in ipairs(ReplicatedStorage:GetChildren()) do
            if (obj:IsA("Model")) and (wanted[obj.Name] or wanted[stripMobLevel(obj.Name)]) then
                return obj
            end
        end
    end
    return nil
end

local function getQuestTextImpl()
    local lp = getLocalPlayer()
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    if not quest then
        return ""
    end
    local container = quest:FindFirstChild("Container")
    if quest.Visible == false then
        return ""
    end
    if quest.Visible == nil and container and container.Visible == false then
        return ""
    end

    local function readText(inst)
        if not inst then
            return nil
        end
        local okText, txt = pcall(function()
            return inst.Text
        end)
        if okText and type(txt) == "string" and txt ~= "" then
            return txt
        end
        return nil
    end

    local candidates = {}
    if container then
        local qt = container:FindFirstChild("QuestTitle")
        if qt then
            table.insert(candidates, qt:FindFirstChild("Title"))
            table.insert(candidates, qt)
        end
        table.insert(candidates, container:FindFirstChild("Title"))
        table.insert(candidates, container:FindFirstChild("Text"))
    end
    local qt2 = quest:FindFirstChild("QuestTitle")
    if qt2 then
        table.insert(candidates, qt2:FindFirstChild("Title"))
        table.insert(candidates, qt2)
    end
    table.insert(candidates, quest:FindFirstChild("Title"))
    table.insert(candidates, quest:FindFirstChild("Text"))

    for _, inst in ipairs(candidates) do
        local txt = readText(inst)
        if txt then
            return txt
        end
    end

    -- Fallback: scan descendants for the first non-empty TextLabel/TextButton.
    local okDesc, desc = pcall(function()
        return quest:GetDescendants()
    end)
    if okDesc and type(desc) == "table" then
        for _, inst in ipairs(desc) do
            local okIs, isText = pcall(function()
                return inst:IsA("TextLabel") or inst:IsA("TextButton")
            end)
            if okIs and isText then
                local txt = readText(inst)
                if txt then
                    return txt
                end
            end
        end
    end

    -- Quest frame is visible but text path changed; treat as active.
    return "Active"
end

local function checkInRaidImpl()
    local wo = workspace and workspace:FindFirstChild("_WorldOrigin")
    local locs = wo and wo:FindFirstChild("Locations")
    if locs and locs:FindFirstChild("Island 1") then
        return true
    end
    local lp = getLocalPlayer()
    local pg = lp and lp:FindFirstChild("PlayerGui")
    local ok, vis = pcall(function()
        return pg.Main.TopHUDList.RaidTimer.Visible
    end)
    return ok and vis == true or false
end

local function getLastRaidIslandImpl()
    local wo = workspace and workspace:FindFirstChild("_WorldOrigin")
    local locs = wo and wo:FindFirstChild("Locations")
    if not locs then
        return nil
    end
    for i = 5, 1, -1 do
        local isl = locs:FindFirstChild("Island " .. tostring(i))
        if isl then
            return isl
        end
    end
    return nil
end

local function checkMoonImpl()
    local sky = Lighting and Lighting:FindFirstChildOfClass("Sky")
    if not sky then
        return ""
    end
    local tex = tostring(sky.MoonTextureId or "")
    if string.find(tex, "9709149431", 1, true) then
        return "Full Moon"
    elseif string.find(tex, "9709149052", 1, true) then
        return "Next Night"
    end
    return ""
end

local function checkBoatImpl(requireBeastHunter)
    local boats = workspace and workspace:FindFirstChild("Boats")
    if not boats then
        return nil
    end
    local lp = getLocalPlayer()
    if not lp then
        return nil
    end
    for _, boat in ipairs(boats:GetChildren()) do
        if boat:IsA("Model") then
            local owner = boat:FindFirstChild("Owner")
            local isMine = owner and (owner.Value == lp or tostring(owner.Value) == lp.Name or owner.Value == lp.UserId)
            if isMine then
                if not requireBeastHunter or boat.Name == "Beast Hunter" then
                    return boat
                end
            end
        end
    end
    return nil
end

-- ============================================================================
-- 3. ESP LABEL RENDERER (supports both BasePart/Model and Vector3 anchors)
-- ============================================================================
local function createEspLabelImpl(adornTarget, color, textFn, keepFn, onCleanup)
    local lp = getLocalPlayer()
    local pg = lp and lp:FindFirstChild("PlayerGui")
    if not pg then
        if onCleanup then pcall(onCleanup) end
        return
    end

    local espFolder = pg:FindFirstChild("BananaFluentESP")
    if not espFolder then
        espFolder = Instance.new("Folder")
        espFolder.Name = "BananaFluentESP"
        espFolder.Parent = pg
    end

    local adornee = nil
    local tempAnchor = nil
    if typeof(adornTarget) == "Instance" then
        adornee = adornTarget
    elseif typeof(adornTarget) == "Vector3" then
        tempAnchor = Instance.new("Part")
        tempAnchor.Name = "BananaESPVecAnchor"
        tempAnchor.Anchored = true
        tempAnchor.CanCollide = false
        tempAnchor.Transparency = 1
        tempAnchor.Size = Vector3.new(1, 1, 1)
        tempAnchor.Position = adornTarget
        tempAnchor.Parent = workspace
        adornee = tempAnchor
    end

    if not adornee then
        if onCleanup then pcall(onCleanup) end
        return
    end

    local bbg = Instance.new("BillboardGui")
    bbg.Name = "BananaESPTag"
    bbg.Adornee = adornee
    bbg.AlwaysOnTop = true
    bbg.Size = UDim2.fromOffset(180, 44)
    bbg.StudsOffset = Vector3.new(0, 2.5, 0)
    bbg.Parent = espFolder

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.fromScale(1, 1)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextStrokeTransparency = 0.25
    lbl.TextColor3 = typeof(color) == "Color3" and color or Color3.fromRGB(255, 255, 255)
    lbl.Text = ""
    lbl.Parent = bbg

    task.spawn(function()
        while bbg.Parent and (not tempAnchor or tempAnchor.Parent) do
            if typeof(adornTarget) == "Instance" and not adornTarget.Parent then
                break
            end
            if type(keepFn) == "function" then
                local okKeep, shouldKeep = pcall(keepFn)
                if not okKeep or not shouldKeep then
                    break
                end
            end
            local pos = tempAnchor and tempAnchor.Position or (adornee.Position)
            local okTxt, txt = pcall(textFn, pos)
            if okTxt and txt ~= nil then
                lbl.Text = tostring(txt)
            end
            task.wait(0.25)
        end
        pcall(function() bbg:Destroy() end)
        if tempAnchor then
            pcall(function() tempAnchor:Destroy() end)
        end
        if type(onCleanup) == "function" then
            pcall(onCleanup)
        end
    end)
end

-- ============================================================================
-- 4. AUTO-FARM LEVEL QUEST RESOLVER & UTILITY RUNNERS
-- ============================================================================
local cachedQuestsModule = nil
local lastQuestClaimKey = nil
local lastQuestClaimAt = 0

local function selectQuestForLevel(level)
    if not cachedQuestsModule and ReplicatedStorage and ReplicatedStorage:FindFirstChild("Quests") then
        local ok, mod = pcall(function()
            return require(ReplicatedStorage.Quests)
        end)
        if ok and type(mod) == "table" then
            cachedQuestsModule = mod
        end
    end
    if type(cachedQuestsModule) ~= "table" then
        return nil
    end

    local lpLevel = tonumber(level) or 1
    local bestReq = -1
    local bestEntry = nil
    local spawnNames = {}
    for _, sp in ipairs(getEnemySpawnsList()) do
        spawnNames[stripMobLevel(sp.Name)] = sp
        spawnNames[sp.Name] = sp
    end

    for questName, tiers in pairs(cachedQuestsModule) do
        if type(tiers) == "table" and questName ~= "BartiloQuest" and questName ~= "CitizenQuest" then
            for qId, data in pairs(tiers) do
                local req = type(data) == "table" and tonumber(data.LevelReq) or nil
                if req and req <= lpLevel and type(data.Task) == "table" then
                    local targetMob = nil
                    local directMob = data.Task.MobName or data.Task.Name or data.Task.Mob
                    if type(directMob) == "string" and directMob ~= "" then
                        targetMob = directMob
                    end
                    if not targetMob then
                        for mobName, count in pairs(data.Task) do
                            if type(mobName) == "string" and mobName ~= ""
                                and mobName ~= "MobName" and mobName ~= "Name" and mobName ~= "Mob"
                                and mobName ~= "Count" and mobName ~= "Amount" then
                                if type(count) == "number" and count >= 1 then
                                    targetMob = mobName
                                    break
                                elseif type(count) == "table" then
                                    local c = tonumber(count.Count or count.Amount or count[2] or 1)
                                    if c and c >= 1 then
                                        targetMob = mobName
                                        break
                                    end
                                end
                            elseif type(mobName) == "number" and type(count) == "string" and count ~= "" then
                                targetMob = count
                                break
                            elseif type(mobName) == "number" and type(count) == "table" then
                                local nested = count.MobName or count.Name or count.Mob or count[1]
                                if type(nested) == "string" and nested ~= "" then
                                    targetMob = nested
                                    break
                                end
                            end
                        end
                    end
                    -- Filter to current Sea using EnemySpawns or GuideModule presence
                    if targetMob and (next(spawnNames) == nil or spawnNames[stripMobLevel(targetMob)] or spawnNames[targetMob]) then
                        if req > bestReq then
                            bestReq = req
                            bestEntry = {
                                QuestName = questName,
                                Id = qId,
                                MobName = targetMob,
                                LevelReq = req,
                                Pos = nil,
                            }
                        end
                    end
                end
            end
        end
    end

    -- Resolve quest NPC position from ReplicatedStorage.GuideModule if available
    if bestEntry and ReplicatedStorage and ReplicatedStorage:FindFirstChild("GuideModule") then
        pcall(function()
            local guide = require(ReplicatedStorage.GuideModule)
            if type(guide) == "table" and type(guide.Data) == "table" and type(guide.Data.NPCList) == "table" then
                local function toCFrame(pos)
                    if typeof(pos) == "CFrame" then
                        return pos
                    elseif typeof(pos) == "Vector3" then
                        return CFrame.new(pos)
                    elseif type(pos) == "table" and pos.X and pos.Y and pos.Z then
                        return CFrame.new(pos.X, pos.Y, pos.Z)
                    end
                    return nil
                end
                for _, npcData in pairs(guide.Data.NPCList) do
                    if type(npcData) == "table" and type(npcData.Levels) == "table" then
                        local matched = false
                        for _, lvl in ipairs(npcData.Levels) do
                            if tonumber(lvl) == bestEntry.LevelReq then
                                matched = true
                                break
                            end
                        end
                        if not matched then
                            for _, lvl in pairs(npcData.Levels) do
                                if tonumber(lvl) == bestEntry.LevelReq then
                                    matched = true
                                    break
                                end
                            end
                        end
                        if matched and npcData.Position then
                            local cf = toCFrame(npcData.Position)
                            if cf then
                                bestEntry.Pos = cf
                                return
                            end
                        end
                    end
                end
            end
        end)
    end
    if bestEntry and not bestEntry.Pos then
        local sp = detectPartSpawnMobImpl(bestEntry.MobName, false)
        if sp then
            bestEntry.Pos = sp.CFrame
        end
    end
    return bestEntry
end

local function attackMobFallbackImpl()
    local mob = detectMobImpl({})
    if mob and mob:FindFirstChild("HumanoidRootPart") then
        usedualFlockImpl()
        sizePartImpl(mob)
        if Env.BringMob then pcall(Env.BringMob, mob) end
        toTargetImpl(mob.HumanoidRootPart.CFrame * CFrame.new(0, 18, 0))
        clickM1Impl(mob)
        return true
    end
    local sp = detectPartSpawnMobImpl({}, false)
    if not sp then
        local spawns = getEnemySpawnsList()
        sp = spawns[1]
    end
    if sp and sp.CFrame then
        toTargetImpl(sp.CFrame * CFrame.new(0, 40, 0))
        return true
    end
    return false
end

-- Claim latch: once a quest is accepted we keep farming it until the quest id
-- changes or no mob shows up for FARM_RECLAIM_AFTER seconds. Without this the
-- HUD text lags behind StartQuest and every tick re-enters the claim branch,
-- returns early, and the character never moves or attacks.
local farmClaim = { key = nil, at = 0, lastMobAt = 0 }
local FARM_RECLAIM_AFTER = 20

function Runtime.runStartFarmStep()
    local lp = getLocalPlayer()
    local level = lp and lp:FindFirstChild("Data") and lp.Data:FindFirstChild("Level") and lp.Data.Level.Value or 1
    local q = selectQuestForLevel(level)
    if not q then
        attackMobFallbackImpl()
        return
    end

    local activeQuest = getQuestTextImpl()
    local questKey = tostring(q.QuestName) .. "#" .. tostring(q.Id)
    if farmClaim.key ~= questKey then
        farmClaim.key, farmClaim.at, farmClaim.lastMobAt = questKey, 0, 0
    end
    local claimed = farmClaim.at > 0

    if activeQuest == "" and not claimed then
        if q.Pos then
            local hrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
            if hrp and (q.Pos.Position - hrp.Position).Magnitude > 12 then
                toTargetImpl(q.Pos * CFrame.new(0, 4, 2))
                return
            end
            local cf = getCommF()
            if cf then
                pcall(function()
                    cf:InvokeServer("StartQuest", tostring(q.QuestName), q.Id)
                end)
                farmClaim.at = tick()
                lastQuestClaimKey, lastQuestClaimAt = questKey, farmClaim.at
                task.wait(0.35)
            end
            return
        end
    elseif not claimed then
        -- HUD already shows a quest for this key; latch it and farm.
        farmClaim.at = tick()
    end

    local mob = detectMobImpl(q.MobName)
    if not mob and (tick() - farmClaim.lastMobAt) > FARM_RECLAIM_AFTER and farmClaim.lastMobAt > 0 then
        -- Quest is accepted but the target mob never appeared: re-accept it.
        farmClaim.at, farmClaim.lastMobAt = 0, 0
    end
    if mob then
        farmClaim.lastMobAt = tick()
        -- Bounded so the step always returns to the scheduler instead of
        -- starving every other toggle while a long fight runs.
        local budget = 40
        while budget > 0 and isMobAliveImpl(mob) and Settings and Settings["Start Farm"] do
            budget = budget - 1
            task.wait(0.02)
            if not isMobAliveImpl(mob) then
                break
            end
            local mhrp = mob:FindFirstChild("HumanoidRootPart")
            if not mhrp then
                break
            end
            sizePartImpl(mob)
            if Env.BringMob then pcall(Env.BringMob, mob) end
            usedualFlockImpl()
            toTargetImpl(mhrp.CFrame * CFrame.new(0, 18, 0))
            clickM1Impl(mob)
        end
    else
        local sp = detectPartSpawnMobImpl(q.MobName, false)
        if sp then
            -- Low-level quest spawns sit thousands of studs away. Tweening there
            -- at ~275 studs/s gives streaming ~10s to delete the target part
            -- mid-flight, so the character never arrives. Snap instead.
            local char = lp and lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum2 = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and (sp.Position - hrp.Position).Magnitude > 80 then
                hardTeleportImpl(hrp, hum2, sp.CFrame * CFrame.new(0, 12, 0))
            else
                toTargetImpl(sp.CFrame * CFrame.new(0, 8, 0), true)
            end
        else
            attackMobFallbackImpl()
        end
    end
end

function Runtime.runBringMobAmbientStep()
    if not Settings or not Settings["Bring Mob"] then
        return
    end
    local mob = detectMobImpl({})
    if mob and type(Env.BringMob) == "function" then
        Env.BringMob(mob)
    end
end

function Runtime.runTeleportPlayerStep()
    local name = Settings and Settings["Select Player PVP"]
    if not Players or not name or name == "" then
        return
    end
    local target = Players:FindFirstChild(name)
    local tHrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if tHrp then
        toTargetImpl(tHrp.CFrame * CFrame.new(0, 5, 0))
    end
end

function Runtime.runFollowPlayerStep()
    local name = (Settings and Settings["Select Player PVP"] ~= "" and Settings["Select Player PVP"])
        or (Settings and Settings["Select Friend"])
    if not Players or not name or name == "" then
        return
    end
    local target = Players:FindFirstChild(name)
    local tHrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if tHrp then
        toTargetImpl(tHrp.CFrame * CFrame.new(0, 4, 6))
    end
end

function Runtime.runTeleportFruitStep()
    if not workspace then
        return
    end
    for _, obj in ipairs(workspace:GetChildren()) do
        if (obj:IsA("Tool") or obj:IsA("Model")) and string.find(obj.Name, "Fruit", 1, true) then
            local handle = obj:FindFirstChild("Handle") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
            if handle then
                toTargetImpl(handle.CFrame)
                return
            end
        end
    end
end

function Runtime.runAutoTurnOnV4Step()
    local lp = getLocalPlayer()
    local char = lp and lp.Character
    local bp = lp and lp:FindFirstChild("Backpack")
    if not char or not bp then
        return
    end
    local awk = bp:FindFirstChild("Awakening") or char:FindFirstChild("Awakening")
    if awk then
        pcall(function()
            awk.RemoteFunction:InvokeServer(true)
        end)
    end
end

function Runtime.runAutoTurnOnV3Step()
    local rs = ReplicatedStorage or getServiceSafe("ReplicatedStorage")
    local remotes = rs and rs:FindFirstChild("Remotes")
    local commE = remotes and remotes:FindFirstChild("CommE")
    if commE then
        pcall(function()
            commE:FireServer("ActivateAbility")
        end)
    end
end

function Runtime.runCollectBoneStep(hub)
    local fn = hub and hub.Islands_Events and hub.Islands_Events.findDinoBone_1287
    local bone = type(fn) == "function" and fn() or nil
    if bone and bone.Parent then
        local target = bone:IsA("BasePart") and bone or bone:FindFirstChildWhichIsA("BasePart")
        if target then
            toTargetImpl(target.CFrame)
        end
    end
end

function Runtime.runCollectEggStep(hub)
    local fn = hub and hub.Islands_Events and hub.Islands_Events.findDragonEgg_14522
    local egg = type(fn) == "function" and fn() or nil
    if egg and egg.Parent then
        local target = egg:IsA("BasePart") and egg or egg:FindFirstChildWhichIsA("BasePart")
        if target then
            toTargetImpl(target.CFrame)
            local prompt = target:FindFirstChildWhichIsA("ProximityPrompt") or egg:FindFirstChildWhichIsA("ProximityPrompt", true)
            if prompt and type(fireproximityprompt) == "function" then
                pcall(fireproximityprompt, prompt)
            end
        end
    end
end

function Runtime.runCollectBerryStep(hub)
    local fn = hub and hub.Raid_Dungeon and hub.Raid_Dungeon.collectBerries_2049
    local bush = type(fn) == "function" and fn() or nil
    if bush and bush.Parent then
        local ok, cf = pcall(function()
            return bush.Parent:GetAttribute("CFrame")
        end)
        if ok and typeof(cf) == "CFrame" then
            toTargetImpl(cf)
            local prompt = bush.Parent:FindFirstChildWhichIsA("ProximityPrompt", true)
            if prompt and type(fireproximityprompt) == "function" then
                pcall(fireproximityprompt, prompt)
            end
        end
    end
end

function Runtime.runFarmObservationStep()
    turnOnObservationImpl()
    local mob = detectMobImpl({})
    if mob and isMobAliveImpl(mob) then
        toTargetImpl(mob.HumanoidRootPart.CFrame * CFrame.new(0, 6, 6))
    end
end

function Runtime.getSeaMobs(hub)
    local seen = {}
    local list = {}
    if type(hub) == "table" and hub.Quests_Farm and type(hub.Quests_Farm.initQuestEnemySpawns_8062) == "function" then
        local ok, tbl = pcall(hub.Quests_Farm.initQuestEnemySpawns_8062)
        if ok and type(tbl) == "table" then
            for k, _ in pairs(tbl) do
                if type(k) == "string" and k ~= "" and not seen[k] then
                    seen[k] = true
                    table.insert(list, k)
                end
            end
        end
    end
    if #list == 0 then
        for _, sp in ipairs(getEnemySpawnsList()) do
            local clean = stripMobLevel(sp.Name)
            if clean ~= "" and not string.find(sp.Name, "Boss", 1, true) and not seen[clean] then
                seen[clean] = true
                table.insert(list, clean)
            end
        end
    end
    table.sort(list)
    return list
end

function Runtime.getSeaBosses(hub)
    local seen = {}
    local list = {}
    if type(hub) == "table" and hub.Quests_Farm and type(hub.Quests_Farm.initBossList_10080) == "function" then
        local ok, tbl = pcall(hub.Quests_Farm.initBossList_10080)
        if ok and type(tbl) == "table" then
            for _, b in ipairs(tbl) do
                if type(b) == "string" and b ~= "" and not seen[b] then
                    seen[b] = true
                    table.insert(list, b)
                end
            end
        end
    end
    for _, b in ipairs(DEFAULT_BOSSES) do
        if not seen[b] then
            seen[b] = true
            table.insert(list, b)
        end
    end
    return list
end

-- ============================================================================
-- 5. INSTALL ALL MISSING GLOBALS & PATCH ALL 68 `Upval[pid][slot]` ENTRIES
-- ============================================================================
function Runtime.installGlobals(menuOptions, fightingStyleFlags)
    installNoclipStepped()

    local AimTargetProxy = setmetatable({}, {
        __index = function() return CFrame.new(0, 0, 0) end,
    })

    local DefaultPassMap = setmetatable({}, {
        __index = function() return false end,
    })

    local DefaultTrueFunc = function() return false end
    local NoopFunc = function() end

    installGlobal("TweenManager", TweenManagerImpl, true)
    installGlobal("toTarget", toTargetImpl, true)
    installGlobal("IsMobAlive", isMobAliveImpl, false)
    installGlobal("DetectMob", detectMobImpl, false)
    installGlobal("DetectNameTablePart", detectNameTablePartImpl, false)
    installGlobal("DetectPartSpawnMob", detectPartSpawnMobImpl, false)
    installGlobal("DeleteIgnoredMob", function() deleteIgnoredInFolder(workspace and workspace:FindFirstChild("Enemies")) end, false)
    installGlobal("DeleteIgnoredMobSpawn", function()
        local wo = workspace and workspace:FindFirstChild("_WorldOrigin")
        deleteIgnoredInFolder(wo and wo:FindFirstChild("EnemySpawns"))
    end, false)
    installGlobal("NameWeapon", nameWeaponImpl, false)
    installGlobal("equiptool", equipToolImpl, false)
    installGlobal("ClickM1", clickM1Impl, false)
    installGlobal("ClickM1Volcano", clickM1Impl, false)
    installGlobal("AutoAllSkill", autoAllSkillImpl, false)
    installGlobal("UsedualFlock", usedualFlockImpl, false)
    installGlobal("TurnOnObservation", turnOnObservationImpl, false)
    installGlobal("sizepart", sizePartImpl, false)
    installGlobal("isnetworkowner2", isNetworkOwnerCompat, false)
    installGlobal("CheckCountItem", checkCountItemImpl, false)
    installGlobal("CheckItemInventory", function(n) return checkCountItemImpl(n, 1) end, false)
    installGlobal("DetectItemPlr", detectItemPlrImpl, false)
    installGlobal("TableBoss", function() return DEFAULT_BOSSES end, false)
    installGlobal("CheckNameBoss", checkNameBossImpl, false)
    installGlobal("BossSpawn", function(n) return checkNameBossImpl(n) ~= nil end, false)
    installGlobal("checkboat", function() return checkBoatImpl(false) end, false)
    installGlobal("checkboatFind", function() return checkBoatImpl(false) end, false)
    installGlobal("checkboatBeastHunter", function() return checkBoatImpl(true) end, false)
    installGlobal("checkSpeedboat", function()
        local lp = getLocalPlayer()
        local hum = lp and lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
        return hum and hum.SeatPart or nil
    end, false)
    installGlobal("BoatTweenSpeed", function()
        return true, tonumber(Settings and Settings["Value Speed Boat"]) or 200
    end, false)
    installGlobal("TurnOffNoclipBoat", function(boat)
        if boat then
            for _, p in ipairs(boat:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end, false)
    installGlobal("GetQuestText", getQuestTextImpl, false)
    installGlobal("GetNameDoubleQuest", getQuestTextImpl, false)
    installGlobal("CheckInRaid", checkInRaidImpl, false)
    installGlobal("GetLastRaidIsland", getLastRaidIslandImpl, false)
    installGlobal("CheckMoon", checkMoonImpl, false)
    installGlobal("CheckClockTime", function()
        local t = Lighting and Lighting.ClockTime or 12
        return (t >= 18 or t < 5) and "Night" or "Day"
    end, false)
    installGlobal("HoldingChalice", function()
        return detectItemPlrImpl("God's Chalice") ~= nil
            or detectItemPlrImpl("Sweet Chalice") ~= nil
            or detectItemPlrImpl("Fist of Darkness") ~= nil
    end, false)
    installGlobal("GetTempleOfTime", function()
        local m = workspace and workspace:FindFirstChild("Map")
        return m and m:FindFirstChild("Temple of Time") or nil
    end, false)
    installGlobal("VerifyNearbyTrial", function()
        local tot = Env.GetTempleOfTime and Env.GetTempleOfTime()
        local lp = getLocalPlayer()
        local hrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        return tot and hrp and (tot.WorldPivot.Position - hrp.Position).Magnitude < 1200 or false
    end, false)
    installGlobal("CreateEspLabel", createEspLabelImpl, false)
    installGlobal("DetectPlayerESP", function()
        local lp = getLocalPlayer()
        if not Players then return nil end
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= lp and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and not plr.Character:FindFirstChild("Ignored") then
                return plr.Character
            end
        end
        return nil
    end, false)
    installGlobal("GetEspFruit", function()
        if not workspace then return nil end
        for _, obj in ipairs(workspace:GetChildren()) do
            if (obj:IsA("Tool") or obj:IsA("Model")) and string.find(obj.Name, "Fruit", 1, true) and not obj:FindFirstChild("Ignored") then
                return obj
            end
        end
        return nil
    end, false)
    installGlobal("GetFruitName", function(obj) return obj and obj.Name or "Fruit" end, false)
    installGlobal("DetectBerryESP", function()
        if not CollectionService then return nil end
        for _, b in ipairs(CollectionService:GetTagged("BerryBush")) do
            if b.Parent and not b.Parent:FindFirstChild("IgnoredBerry") then
                return b
            end
        end
        return nil
    end, false)
    installGlobal("DetectBerryCFrame", function(attrs)
        return attrs and attrs.CFrame and attrs.CFrame.Position or Vector3.new(0, 0, 0)
    end, false)
    installGlobal("DetectIsland", function()
        local wo = workspace and workspace:FindFirstChild("_WorldOrigin")
        local locs = wo and wo:FindFirstChild("Locations")
        if not locs then return nil end
        for _, loc in ipairs(locs:GetChildren()) do
            if loc:IsA("BasePart") and not loc:FindFirstChild("Ignored") then
                return loc
            end
        end
        return nil
    end, false)
    installGlobal("NameWorldMaterials", setmetatable({}, {
        __index = function()
            return setmetatable({}, {
                __index = function(_, pid)
                    if pid == Env.CheckPlaceId2 then return "TravelDressrosa" end
                    if pid == Env.CheckPlaceId3 then return "TravelMain" end
                    return "TravelZou"
                end,
            })
        end,
    }), false)
    installGlobal("NameMaterials", {}, false)
    installGlobal("NPCManager", {
        getNPCsByName = function(npcName)
            local res = {}
            local searchRoots = {}
            if workspace and workspace:FindFirstChild("NPCs") then table.insert(searchRoots, workspace.NPCs) end
            if ReplicatedStorage and ReplicatedStorage:FindFirstChild("NPCs") then table.insert(searchRoots, ReplicatedStorage.NPCs) end
            for _, root in ipairs(searchRoots) do
                local found = root:FindFirstChild(npcName)
                if found then
                    table.insert(res, { _modelState = { _instance = found } })
                end
            end
            return res
        end,
    }, false)
    installGlobal("TableMobSpawn", getEnemySpawnsList(), false)
    installGlobal("Realm", {
        safeGetCurrentSeaAsync = function()
            local pid = game and game.PlaceId
            if pid == Env.CheckPlaceId3 then return "Sea1" end
            if pid == Env.CheckPlaceId2 then return "Sea2" end
            if pid == Env.CheckPlaceId then return "Sea3" end
            return "Sea1"
        end,
    }, false)
    installGlobal("tryTeleport", function(placeId, _arg1, state)
        if TeleportService and game then
            if state then state.done = true end
            pcall(function() TeleportService:Teleport(placeId, getLocalPlayer()) end)
        end
    end, false)
    installGlobal("WarnOnce", function(key, msg)
        local seen = Env.__BF_WarnOnce
        if type(seen) ~= "table" then seen = {}; Env.__BF_WarnOnce = seen end
        if not seen[key] then
            seen[key] = true
            if type(warn) == "function" then warn(msg) else print(msg) end
        end
    end, false)
    installGlobal("TakeQuestLevel", function()
        if type(Env.runStartFarmStep) == "function" then Env.runStartFarmStep() end
    end, false)
    installGlobal("UploadSchemaToWeb", function() return nil end, false)
    installGlobal("PathFindChest", function() return nil end, false)
    installGlobal("CheckAbility", function() return true end, false)
    installGlobal("DetectPartMobBring", function(name, mob)
        local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
        return hrp or detectPartSpawnMobImpl(name, false)
    end, false)
    installGlobal("getcenter", function(name)
        local mob = detectMobImpl(name)
        return mob and mob:FindFirstChild("HumanoidRootPart") and mob.HumanoidRootPart.CFrame or CFrame.new(0, 0, 0)
    end, false)
    installGlobal("HoldMob", function(mob, cf)
        local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
        if hrp and typeof(cf) == "CFrame" then hrp.CFrame = cf end
    end, false)
    installGlobal("ReleaseMob", NoopFunc, false)
    installGlobal("FreezeMob", NoopFunc, false)
    installGlobal("ShootGunGeneric", function(target) clickM1Impl(target) end, false)
    installGlobal("QuestDojoTrainer", function() return nil end, false)
    installGlobal("DetectQuestSeaDragon", function() return detectMobImpl("Sea Dragon") end, false)
    installGlobal("AutoMinkV2", NoopFunc, false)
    installGlobal("AutoFishV2", NoopFunc, false)
    installGlobal("DetectPlayerAngel", function() return nil end, false)
    installGlobal("DetectPlayerGhoul", function() return nil end, false)
    installGlobal("TweenToFlower", function(flower) if flower and flower.CFrame then toTargetImpl(flower.CFrame) end end, false)
    installGlobal("DetectFireFlower", function() return nil end, false)
    installGlobal("DetectNameAbility", function() return false end, false)
    installGlobal("GetHightFloor", function()
        local lp = getLocalPlayer()
        return lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    end, false)
    installGlobal("IsPointInsideModel", function() return false end, false)
    installGlobal("GetHitBoxTouch", function() return nil end, false)
    installGlobal("checkTorch", function() return false end, false)
    installGlobal("IsMisisngLegHaki", function() return false end, false)
    installGlobal("TouchPadHaki", NoopFunc, false)
    installGlobal("DetectRequestSoulGuitar", function() return {}, nil, nil end, false)
    installGlobal("TourchGood5", function() return nil end, false)
    installGlobal("TourchEvil5", function() return nil end, false)
    installGlobal("QuestGood3", NoopFunc, false)
    installGlobal("QuestGood4", NoopFunc, false)
    installGlobal("Questgood5", NoopFunc, false)
    installGlobal("QuestEvil3", NoopFunc, false)
    installGlobal("QuestEvil4", NoopFunc, false)
    installGlobal("QuestEvil5", NoopFunc, false)
    installGlobal("NearSlotRaid", function() return false end, false)
    installGlobal("doorsaber", function() return false end, false)
    installGlobal("doortourch", function() return nil end, false)
    installGlobal("doorcup", function() return false end, false)
    installGlobal("SafeLoad", function(_k, defaultTbl, fn)
        local ok, r = pcall(fn)
        return ok and r or defaultTbl
    end, false)
    installGlobal("SafeMultiSelect", function(key)
        local t = Settings and Settings[key]
        return type(t) == "table" and t or {}
    end, false)
    installGlobal("PressCardButton", function(btn)
        if btn and type(firesignal) == "function" then
            pcall(firesignal, btn.Activated)
        elseif btn and type(getconnections) == "function" then
            pcall(function()
                for _, c in ipairs(getconnections(btn.MouseButton1Click)) do c:Fire() end
            end)
        end
    end, false)
    installGlobal("HopToRandomServer", function()
        if TeleportService and game then
            pcall(function() TeleportService:Teleport(game.PlaceId, getLocalPlayer()) end)
        end
    end, false)
    installGlobal("HopServerLess", Env.HopToRandomServer, false)
    installGlobal("HopLessAll", Env.HopToRandomServer, false)
    installGlobal("SpecialHop", Env.HopToRandomServer, false)

    -- Prehistoric / Sea / Trial helper defaults so functions never index nil
    installGlobal("DetectGolem", function() return detectMobImpl("Lava Golem") end, false)
    installGlobal("DetectLava", function()
        local map = workspace and workspace:FindFirstChild("Map")
        local pre = map and map:FindFirstChild("PrehistoricIsland")
        return pre and pre:FindFirstChild("Lava") or nil
    end, false)
    installGlobal("DeleteLava", NoopFunc, false)
    installGlobal("DetectRockVolcano", NoopFunc, false)
    installGlobal("RockGlowing", DefaultTrueFunc, false)
    installGlobal("CheckPosnearRock", DefaultTrueFunc, false)
    installGlobal("AutoUseSkillFixLava", function() autoAllSkillImpl("Melee") end, false)
    installGlobal("KillRaidEnemy", function()
        local m = detectMobImpl({})
        if m and m:FindFirstChildOfClass("Humanoid") then
            m:FindFirstChildOfClass("Humanoid").Health = 0
        end
    end, false)
    installGlobal("DetectMobRaid", function() return detectMobImpl({}) end, false)
    installGlobal("SpamGunDragonStorm", function(t) clickM1Impl(t) end, false)
    installGlobal("SpamGunSkullGuitar", function(t) clickM1Impl(t) end, false)
    installGlobal("UseSkillGun", function() autoAllSkillImpl("Gun") end, false)
    installGlobal("AutoUseSkillSeabeast", function() autoAllSkillImpl(Settings and Settings["Select Weapon"]) end, false)
    installGlobal("DistanceFindLeviathan", function()
        local b = checkBoatImpl(false)
        return b and b.WorldPivot and b.WorldPivot.Position.Magnitude or 0
    end, false)
    installGlobal("getHighestPoint", function() return nil end, false)
    installGlobal("DecectPartRoughSea", function() return false end, false)
    installGlobal("TeleportSeaEvents", function(target)
        if typeof(target) == "Instance" then toTargetImpl(target.CFrame) end
    end, false)
    installGlobal("DetectSeaEvents", function() return nil end, false)
    installGlobal("DetectSeaEventDodge", DefaultTrueFunc, false)
    installGlobal("DetectSeabeast", function() return nil end, false)
    installGlobal("SelectedZoneCFrame", function() return CFrame.new(-24000, 10, 0) end, false)
    installGlobal("DetectEmberTemplate", function() return nil end, false)
    installGlobal("DetectTree", function() return nil end, false)
    installGlobal("DetectMobCDK", function() return detectMobImpl({}) end, false)
    installGlobal("CDKGoodQuestKeep", NoopFunc, false)
    installGlobal("CDKSwapSword", NoopFunc, false)
    installGlobal("CheckMasterSword", function() return true end, false)
    installGlobal("CheckRace", function()
        local lp = getLocalPlayer()
        local ok, r = pcall(function() return lp.Data.Race.Value end)
        return ok and r or ""
    end, false)
    installGlobal("CheckSafezone", DefaultTrueFunc, false)
    installGlobal("CheckPlayercantAttack", DefaultTrueFunc, false)
    installGlobal("ObservationActive", DefaultTrueFunc, false)
    installGlobal("CheckFruitplr", DefaultTrueFunc, false)
    installGlobal("TakeFruitInventory", DefaultTrueFunc, false)
    installGlobal("DetectkeyCyborg", DefaultTrueFunc, false)
    installGlobal("CFrameQuest", NoopFunc, false)
    installGlobal("SetLevelFarmStep", NoopFunc, false)
    installGlobal("getBlueGear", function() return nil end, false)
    installGlobal("CollectBlueGear", NoopFunc, false)
    installGlobal("WebhookFindVolcano", NoopFunc, false)
    installGlobal("WebhookFindLeviathan", NoopFunc, false)
    installGlobal("StatusCheckLeviathan", NoopFunc, false)
    installGlobal("checkplatebarito", function() return nil end, false)
    installGlobal("AutoQuestBarito", NoopFunc, false)
    installGlobal("DetectQuestRainBowHaki", function() return nil end, false)
    installGlobal("GetHomeReadyPosition", function() return nil end, false)
    installGlobal("DetectNpcOni", function() return nil end, false)
    installGlobal("DetectEliteHunter", function() return nil end, false)
    installGlobal("SummonPending", DefaultTrueFunc, false)
    installGlobal("DetectPositionVolcano", function() return nil end, false)
    installGlobal("CheckAcientOneDracoStatus", function() return "" end, false)
    installGlobal("GetOtherPlayerRaces", function() return {} end, false)
    installGlobal("CheckMultiAccount", function() return {} end, false)
    installGlobal("CheckGoTrain", DefaultTrueFunc, false)
    installGlobal("TrialHuman", function() return detectMobImpl({}) end, false)
    installGlobal("TrialGhoul", function() return detectMobImpl({}) end, false)
    installGlobal("GetSeaBeastTrial", function() return nil end, false)
    installGlobal("TeleportSeabeast2", NoopFunc, false)
    installGlobal("RaceFightThreat", NoopFunc, false)
    installGlobal("RaceIgnoreShip", DefaultTrueFunc, false)
    installGlobal("RaceAvoidShip", DefaultTrueFunc, false)
    installGlobal("DetectRaceShip", function() return nil end, false)
    installGlobal("DetectRaceThreat", function() return nil end, false)
    installGlobal("StrengthPart", function() return nil end, false)
    installGlobal("CountZombie", function() return 0 end, false)
    installGlobal("DetectHighHealthMob", function() return detectMobImpl({}) end, false)
    installGlobal("DetectMobHell", function() return detectMobImpl({}) end, false)
    installGlobal("DetectButtons", function() return nil end, false)
    installGlobal("DetectSlotRaid", function() return nil end, false)
    installGlobal("DetectMultiStartRaid", DefaultTrueFunc, false)
    installGlobal("BuyChipLaw", NoopFunc, false)
    installGlobal("BuyBoatAndTeleBoat", NoopFunc, false)
    installGlobal("BuyGearDracoV4", NoopFunc, false)
    installGlobal("CheckModelTrialDraco", DefaultTrueFunc, false)
    installGlobal("GetRelicChuaDat", function() return nil end, false)
    installGlobal("GetRelicChuanbiDat", function() return nil end, false)
    installGlobal("UpgradeInvoke", NoopFunc, false)
    installGlobal("DetectNameWpUpgrade", nameWeaponImpl, false)
    installGlobal("DetectItemUpgrade", function() return nil end, false)
    installGlobal("DetectMaterialsUpgrade", function() return nil end, false)
    installGlobal("GetWeaponRarity", function() return 0 end, false)
    installGlobal("getbackpack", function()
        local lp = getLocalPlayer()
        local bp = lp and lp:FindFirstChild("Backpack")
        return bp and #bp:GetChildren() or 0
    end, false)
    installGlobal("CelestialDomainController", { LoadMap = NoopFunc }, false)
    installGlobal("TeleToTempleOfTime", function() return false end, false)
    installGlobal("FruitDropBusy", false, false)
    installGlobal("ReadyToDodge", false, false)

    Runtime._upvalState = {
        AimTarget = AimTargetProxy,
        StyleFlags = fightingStyleFlags or {},
        MenuOptions = menuOptions or {},
        MenuDefaults = DefaultPassMap,
    }
end

function Runtime.patchAllUpvalues(hub, menuOptions, fightingStyleFlags)
    if type(hub) ~= "table" then
        return false
    end
    local getUpvalFn = (type(debug) == "table" and type(debug.getupvalue) == "function" and debug.getupvalue)
        or (type(getupvalue) == "function" and getupvalue)
        or nil
    if not getUpvalFn then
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

    local lp = getLocalPlayer() or { Name = "" }
    local AimTarget = setmetatable({}, { __index = function() return CFrame.new(0, 0, 0) end })
    local SaberTimers = { LastSaberWaterTouch = 0, LastSaberRelicTouch = 0 }
    local ThreatState = {}
    local DropThresholds = { FruitMinValue = 0, ItemMinRarity = 0 }
    local EmptyFn = function() end
    local RegionNullFn = function() return nil end
    local MobArray = {}
    local DefaultPassMap = setmetatable({}, { __index = function() return 0 end })
    local YLookup = setmetatable({}, { __index = function() return CFrame.new(0, 0, 0) end })
    local BoatTweenUpv8 = { [5] = "k", [6] = { k = 0 } }

    local npcScanner = {
        GetNearestNPC = function(_, _pos, _r) return { lp and lp.Character or { Position = Vector3.new(0, 0, 0) } } end,
        GetDistance = function(_, inst)
            local hrp = inst and inst:FindFirstChild("HumanoidRootPart")
            if hrp then return hrp.Position end
            return inst and inst.Position or Vector3.new(0, 0, 0)
        end,
    }

    upvalTable[56] = { [1] = selectQuestForLevel, [3] = function() return getQuestTextImpl() ~= "" end, [4] = TweenStateImpl }
    upvalTable[66] = { [1] = lp }
    upvalTable[67] = { [1] = fightingStyleFlags or {} }
    upvalTable[73] = { [1] = { Caught = true, Quest = true } }
    upvalTable[90] = { [2] = TweenStateImpl, [3] = EmptyFn }
    upvalTable[104] = { [1] = function(inst) return inst end }
    upvalTable[113] = { [2] = TweenStateImpl, [5] = EmptyFn, [6] = RegionNullFn, [7] = RegionNullFn, [8] = {} }
    upvalTable[114] = { [1] = "", [2] = HttpService or { UrlEncode = function(_, s) return s end } }
    upvalTable[484] = { [1] = npcScanner }
    upvalTable[577] = { [2] = MobArray }
    upvalTable[601] = { [1] = function()
        local lp2 = getLocalPlayer()
        local char = lp2 and lp2.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then clearFloatForce(hrp) end
    end }
    upvalTable[1251] = { [1] = lp }
    upvalTable[1719] = { [3] = function() return nil end, [5] = ThreatState }
    upvalTable[3407] = { [1] = EmptyFn }
    upvalTable[3596] = { [2] = function(boat, targetPos)
        if boat and targetPos then
            local seat = boat:FindFirstChild("VehicleSeat") or boat.PrimaryPart
            if seat then
                local cf = typeof(targetPos) == "CFrame" and targetPos or CFrame.new(targetPos)
                seat.CFrame = cf
            end
        end
    end }
    upvalTable[4256] = { [2] = SaberTimers }
    upvalTable[4581] = { [2] = {} }
    upvalTable[5040] = { [1] = EmptyFn }
    upvalTable[5205] = {
        [1] = {}, [2] = 15,
        [4] = function(v)
            Env.noclip = v and true or false
            local lp2 = getLocalPlayer()
            local char = lp2 and lp2.Character
            if char then
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = not v end
                end
            end
        end,
        [5] = function() return checkBoatImpl(false) end,
        [6] = function() return false end,
        [8] = BoatTweenUpv8, [9] = 1, [10] = 150, [11] = 0.5,
    }
    upvalTable[5218] = { [2] = function(boat, targetCF, speed)
        if boat and typeof(targetCF) == "CFrame" then
            local seat = boat:FindFirstChild("VehicleSeat") or boat.PrimaryPart
            if seat then
                local ok, tw = pcall(function()
                    return TweenService and TweenService:Create(seat, TweenInfo.new(0.1, Enum.EasingStyle.Linear), { CFrame = targetCF })
                end)
                if ok and tw then tw:Play() else seat.CFrame = targetCF end
            end
        end
    end }
    upvalTable[5588] = { [1] = function()
        local cf = getCommF()
        if not cf then return {} end
        local ok, r = pcall(function() return cf:InvokeServer("getInventoryWeapons") end)
        return ok and type(r) == "table" and r or {}
    end }
    upvalTable[7457] = { [1] = {}, [2] = function() return 0 end, [3] = function(boat, targetCF)
        if boat and typeof(targetCF) == "CFrame" then
            local seat = boat:FindFirstChild("VehicleSeat") or boat.PrimaryPart
            if seat then seat.CFrame = targetCF end
        end
    end }
    upvalTable[7725] = { [4] = {}, [5] = {} }
    upvalTable[7988] = { [1] = (menuOptions and menuOptions["Auto Turn On V4"]), [4] = AimTarget, [7] = YLookup, [8] = MobArray }
    upvalTable[8098] = { [1] = getCachedInventory, [2] = function(s) return s end, [3] = DropThresholds }
    upvalTable[8973] = { [1] = lp }
    upvalTable[9128] = { [1] = {} }
    upvalTable[10080] = { [1] = DEFAULT_BOSSES }
    upvalTable[10961] = { [3] = AimTarget, [6] = YLookup }
    upvalTable[11019] = { [3] = Vector3.new(0, 0, 0), [4] = 100 }
    upvalTable[11814] = { [3] = AimTarget }
    upvalTable[11946] = { [2] = AimTarget }
    upvalTable[12362] = { [1] = {}, [2] = function() return 0 end, [3] = function(boat, targetCF)
        if boat and typeof(targetCF) == "CFrame" then
            local seat = boat:FindFirstChild("VehicleSeat") or boat.PrimaryPart
            if seat then seat.CFrame = targetCF end
        end
    end }
    upvalTable[12460] = { [2] = { TouchPortalPart = function(hrp, part) if hrp and part then hrp.CFrame = part.CFrame end end } }
    upvalTable[12523] = { [1] = {} }
    upvalTable[13384] = { [4] = YLookup, [5] = AimTarget }
    upvalTable[13711] = { [1] = lp }
    upvalTable[16110] = { [1] = lp }

    return true
end

-- Exposed so external harnesses can teleport without duplicating the anti-revert logic.
Runtime.hardTeleport = hardTeleportImpl

function Runtime.Unload()
    if noclipConn then
        pcall(function() noclipConn:Disconnect() end)
        noclipConn = nil
    end
    cancelCurrentTweenImpl()
end

-- Override movement helper after `bf_main.reconstructed.lua` runs so `toTarget` uses reliable TweenService.
function Runtime.bindHub(hub, menuOptions, fightingStyleFlags)
    Runtime.installGlobals(menuOptions, fightingStyleFlags)
    Runtime.patchAllUpvalues(hub, menuOptions, fightingStyleFlags)
    if type(hub) == "table" and type(hub.Movement_Noclip) == "table" then
        Env.toTarget = toTargetImpl
        _G.toTarget = toTargetImpl
    end
end

return Runtime
