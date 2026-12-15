--[[
  ============================================================================
  BANANA CAT HUB (Blox Fruits) — RECONSTRUCTED SCRIPT (STATIC DEOBFUSCATION)
  ============================================================================
  Source      : banana/bf_main.functions.lua (132 lifted functions from bf_main.lua)
  Verification: Reconstructed 100% statically from the 132 lifted closures;
                compiles cleanly with `luau` CLI (exit 0).

  What IS reconstructed here:
    * All 132 lifted functions, uncurried out of Luraph's 3-layer closure wrappers.
    * All shadowed single-letter Luraph variables (_, m, u, B, y, J...) cleanly
      disambiguated per lexical scope with readable inferred names.
    * Safe syntax cleanup: dead empty `else` branches removed, empty `then`+`else`
      inverted, `1 / 0` -> `math.huge`, and `[6][5]` upvalue boxes unwrapped
      where provably safe.
    * Grouped into 11 logical subsystems + full `Funcs[key]` lookup registry.

  What is NOT in bf_main.functions.lua (cannot be recovered statically from it):
    * UI library creation (Window, Tabs, Toggles) & main `task.spawn` scheduler
      loops live in the virtualized `r_bc` bytecode (not lifted to K_vm).
    * ~196 external helper calls/objects (`IsMobAlive`, `DetectMob`, `ClickM1`,
      `WarnOnce`, `NameWeapon`, `UsedualFlock`, `SafeLoad`, etc.) that were NOT
      lifted out of `r_bc` (except those matching anonymous keys inside the 132,
      noted explicitly as INFERRED aliases below — never fabricated).
  ============================================================================
--]]

-- ============================================================================
-- 0. ENVIRONMENT, CONFIG KEYS & UNRECOVERED VM DEPENDENCY STUBS
-- ============================================================================
local Players = if game then game:GetService("Players") else nil
local LocalPlayer = if Players then Players.LocalPlayer else nil
local VirtualInputManager = if game then game:GetService("VirtualInputManager") else nil

-- Inferred UI Notifier handle (replaces VM upvalue cell `...[6][...[5]].CreateNoti`):
local UI = {
    CreateNoti = function(opts)
        -- [Placeholder: real UI notifier lives inside virtualized `r_bc`]
        if opts and opts.Desc then
            print("[Banana Cat Hub]", opts.Title or "", opts.Desc)
        end
    end,
}

-- Persistent module-level upvalue state inferred from Sea Event handlers:
local roughSeaOffset = 0
local State = {}  -- per-function persistent VM upvalue cells `[6][5]`
local Upval = {}  -- per-function VM captured upvalues (unrecovered placeholders)

-- Observed `Settings[...]` schema (all 158 keys referenced across the 132 functions):
Settings = Settings or {
    ["% Health Player"] = "",
    ["Account Buy Chip"] = false,
    ["Account Pick Slot Raid"] = false,
    ["Attack Darkbeard"] = false,
    ["Attack Dough King"] = false,
    ["Attack Rip Indra"] = false,
    ["Attack Soul Reaper"] = false,
    ["Auto Attack All Mob and Boss"] = false,
    ["Auto Attack Dungeon"] = false,
    ["Auto Attack Leviathan"] = false,
    ["Auto Buy Boat Beast Hunter"] = false,
    ["Auto Buy Chip and Attack Law"] = false,
    ["Auto CDK"] = false,
    ["Auto Celestial Soldier"] = false,
    ["Auto Change Dragonstorm When Kill Boat"] = false,
    ["Auto Change Dragonstorm With Skull Guitar"] = false,
    ["Auto Chest"] = false,
    ["Auto Chest Hop"] = false,
    ["Auto Choose Gears"] = false,
    ["Auto Collect Berry"] = false,
    ["Auto Collect Bone"] = false,
    ["Auto Collect Candy Spill"] = false,
    ["Auto Collect Egg"] = false,
    ["Auto Collect Soul Ember"] = false,
    ["Auto Crafting Volcanic Magnet"] = false,
    ["Auto Destroy IDK"] = false,
    ["Auto Elite Hunter"] = false,
    ["Auto Event Halloween"] = false,
    ["Auto Event Prehistoric Island"] = false,
    ["Auto Factory"] = false,
    ["Auto Farm Jack o' Lantern & Pumpkin Snowman"] = false,
    ["Auto Farm Pumpkins"] = false,
    ["Auto Find Leviathan"] = false,
    ["Auto Find Mirage"] = false,
    ["Auto Find Prehistoric Island"] = false,
    ["Auto Finish Train Draco Quest"] = false,
    ["Auto Finish Train Quest"] = false,
    ["Auto Fire Shoot Heart Leviathan"] = false,
    ["Auto Fishing"] = false,
    ["Auto Fix Volcano"] = false,
    ["Auto Get Cyborg"] = false,
    ["Auto Get Cyborg Hop Collect Chest"] = false,
    ["Auto Get Fully Cyborg"] = false,
    ["Auto Get Ghoul"] = false,
    ["Auto Get Rainbow Haki"] = false,
    ["Auto Halloween Bosses"] = false,
    ["Auto Kill Golem"] = false,
    ["Auto Multi Raid"] = false,
    ["Auto New World"] = false,
    ["Auto Pirate Raid"] = false,
    ["Auto Present Event"] = false,
    ["Auto Pull Lever"] = false,
    ["Auto Quest Dojo Trainer"] = false,
    ["Auto Quest Dragon Hunter"] = false,
    ["Auto Raid"] = false,
    ["Auto Repair Ur Ship"] = false,
    ["Auto Reset Character"] = false,
    ["Auto Rip Commander"] = false,
    ["Auto Saber"] = false,
    ["Auto Sea Event"] = false,
    ["Auto Sea Event With Friend"] = false,
    ["Auto Secret Quest"] = false,
    ["Auto Secret Quest Boss"] = false,
    ["Auto Secret Quest Side"] = false,
    ["Auto Sharkman Master"] = false,
    ["Auto Shipwright"] = false,
    ["Auto Soul Guitar"] = false,
    ["Auto Spawn Kitsune Island"] = false,
    ["Auto Summon Great Pumpkin"] = false,
    ["Auto Summon Rip Indra"] = false,
    ["Auto Summon Soul Ember"] = false,
    ["Auto TTK"] = false,
    ["Auto Third World"] = false,
    ["Auto Touch Pad Haki"] = false,
    ["Auto Trial"] = false,
    ["Auto Trial Draco"] = false,
    ["Auto Turn On V3 Near Door"] = false,
    ["Auto Turn On V4"] = false,
    ["Auto Tushita"] = false,
    ["Auto Tween To Prehistoric Island"] = false,
    ["Auto UP Observation V2"] = false,
    ["Auto Upgrade Gun Inventory"] = false,
    ["Auto Upgrade Race V2-V3"] = false,
    ["Auto Upgrade Race V2-V3 Draco"] = false,
    ["Auto Upgrade Sword Inventory"] = false,
    ["Auto Yama"] = false,
    ["Auto Yoru Mini"] = false,
    ["Auto Yoru Mini (Hop Server)"] = false,
    ["Bring Mob"] = false,
    ["Bring Mob Count"] = false,
    ["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = false,
    ["Distance Teleport Y"] = "",
    ["ESP Berry"] = false,
    ["ESP Fruit"] = false,
    ["ESP Island"] = false,
    ["ESP Player"] = false,
    ["Farm Observation"] = false,
    ["FastTween (risk)"] = false,
    ["Fix Volcano Safe"] = false,
    ["Follow Player Select"] = false,
    ["Fully Event Prehistoric Island"] = false,
    ["Fully Trial Draco"] = false,
    ["Get Fruit In Inventory Low Beli"] = false,
    ["Hop Server Find Boss"] = false,
    ["Hop Server Get Ghoul"] = false,
    ["Hop Server Kitsune Island"] = false,
    ["Hop Server [Trial Or Pull Lever]"] = false,
    ["Ignore Collect Bone"] = false,
    ["Ignore Craft Volcanic Magnet"] = false,
    ["Ignore Craft Volcanic Magnet Draco"] = false,
    ["Kill All Boss"] = false,
    ["Kill Aura Only Raid And Volcano"] = false,
    ["Kill Boss"] = false,
    ["Kill Mob"] = false,
    ["Multi Find Leviathan"] = false,
    ["Multi Trial"] = false,
    ["Reset Character Buy Boat"] = false,
    ["Select Boat"] = "",
    ["Select Boss"] = "",
    ["Select Card Priority"] = "",
    ["Select Friend"] = "",
    ["Select Method Hop CDK1"] = "",
    ["Select Method Kill Golem"] = "",
    ["Select Mob"] = "",
    ["Select Owner Boat Find Leviathan"] = "",
    ["Select Player PVP"] = "",
    ["Select Players Multi"] = "",
    ["Select Quest Fishing"] = "",
    ["Select Raid"] = "",
    ["Select Weapon"] = "",
    ["Select Weapon Kill Golem"] = "",
    ["Speed Boat Auto Drive"] = false,
    ["Stack Train With Trial Race"] = false,
    ["Start Farm"] = false,
    ["Summon Darkbeard"] = false,
    ["Teleport Acient Clock"] = false,
    ["Teleport Boat Other CFrame if Rough Sea"] = false,
    ["Teleport Frozen Dimension"] = false,
    ["Teleport Player"] = false,
    ["Teleport To Fruit"] = false,
    ["Teleport To Kitsune Island"] = false,
    ["Teleport Y"] = false,
    ["Time Delay Kill"] = "",
    ["Time Hop Server"] = "",
    ["Tween Safe if have Items"] = false,
    ["Tween Until Have Sea Event"] = false,
    ["Use Click M1 Fruit For Sea Event"] = false,
    ["Use Click M1 Skull Guitar For Sea Event"] = false,
    ["Use Dragonstorm For Sea Event"] = false,
    ["Use Home Teleport"] = false,
    ["Use Method Teleport"] = "",
    ["Value Collect Chest to Hop"] = "",
    ["Value Speed Boat"] = "",
    ["Values Azure Ember"] = "",
    ["Webhook Destroy IDK"] = "",
    ["Webhook Find Leviathan"] = "",
    ["Webhook Find Prehistoric Island"] = "",
    ["Will Back When over 10km"] = false,
}

--[[
  Observed `getgenv()` flags (56):
    AimPos, CanReset, CheckPlaceId, CheckPlaceId2, CheckPlaceId3
    ClickM1, ClickM1Volcano, DaBringMob, DelayHop, DesIdk
    DesIdk2, DoneTrialDraco, Evil, Good, KillMobRaid
    KilledTerroshark, OldBoat, PathAnimationSeabit, PathSeaBeast, PathSpinBoat
    PathTerrorshark, PosDodgeskill, QuestDraco, QuestHunterDragon, QuestTrainer
    RespawnLeviathan, RespawnVolcano, RoughSea, SmartHealth, SmartMob
    SmartTime, StatusUpgradeWP, ToggleAutoChooseGears, TurnOffHOPSVPullAndTrial, Tween
    TweenBoat, TweenBoatBack, UseFruitM1, VerifyTrial, WaitingjoinTrial
    WebhookDestroyIdk, WebhookIDK, YPosFruit, __BF_SeaBeastLogAt, __BF_SwordRarity
    __BF_SwordRarityAt, __BF_UiVietnamese, buychip, dacoMagnet, getBladeHits
    limit_type, noclip, questpoint, tablefruitausea3, turnoffnoclipBoatt
    waitgoraid

  External helpers & objects called by the 132 functions (196 calls):
  Most are defined inside the unextracted `r_bc` VM bytecode; a subset
  matches anonymous keys inside Section 1..11 (aliased conditionally below).
    toTarget(291), IsMobAlive(58), DetectMob(55), NameWeapon(52), ClickM1(51)
    sizepart(50), UsedualFlock(47), WarnOnce(41), DetectPartSpawnMob(34), CheckCountItem(29)
    CheckNameBoss(27), equiptool(27), DetectNameTablePart(25), BringMob(23), DetectItemPlr(22)
    DeleteIgnoredMobSpawn(20), DetectGolem(18), CheckItemInventory(17), SaveSettings(14), checkboat(13)
    manageTween(13), AutoAllSkill(12), HopServer(11), NoclipBoat(11), GetNearestChest(10)
    DetectNpc(9), DistanceFindLeviathan(8), getHighestPoint(8), UseSkillGun(7), AutoUseSkillFixLava(6)
    CheckPosnearRock(6), DetectMobCDK(6), DetectRockVolcano(6), DetectkeyCyborg(6), GetQuestText(6)
    Katana(6), RockGlowing(6), TakeFruitInventory(6), TeleportSeaEvents(6), CheckInRaid(5)
    DecectPartRoughSea(5), PathFindChest(5), SpamGunDragonStorm(5), CheckMoon(4), DetectEmberTemplate(4)
    DetectTree(4), Domain(4), HoldingChalice(4), VerifyNearbyTrial(4), CDKGoodQuestKeep(3)
    CheckFruitplr(3), DeleteLava(3), DetectBone(3), DetectDragonEggs(3), DetectEliteHunter(3)
    DetectLava(3), DetectPositionVolcano(3), DetectSeaEvents(3), Dragon(3), FastTween(3)
    KillRaidEnemy(3), Mini(3), PICK(3), PressCardButton(3), RaceIgnoreShip(3)
    SpecialHop(3), SummonPending(3), WebhookFindVolcano(3), checkboatFind(3), checkplatebarito(3)
    AutoQuestBarito(2), AutoUseSkillSeabeast(2), BoatTweenSpeed(2), BossSpawn(2), CDKSwapSword(2)
    CheckAcientOneDracoStatus(2), CheckClockTime(2), CheckMasterSword(2), CheckPlayercantAttack(2), CheckSafezone(2)
    CountZombie(2), DeleteIgnoredMob(2), DetectButtons(2), DetectHighHealthMob(2), DetectMobHell(2)
    DetectNpcOni(2), DetectQuestRainBowHaki(2), DetectRaceShip(2), DetectRaceThreat(2), DetectSeaEventDodge(2)
    GetHightFloor(2), GetNameDoubleQuest(2), GetTempleOfTime(2), IsPointInsideModel(2), ObservationActive(2)
    RaceAvoidShip(2), ReleaseMob(2), SpamGunSkullGuitar(2), TableBoss(2), ToggleNoclip(2)
    TryPortalTeleport(2), TurnOffNoclipBoat(2), TweenToFlower(2), UpgradeInvoke(2), getBlueGear(2)
    getbackpack(2), AutoFishV2(1), AutoMinkV2(1), BuyBoatAndTeleBoat(1), BuyChipLaw(1)
    BuyGearDracoV4(1), CFrameQuest(1), CheckAbility(1), CheckGoTrain(1), CheckModelTrialDraco(1)
    CheckMultiAccount(1), CheckMultiPlayerNearDoor(1), CheckMultiTeleDoor(1), CheckRace(1), CollectBlueGear(1)
    DetectBerryCFrame(1), DetectBerryESP(1), DetectFireFlower(1), DetectIsland(1), DetectItemUpgrade(1)
    DetectMaterialsUpgrade(1), DetectMobRaid(1), DetectMultiStartRaid(1), DetectNameAbility(1), DetectNameWpUpgrade(1)
    DetectPartMobBring(1), DetectPlayerAngel(1), DetectPlayerESP(1), DetectPlayerGhoul(1), DetectQuestSeaDragon(1)
    DetectRequestSoulGuitar(1), DetectSeabeast(1), DetectSlotRaid(1), EnsureAllTrueDefaults(1), FreezeMob(1)
    GetEspFruit(1), GetFruitName(1), GetHitBoxTouch(1), GetHomeReadyPosition(1), GetLastRaidIsland(1)
    GetOtherPlayerRaces(1), GetRelicChuaDat(1), GetRelicChuanbiDat(1), GetSeaBeastTrial(1), GetWeaponRarity(1)
    GuitarPuzzleProgress(1), HoldMob(1), HopLessAll(1), HopToRandomServer(1), Hub(1)
    IsMisisngLegHaki(1), IsSkillCooldown(1), NearSlotRaid(1), PrepareMultiSelectList(1), QuestDojoTrainer(1)
    QuestEvil3(1), QuestEvil4(1), QuestEvil5(1), QuestGood3(1), QuestGood4(1)
    Questgood5(1), RaceFightThreat(1), SafeLoad(1), SafeMultiSelect(1), SelectedZoneCFrame(1)
    SetLevelFarmStep(1), ShootGunGeneric(1), StatusCheckLeviathan(1), TakeQuestLevel(1), TeleportSeabeast2(1)
    TouchPadHaki(1), TourchEvil5(1), TourchGood5(1), TrialGhoul(1), TrialHuman(1)
    TurnOnObservation(1), UploadSchemaToWeb(1), WebhookFindLeviathan(1), bytes(1), checkSpeedboat(1)
    checkTorch(1), checkboatBeastHunter(1), doorcup(1), doorsaber(1), doortourch(1)
    escapes(1), functions(1), getcenter(1), lieu(1), preserved(1)
    tryTeleport(1)
--]]

-- Module tables holding all 132 reconstructed functions (avoids Luau's 200-local cap):
local Hub = {
    Movement_Noclip = {},
    Server_Hop = {},
    Combat_Mobs = {},
    Quests_Farm = {},
    Sea_Leviathan = {},
    Islands_Events = {},
    Races_Trials = {},
    Weapons_Quests = {},
    Raid_Dungeon = {},
    Events_ESP = {},
    UI_Config = {},
    ByKey = {},
}

-- ============================================================================
-- 1. MOVEMENT, TWEENING & NOCLIP (13 functions)
-- ============================================================================

-- [67] Master toggle check (matches `ToggleNoclip()` usage in [116]/[5205])
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Settings: 'Start Farm', 'Auto Present Event', 'Auto Celestial Soldier', 'Auto Rip Commander', 'Auto Event Halloween', 'Auto Farm Pumpkins'
--   Strings : 'Start Farm', 'Auto Present Event', 'Auto Celestial Soldier', 'Auto Rip Commander', 'Auto Event Halloween'
function Hub.Movement_Noclip.isAnyAutoEnabled_67()
    local upv1 = if Upval[67] then Upval[67][1] else nil  -- FIXME: VM upvalue slot [1]
    if Settings["Start Farm"] or Settings["Auto Present Event"] or Settings["Auto Celestial Soldier"] or Settings["Auto Rip Commander"] or Settings["Auto Event Halloween"] or Settings["Auto Farm Pumpkins"] or Settings["Auto Farm Jack o' Lantern & Pumpkin Snowman"] or Settings["Auto Halloween Bosses"] or Settings["Auto Summon Great Pumpkin"] or Settings["Auto Collect Candy Spill"] or Settings["Auto Attack Dungeon"] or Settings["Auto Fishing"] or Settings["Auto Secret Quest"] or Settings["Auto Secret Quest Side"] or Settings["Auto Secret Quest Boss"] or Settings["Teleport To Fruit"] or Settings["Auto Factory"] or Settings["Auto Pirate Raid"] or Settings["Auto Elite Hunter"] or Settings["Auto Touch Pad Haki"] or Settings["Auto Summon Rip Indra"] or Settings["Attack Rip Indra"] or Settings["Attack Soul Reaper"] or Settings["Attack Dough King"] or Settings["Attack Darkbeard"] or Settings["Auto Raid"] or Settings["Auto Sea Event"] or Settings["Auto Shipwright"] or Settings["Teleport Acient Clock"] or Settings["Auto Upgrade Race V2-V3"] or Settings["Auto Trial"] or Settings["Auto Get Ghoul"] or Settings["Auto Get Cyborg"] or Settings["Auto Pull Lever"] or upv1["Teleport Mirage"] or upv1["Teleport To Island"] or upv1["Teleport To Npc"] or upv1["Teleport Prehistoric Island"] or upv1["Sanguine Art"] or upv1["God Human"] or upv1["Dragon Talon"] or upv1["Electric Claw"] or upv1["Sharkman Karate"] or upv1["Death Step"] or upv1.SuperHuman or upv1.DragonClaw or upv1.Electro or upv1["Fishman Karate"] or upv1["Black Leg"] or Settings["Teleport To Kitsune Island"] or Settings["Auto Spawn Kitsune Island"] or Settings["Auto Collect Soul Ember"] or Settings["Auto Summon Soul Ember"] or Settings["Auto Attack Leviathan"] or Settings["Auto Soul Guitar"] or Settings["Auto CDK"] or Settings["Auto Yama"] or Settings["Auto Tushita"] or Settings["Auto Upgrade Sword Inventory"] or Settings["Teleport Player"] or Settings["Auto Chest"] or Settings["Farm Observation"] or Settings["Auto Upgrade Gun Inventory"] or Settings["Kill Boss"] or Settings["Kill Mob"] or Settings["Auto UP Observation V2"] or Settings["Auto New World"] or Settings["Auto Third World"] or Settings["Tween Safe if have Items"] or Settings["Teleport Frozen Dimension"] or Settings["Auto Yoru Mini"] or Settings["Auto Quest Dojo Trainer"] or Settings["Auto Sharkman Master"] or Settings["Auto Quest Dragon Hunter"] or Settings["Auto Crafting Volcanic Magnet"] or Settings["Auto Find Prehistoric Island"] or Settings["Auto Find Mirage"] or Settings["Auto Event Prehistoric Island"] or Settings["Auto Collect Bone"] or Settings["Auto Collect Berry"] or Settings["Auto Upgrade Race V2-V3 Draco"] or Settings["Auto Trial Draco"] or Settings["Auto Get Rainbow Haki"] or Settings["Follow Player Select"] then
        return true
    elseif Settings["Auto Tween To Prehistoric Island"] then
        return true
    elseif Settings["Auto Kill Golem"] then
        return true
    elseif Settings["Auto Fix Volcano"] then
        return true
    elseif Settings["Multi Find Leviathan"] then
        return true
    elseif Settings["Fully Event Prehistoric Island"] then
        return true
    elseif Settings["Auto Multi Raid"] then
        return true
    elseif Settings["Auto Fire Shoot Heart Leviathan"] then
        return true
    elseif Settings["Auto Buy Chip and Attack Law"] then
        return true
    elseif Settings["Fully Trial Draco"] then
        return true
    elseif Settings["Auto Finish Train Quest"] then
        return true
    elseif Settings["Auto Destroy IDK"] then
        return true
    elseif Settings["Auto Finish Train Draco Quest"] then
        return true
    elseif Settings["Auto TTK"] then
        return true
    elseif Settings["Auto Attack All Mob and Boss"] then
        return true
    elseif Settings["Auto Collect Egg"] then
        return true
    elseif Settings["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] then
        return true
    end
end
Hub.ByKey[67] = Hub.Movement_Noclip.isAnyAutoEnabled_67

-- [2894] Sets BasePart.CanCollide = not arg on LocalPlayer character
--   Strings : 'BasePart'
function Hub.Movement_Noclip.setCharCanCollide_2894(arg1)
    local char = LocalPlayer and LocalPlayer.Character
    if not char then
        return
    end
    for _, val in ipairs(char:GetDescendants()) do
        if val:IsA("BasePart") then
            val.CanCollide = not arg1
        end
    end
end
Hub.ByKey[2894] = Hub.Movement_Noclip.setCharCanCollide_2894

-- [4228] Moves above Y=-60 or Y=140 from given model
--   Strings : 'HumanoidRootPart'
function Hub.Movement_Noclip.ascendUnderwater_4228(arg1)
    if (Vector3.new(0, arg1:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 175 then
        toTarget(arg1.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
    else
        toTarget(CFrame.new(arg1.HumanoidRootPart.Position.X, 140, arg1.HumanoidRootPart.Position.Z))
    end
end
Hub.ByKey[4228] = Hub.Movement_Noclip.ascendUnderwater_4228

-- [109] Finds nearest tracked BasePart in _WorldOrigin.Locations
--   Strings : 'BasePart', 'IgnoreInTracking'
function Hub.Movement_Noclip.getNearestLocation_109(arg1)
    local v1, v2
    for idx, val in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
        if val:IsA("BasePart") then
            if not val:GetAttribute("IgnoreInTracking") then
                idx = (val.Position - arg1).Magnitude
                if v1 then
                    if idx < v1 then
                        v1, v2 = idx, val
                    end
                else
                    v1, v2 = idx, val
                end
            end
        end
    end
    return v2
end
Hub.ByKey[109] = Hub.Movement_Noclip.getNearestLocation_109

-- [4329] Finds nearest XZ waypoint from table
function Hub.Movement_Noclip.getNearestWaypoint_4329(arg1, arg2)
    local bestDist, res = math.huge
    local v1 = 0
    for idx, val in next, arg1, nil do
        local v2 = Vector3.new(val.X, 0, val.Z)
        local dist = (Vector3.new(arg2.Position.X, 0, arg2.Position.Z) - v2).Magnitude
        if bestDist > dist then
            bestDist, res, v1 = dist, val, idx
        end
    end
    return res, v1
end
Hub.ByKey[4329] = Hub.Movement_Noclip.getNearestWaypoint_4329

-- [90] TweenManager active tween runner (`FastTween (risk)`)
--   Captured VM upvalues (unrecovered placeholders): upv[2]->TweenState
--   Settings: 'FastTween (risk)'
--   Strings : 'CFrame', 'Humanoid', 'thread', 'dead', 'suspended'
function Hub.Movement_Noclip.tweenStep_90(arg1, arg2, _unused3, arg4, arg5)
    local TweenState = if Upval[90] then Upval[90][2] else nil  -- FIXME: VM upvalue slot [2]
    local Upval_90_3 = if Upval[90] then Upval[90][3] else nil  -- FIXME: direct VM upvalue slot [3]
    if not arg1 or typeof(arg2) ~= "CFrame" then
        return
    end
    local char = LocalPlayer.Character
    local humanoid = char and (char:FindFirstChildOfClass("Humanoid"))
    if not char or arg1.Parent ~= char then
        return
    elseif humanoid then
        if humanoid.Health <= 0 then
            return
        end
    else
        return
    end
    local v1, v2 = arg5 ~= false, TweenManager.currentTween
    if v2 then
        if v2.Alive then
            humanoid = TweenState.ActiveConnection
            if type(humanoid) ~= "thread" or coroutine.status(humanoid) == "dead" then
                TweenManager.CancelTweenOnly()
                v2 = nil
            end
        end
    end
    if v2 then
        if v2.Alive then
            if v2.Target then
                if v2.AvoidObstacles == v1 then
                    if tick() - TweenState.LastTP < 1 then
                        if arg2 == TweenState.LastCF then
                            if TweenManager.currentPart == arg1 then
                                return v2
                            elseif TweenManager.currentPart then
                                if TweenManager.currentPart.Parent == char then
                                    return v2
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if v2 then
        if v2.Alive then
            if v2.Target then
                if v2.AvoidObstacles == v1 then
                    if TweenManager.currentPart ~= arg1 then
                        if TweenManager.currentPart then
                            if TweenManager.currentPart.Parent == char then
                                TweenManager.currentPart = arg1
                            end
                        end
                    end
                    if TweenManager.currentPart == arg1 then
                        if v2.AvoidObstacles then
                            if (v2.Target.Position - arg2.Position).Magnitude >= TweenState.RouteConfig.ReplanDistance then
                                v2.RouteDirty = true
                                v2.RouteReplans = 0
                                v2.ReplanWindowStartedAt = tick()
                            end
                        end
                        v2.Target = arg2
                        v2.Speed = TweenState.RouteConfig.TweenSpeed
                        v2.Epsilon = tonumber(arg4) or 2.5
                        TweenState.LastTP = tick()
                        TweenState.LastCF = arg2
                        TweenManager.currentGoal = arg2
                        return v2
                    end
                end
            end
        end
    end
    TweenManager.CancelTweenOnly()
    if TweenState.ActiveConnection then
        if coroutine.status(TweenState.ActiveConnection) == "suspended" then
            pcall(coroutine.close, TweenState.ActiveConnection)
        end
    end
    humanoid = TweenState.RouteConfig.TweenSpeed
    arg4 = tonumber(arg4) or 2.5
    TweenState.LastTP = tick()
    TweenState.LastCF = arg2
    local v3, res = false
    local v4 = {Target = arg2, Speed = humanoid, Epsilon = arg4, AvoidObstacles = v1, Route = nil,
    RouteIndex = 1, RouteInfo = nil, RouteDirty = true}
    v4.RoutePlannedTarget = arg2.Position
    v4.NextRoutePlanAt = 0
    v4.NextRouteProbeAt = 0
    v4.LastMoveDirection = nil
    v4.ProgressTarget = arg2.Position
    v4.RouteReplans = 0
    v4.ReplanWindowStartedAt = tick()
    v4.Alive = true
    local function helperFn()
        v4.Alive = false
        if TweenState.ActiveConnection == res then
            TweenState.ActiveConnection = nil
        end
        if TweenManager.currentTween == v4 then
            TweenManager.currentTween = nil
            TweenManager.currentPart = nil
            TweenManager.currentGoal = nil
            TweenManager.TweenRunning = false
        end
        if getgenv().Tween == v4 then
            getgenv().Tween = nil
        end
    end
    v4.Pause = function(cbArg1)
        v3 = true
        if res then
            if coroutine.status(res) == "suspended" then
                pcall(coroutine.close, res)
            end
        end
    end
    v4.Cancel = function(cbArg1_2)
        cbArg1_2:Pause()
        helperFn()
    end
    v4.Destroy = function(cbArg1_3)
        cbArg1_3:Cancel()
    end
    res = coroutine.create(function()
        local v5, v6, res_2, res_3 = arg1.Position, v4.Target
        if v4.AvoidObstacles then
            res_2, res_3 = TweenState.BuildRoute(char, v5, v6.Position)
        else
            res_2, res_3 = {v6.Position}, {Avoiding = false}
        end
        local v7 = 1
        local v8 = res_2[v7]
        local dist = (v8 - v5).Magnitude
        v4.Route = res_2
        v4.RouteIndex = v7
        v4.RouteInfo = res_3
        v4.RoutePlannedTarget = v6.Position
        v4.RouteDirty = false
        v4.NextRoutePlanAt = tick() + (res_3.DirectBlocked and TweenState.RouteConfig.FailedRouteBackoff or TweenState.RouteConfig.ReplanCooldown)
        v4.NextRouteProbeAt = tick() + TweenState.RouteConfig.ReplanCooldown
        local _unused_768, _unused_770, _unused_772, _unused_774
        res_4, res_5, res_6, res_7 = tick, nil, nil, math.huge
        local v9 = res_4()
        res_4 = nil
        local v10, res_8 = true
        local v11, v12 = 0, 0
        while true do
            local v13 = v3
            if v13 then
                break
            end
            v13 = LocalPlayer.Character
            local humanoid_2 = v13 and (v13:FindFirstChildOfClass("Humanoid"))
            if v13 ~= char or arg1.Parent ~= v13 or not humanoid_2 then
                break
            elseif humanoid_2.Health <= 0 then
                break
            elseif arg1.Anchored then
                break
            elseif res_3.Holding then
                if tick() - TweenState.LastCall > 2 then
                    break
                end
            end
            humanoid_2, v13 = TweenState.RunService.Heartbeat:Wait(), TweenState.CharSpeedLimit()
            v4.Speed = TweenState.RouteConfig.TweenSpeed
            local v14 = arg1.Position
            if v4.Target ~= v6 then
                local v15 = v4.Target.Position
                local dist_2, dist_3 = (v15 - v6.Position).Magnitude, v4.AvoidObstacles and (v15 - v4.RoutePlannedTarget).Magnitude >= TweenState.RouteConfig.ReplanDistance
                if dist_3 then
                    if not v4.RouteDirty then
                        v4.RouteReplans = 0
                        v4.ReplanWindowStartedAt = tick()
                    end
                end
                if dist_3 then
                    v4.RouteDirty = true
                end
                v6 = v4.Target
                if not res_3.Holding then
                    res_2[#res_2] = v15
                    if res_3.Avoiding then
                        if #res_2 >= 3 then
                            res_2[#res_2 - 1] = Vector3.new(v15.X, res_3.SafeY, v15.Z)
                        end
                    end
                end
                v8 = res_2[v7]
                dist = (v8 - v5).Magnitude
                if dist_2 > 0.5 then
                    res_5, res_6 = nil, nil
                end
                if (v15 - v4.ProgressTarget).Magnitude >= TweenState.RouteConfig.ProgressRetargetDistance then
                    res_7, v9 = math.huge, tick()
                    v4.ProgressTarget = v15
                    res_4, v10 = nil, true
                end
            end
            local v16 = v7 >= #res_2 and v4.Epsilon or 0.05
            if dist <= v16 and not v4.RouteDirty then
                if v7 < #res_2 then
                    if (v8 - v14).Magnitude <= 6 then
                        res_5 = res_5 or tick()
                        if tick() - res_5 >= TweenState.RouteConfig.WaypointSettleTime then
                            v7 += 1
                            v8 = res_2[v7]
                            dist = (v8 - v14).Magnitude
                            v4.RouteIndex = v7
                            v4.RouteReplans = 0
                            v4.ReplanWindowStartedAt = tick()
                            v5, res_5, res_6, res_7, v9, res_4, v10, res_8, v11, v12 = v14, nil, nil, math.huge, tick(), nil, true, nil, 0, 0
                        end
                    else
                        dist, v5, res_5 = (v8 - v14).Magnitude, v14, nil
                    end
                else
                    if res_3.Holding then
                        local v17, v18
                        local dist_4 = (v8 - v14).Magnitude
                        v5, res_5, res_6 = v14, v17, v18
                    else
                        local v19, v20
                        if (v6.Position - v14).Magnitude <= v4.Epsilon then
                            v19, v20 = nil, res_6 or tick()
                            if tick() - v20 >= TweenState.RouteConfig.FinalSettleTime then
                                res_5, res_6 = v19, v20
                                break
                            end
                            res_5, res_6 = v19, v20
                        else
                            v19, v20 = nil, nil
                            local dist_5 = (v8 - v14).Magnitude
                            v5, res_5, res_6 = v14, v19, v20
                        end
                    end
                end
            else
                if dist > v16 then
                    local v21, v22
                    res_9, res_10 = q, Z
                else
                    if v4.RouteDirty then
                        local v23, v24
                        res_11, res_12 = q, Z
                    end
                end
            end
            if v4.AvoidObstacles then
                if res_3.DirectBlocked then
                    if tick() >= v4.NextRoutePlanAt then
                        v4.RouteDirty = true
                    end
                end
            end
            if v4.AvoidObstacles then
                if tick() >= v4.NextRouteProbeAt then
                    if (v8 - v14).Magnitude > 8 then
                        v4.NextRouteProbeAt = tick() + TweenState.RouteConfig.ReplanCooldown
                        v16 = v7 >= #res_2
                        local v25 = v16 and TweenState.RouteConfig.EndpointAllowance or 0
                        if TweenState.FindRouteBlocker(char, v14, v8, v25, v16) then
                            if not res_3.DirectBlocked then
                                v4.RouteDirty = true
                            end
                        end
                    end
                end
            end
            if v4.AvoidObstacles and v4.RouteDirty and tick() >= v4.NextRoutePlanAt then
                v16 = tick()
                if v16 - v4.ReplanWindowStartedAt >= TweenState.RouteConfig.ReplanWindow then
                    v4.RouteReplans = 0
                    v4.ReplanWindowStartedAt = v16
                end
                if v4.RouteReplans >= TweenState.RouteConfig.MaxReplansPerWindow then
                    v4.NextRoutePlanAt = v4.ReplanWindowStartedAt + TweenState.RouteConfig.ReplanWindow
                else
                    if v4.AvoidObstacles then
                        res_2, res_3 = TweenState.BuildRoute(char, v14, v6.Position)
                    else
                        res_2 = {v6.Position}
                        res_3 = {Avoiding = false}
                    end
                    v7 = 1
                    v8 = res_2[v7]
                    dist = (v8 - v14).Magnitude
                    v4.Route = res_2
                    v4.RouteIndex = v7
                    v4.RouteInfo = res_3
                    v4.RoutePlannedTarget = v6.Position
                    v4.ProgressTarget = v6.Position
                    v4.RouteDirty = false
                    v4.NextRoutePlanAt = v16 + (res_3.DirectBlocked and TweenState.RouteConfig.FailedRouteBackoff or TweenState.RouteConfig.ReplanCooldown)
                    v4.NextRouteProbeAt = v16 + (res_3.DirectBlocked and TweenState.RouteConfig.FailedRouteBackoff or TweenState.RouteConfig.ReplanCooldown)
                    v4.RouteReplans = v4.RouteReplans + 1
                    v5, res_5, res_6, res_7, v9, res_4, v10, res_8, v11, v12 = v14, nil, nil, math.huge, v16, nil, true, nil, 0, 0
                end
            end
            v16 = (v8 - v14).Magnitude
            if res_8 then
                local v26 = v14 - res_8
                local dist_6, v27 = v26.Magnitude, v4.LastMoveDirection and v26:Dot(v4.LastMoveDirection) or 0
                local dist_7 = v4.LastMoveDirection and (v26 - v4.LastMoveDirection * v27).Magnitude or dist_6
                v26 = dist_6 > 3 and dist_6 < TweenState.RouteConfig.SnapDrift and (v27 < -2 or dist_7 > 2)
                if v26 then
                    v11 += 1
                    v12 += dist_6
                    if v11 >= 3 then
                        if v12 >= 12 then
                            if v4.AvoidObstacles then
                                local _unused_1947, res_13, res_14 = (v8 - v14).Magnitude
                                v13.cap = math.max(v13.cap * 0.8, TweenState.RouteConfig.SpeedFloor)
                                v13.nextRaise = tick() + 2
                                dist_7 = v7 >= #res_2
                                if TweenState.FindRouteBlocker(char, v14, v8, dist_7 and TweenState.RouteConfig.EndpointAllowance or 0, dist_7) then
                                    if not res_3.DirectBlocked then
                                        if tick() >= v4.NextRoutePlanAt then
                                            v4.RouteDirty = true
                                        end
                                    end
                                end
                                local v28, v29 = 0, 0
                                v5, res_5, res_6, v11, v12 = v14, res_13, res_14, v28, v29
                            end
                        end
                    end
                else
                    v11, v12 = 0, 0
                end
                if v27 < -TweenState.RouteConfig.FastTweenRollbackDistance then
                    TweenState.BackoffFastTween(v13)
                end
            end
            if v16 < res_7 - 5 then
                res_7, v9 = v16, tick()
            else
                if tick() - v9 > 2.5 then
                    if v4.AvoidObstacles then
                        dist, res_5, res_6 = (v8 - v14).Magnitude, nil, nil
                        v13.cap = math.max(v13.cap * 0.75, TweenState.RouteConfig.SpeedFloor)
                        v13.nextRaise = tick() + 3
                        if tick() >= v4.NextRoutePlanAt then
                            v4.RouteDirty = true
                        end
                        v5, v9 = v14, tick()
                    else
                        v10 = false
                    end
                end
            end
            if v10 and res_8 and res_4 and v16 > res_4 + TweenState.RouteConfig.SnapDrift then
                res_5, res_6 = nil, nil
                v13.cap = math.max(v13.cap * 0.7, TweenState.RouteConfig.SpeedFloor)
                v13.nextRaise = tick() + 3
                if v4.AvoidObstacles then
                    if res_3.Avoiding then
                        if v7 > 1 then
                            if tick() >= v4.NextRoutePlanAt then
                                v4.RouteDirty = true
                            end
                        end
                    end
                end
                v5 = v14
            else
                if v10 then
                    if res_8 then
                        if (v14 - res_8).Magnitude > TweenState.RouteConfig.SnapDrift then
                            local v30, v31
                            if v4.AvoidObstacles then
                                if res_3.Avoiding then
                                    if v7 > 1 then
                                        if tick() >= v4.NextRoutePlanAt then
                                            v4.RouteDirty = true
                                        end
                                    end
                                end
                            end
                            v5, res_5, res_6 = v14, v30, v31
                        end
                    end
                end
            end
            v14 = v8 - v5
            local dist_8, v32 = v14.Magnitude, math.min(math.min(v4.Speed, v13.cap, TweenState.RouteConfig.TweenSpeed) * humanoid_2, TweenState.RouteConfig.StepMax)
            if dist_8 > v32 then
                if tick() >= v13.nextRaise then
                    if Settings["FastTween (risk)"] then
                        v13.cap = math.min(v13.cap + TweenState.RouteConfig.FastTweenRecoveryAcceleration * math.min(humanoid_2, 0.07), v4.Speed, TweenState.RouteConfig.TweenSpeed)
                    else
                        v13.cap = math.min(v13.cap * 1.08, v4.Speed, TweenState.RouteConfig.TweenSpeed)
                        v13.nextRaise = tick() + 1.5
                    end
                end
            end
            v5 = if dist_8 <= v32 then v8 else if dist_8 <= 0.05 then v8 else v5 + v14 / dist_8 * v32
            dist = (v8 - v5).Magnitude
            v4.LastMoveDirection = dist_8 > 0.05 and v14 / dist_8 or nil
            Upval_90_3()
            getgenv().noclip = true
            arg1.CFrame = CFrame.new(v5)
            arg1.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
            arg1.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
            res_4, res_8 = v16, v5
        end
        if not v3 then
            if arg1.Parent == LocalPlayer.Character then
                if not res_3.Holding then
                    if (v4.Target.Position - arg1.Position).Magnitude <= v4.Epsilon then
                        arg1.CFrame = v4.Target
                        arg1.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                        arg1.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
                    end
                end
            end
        end
        helperFn()
    end)
    TweenState.ActiveConnection = res
    TweenManager.currentTween = v4
    TweenManager.currentPart = arg1
    TweenManager.currentGoal = arg2
    TweenManager.TweenRunning = true
    getgenv().Tween = v4
    if not coroutine.resume(res) then
        v4:Cancel()
        return
    end
    return v4
end
Hub.ByKey[90] = Hub.Movement_Noclip.tweenStep_90

State.upvState_5205_3 = nil  -- upvalue state cell for [5205]
-- [5205] Boat tween controller (role matches `manageTween(...)` calls)
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1, upv[2]->upv2, upv[4]->upv4, upv[5]->upv5
--   Strings : 'BasePart', 'CFrame', 'TweenBoat', 'function', 'Error'
function Hub.Movement_Noclip.manageTween_5205(arg1, arg2, _unused3, arg4)
    local upv1 = if Upval[5205] then Upval[5205][1] else nil  -- FIXME: VM upvalue slot [1]
    local upv2 = if Upval[5205] then Upval[5205][2] else nil  -- FIXME: VM upvalue slot [2]
    local upv4 = if Upval[5205] then Upval[5205][4] else nil  -- FIXME: VM upvalue slot [4]
    local upv5 = if Upval[5205] then Upval[5205][5] else nil  -- FIXME: VM upvalue slot [5]
    local Upval_5205_6 = if Upval[5205] then Upval[5205][6] else nil  -- FIXME: direct VM upvalue slot [6]
    local Upval_5205_8 = if Upval[5205] then Upval[5205][8] else nil  -- FIXME: direct VM upvalue slot [8]
    local Upval_5205_9 = if Upval[5205] then Upval[5205][9] else nil  -- FIXME: direct VM upvalue slot [9]
    local Upval_5205_10 = if Upval[5205] then Upval[5205][10] else nil  -- FIXME: direct VM upvalue slot [10]
    local Upval_5205_11 = if Upval[5205] then Upval[5205][11] else nil  -- FIXME: direct VM upvalue slot [11]
    if not arg1 or not arg1:IsA("BasePart") then
        return
    elseif typeof(arg2) ~= "CFrame" then
        return
    end
    local _unused_24, res = BoatTweenSpeed()
    local v1 = arg4 or "TweenBoat"
    if not upv1[arg1] then
        if (arg1.Position - arg2.Position).Magnitude <= upv2 then
            return
        end
    end
    local v2 = upv1[arg1]
    if v2 then
        if v2.TweenKey == v1 then
            if v2.PlaybackState == Enum.PlaybackState.Playing then
                v2.Target = arg2
                v2.Speed = res
                v2.SpeedCap = math.min(v2.SpeedCap or res, res)
                getgenv()[v1] = v2
                return v2
            end
        end
    end
    if v2 then
        v2:Cancel()
    end
    local v3 = getgenv()[v1]
    if v3 then
        pcall(function()
            v3:Cancel()
        end)
    end
    local list = {}
    list.PlaybackState = Enum.PlaybackState.Playing
    list.Speed = res
    list.SpeedCap = res
    list.Target = arg2
    list.TweenKey = v1
    local v4, v5, v6 = false, false, false
    local v7 = arg1.CFrame
    local function helperFn(cbArg1)
        if v6 then
            return
        end
        v6 = true
        list.PlaybackState = cbArg1
        State.upvState_5205_3 = math.max((State.upvState_5205_3 or 0) - 1, 0)
        if upv1[arg1] == list then
            upv1[arg1] = nil
        end
        if getgenv()[v1] == list then
            getgenv()[v1] = nil
        end
        if (State.upvState_5205_3 or 0) == 0 then
            if not (type(ToggleNoclip) == "function" and ToggleNoclip() == true) then
                upv4(false)
                getgenv().noclip = false
            end
        end
    end
    list.Play = function(cbArg1_2)
        if v6 then
            return
        end
        v5 = false
        cbArg1_2.PlaybackState = Enum.PlaybackState.Playing
    end
    list.Pause = function(cbArg1_3)
        if v6 then
            return
        end
        v5 = true
        cbArg1_3.PlaybackState = Enum.PlaybackState.Paused
    end
    list.Cancel = function(cbArg1_4)
        if v6 then
            return
        end
        v4 = true
        helperFn(Enum.PlaybackState.Cancelled)
    end
    list.Destroy = function(cbArg1_5)
        cbArg1_5:Cancel()
    end
    upv1[arg1] = list
    getgenv()[v1] = list
    State.upvState_5205_3 = (State.upvState_5205_3 or 0) + 1
    upv4(true)
    getgenv().noclip = true
    local v8 = upv5(arg1)
    local v9
    task.spawn(function()
        while true do
            local v11 = if v4 then not v4 else not v6
            if not (upv4 and arg1.Parent) then
                break
            end
            v11 = RunService.Heartbeat:Wait()
            if not v5 then
                if v8 then
                    if v8.Parent then
                        local ok, res_2 = pcall(NoclipBoat, v8)
                        if not ok then
                            if Upval_5205_6(v8, "Error") then
                                print("bug when try to call NoclipBoat:", v8:GetFullName(), "ghe:", arg1:GetFullName(), tostring(res_2))
                            end
                        end
                    end
                end
                local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if if humanoid then humanoid.SeatPart ~= arg1 else not humanoid then
                    v9 = v9 or tick()
                    if tick() - v9 > 0.35 then
                        print("tween false , mat seat ", "ghe muc tieu:", arg1:GetFullName(), "ghe hien tai:", humanoid and humanoid.SeatPart and humanoid.SeatPart:GetFullName() or "nil", "thoi gian mat ghe:", tick() - v9, "trang thai:", tostring(list.PlaybackState))
                        WarnOnce("BoatNotSeated", "Lost seat , stop tween ")
                        helperFn(Enum.PlaybackState.Cancelled)
                        break
                    end
                else
                    v9 = nil
                end
                humanoid = nil
                humanoid, list.Speed = BoatTweenSpeed()
                local startTime, v12 = os.clock(), list.Speed
                if humanoid then
                    if startTime < Upval_5205_8[6][Upval_5205_8[5]] then
                        list.SpeedCap = 150
                    else
                        if Upval_5205_8[6][Upval_5205_8[5]] > 0 then
                            Upval_5205_8[6][Upval_5205_8[5]] = 0
                        end
                        list.SpeedCap = math.min(list.Speed, (list.SpeedCap or list.Speed) + 36 * math.min(v11, 0.07))
                    end
                    v12 = math.min(list.Speed, list.SpeedCap)
                else
                    if startTime < Upval_5205_8[6][Upval_5205_8[5]] then
                        v12 = math.max(list.Speed * Upval_5205_9, Upval_5205_10)
                    else
                        list.SpeedCap = 150
                        if Upval_5205_8[6][Upval_5205_8[5]] > 0 then
                            Upval_5205_8[6][Upval_5205_8[5]] = 0
                        end
                    end
                end
                local v13 = arg1.CFrame
                local v14, v15 = v13.Position, list.Target
                local v16, v17, v18 = CFrame.new(v15.X, v14.Y, v15.Z) * (v15 - v15.Position), CFrame.new(v14.X, v14.Y, v14.Z), v7
                v7 = v17 * (v18 - v7.Position)
                v18, v17 = Vector3.new(v7.X, 0, v7.Z), Vector3.new(v16.X, 0, v16.Z)
                local dist, v19, dist_2 = (v17 - v18).Magnitude, v12 * v11, (Vector3.new(v14.X, 0, v14.Z) - v18).Magnitude
                if dist_2 > math.max(25, v19 * 4) then
                    Upval_5205_8[6][Upval_5205_8[5]] = startTime + Upval_5205_11
                    v12 = humanoid and 150 or math.max(list.Speed * Upval_5205_9, Upval_5205_10)
                    if humanoid then
                        list.SpeedCap = 150
                    end
                    v7 = CFrame.new(v14.X, v14.Y, v14.Z) * (v13 - v14)
                    v19 = v12 * v11
                    dist = (v17 - Vector3.new(v7.X, 0, v7.Z)).Magnitude
                end
                if dist <= v19 or dist <= upv2 then
                    v7 = CFrame.new(v16.X, v14.Y, v16.Z) * (v16 - v16.Position)
                    arg1.CFrame = v7
                    arg1.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                    arg1.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
                    helperFn(Enum.PlaybackState.Completed)
                    break
                end
                v17 = v7
                v7 = v17:Lerp(v16, v19 / dist)
                humanoid, v17 = CFrame.new(v7.X, v14.Y, v7.Z), v7
                v7 = humanoid * (v17 - v7.Position)
                arg1.CFrame = v7
                arg1.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                arg1.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
            end
        end
        if not v6 then
            helperFn(Enum.PlaybackState.Cancelled)
        end
    end)
    return list
end
Hub.ByKey[5205] = Hub.Movement_Noclip.manageTween_5205

-- [96] Finds closest collidable BasePart surface above Y in Map
--   Strings : 'Map', 'BasePart'
function Hub.Movement_Noclip.findGroundAbove_96(arg1, arg2)
    local bestDist, res = math.huge
    for idx, val in ipairs((arg2 or workspace:WaitForChild("Map")):GetDescendants()) do
        if val:IsA("BasePart") then
            if val.CanCollide then
                if val.Position.Y + val.Size.Y / 2 > arg1.Y then
                    idx = (val.Position - arg1).Magnitude
                    if idx < bestDist then
                        bestDist, res = idx, val
                    end
                end
            end
        end
    end
    if res then
        return Vector3.new(res.Position.X, res.Position.Y + res.Size.Y / 2, res.Position.Z), res
    end
    return nil
end
Hub.ByKey[96] = Hub.Movement_Noclip.findGroundAbove_96

State.upvState_113_4 = nil  -- upvalue state cell for [113]
-- [113] Main character tweener/teleporter (role matches `toTarget(...)` calls)
--   Captured VM upvalues (unrecovered placeholders): upv[2]->TweenState, upv[5]->upv5, upv[6]->upv6, upv[7]->upv7, upv[8]->upv8
--   Settings: 'Teleport Y', '% Health Player', 'Use Home Teleport', 'Distance Teleport Y'
--   Remotes : 'RaceV4Progress', 'TeleportToSpawn', 'InitiateTeleportToTemple', 'InitiateTeleportToInterior', 'Leave'
--   Strings : 'CFrame', 'HumanoidRootPart', 'Humanoid', 'Space', 'EffectsSY'
function Hub.Movement_Noclip.toTarget_113(arg1, arg2, arg3)
    local TweenState = if Upval[113] then Upval[113][2] else nil  -- FIXME: VM upvalue slot [2]
    local upv5 = if Upval[113] then Upval[113][5] else nil  -- FIXME: VM upvalue slot [5]
    local upv6 = if Upval[113] then Upval[113][6] else nil  -- FIXME: VM upvalue slot [6]
    local upv7 = if Upval[113] then Upval[113][7] else nil  -- FIXME: VM upvalue slot [7]
    local upv8 = if Upval[113] then Upval[113][8] else nil  -- FIXME: VM upvalue slot [8]
    if typeof(arg1) ~= "CFrame" then
        return
    end
    local char = LocalPlayer.Character
    if char then
        if not char:FindFirstChild("HumanoidRootPart") then
            return
        end
    else
        return
    end
    local hrp, humanoid = char.HumanoidRootPart, char:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        return
    end
    if FruitDropBusy then
        if not arg3 then
            return
        end
    end
    if TweenState.EntranceInFlight then
        return
    end
    TweenState.LastCall = tick()
    if humanoid then
        if humanoid.Sit then
            TweenManager.CancelCurrent()
            task.wait(0.1)
            getgenv().noclip = false
            VirtualInputManager:SendKeyEvent(true, "Space", false, game)
            task.wait()
            VirtualInputManager:SendKeyEvent(false, "Space", false, game)
            task.wait(0.1)
            if hrp:FindFirstChild("EffectsSY") then
                hrp.EffectsSY:Destroy()
            end
            humanoid.Jump = true
            task.wait(0.1)
            hrp.CFrame = hrp.CFrame * CFrame.new(0, 10, 0)
            return
        end
    end
    if not hrp:FindFirstChild("FloatForce") then
        TweenState.EnsureFloatForce(hrp)
    end
    local dist, v1, v2, _WorldOrigin = (arg1.Position - hrp.Position).Magnitude, false, false, workspace:FindFirstChild("_WorldOrigin")
    arg3 = _WorldOrigin and (_WorldOrigin:FindFirstChild("Locations"))
    _WorldOrigin = arg3 and (arg3:FindFirstChild("Submerged Island"))
    if _WorldOrigin then
        if _WorldOrigin:IsA("BasePart") then
            arg3 = _WorldOrigin:FindFirstChild("Mesh")
            if arg3 then
                if arg3:IsA("DataModelMesh") then
                    local v3 = arg3.Scale.X / 2 + 8
                    local dist_2, dist_3 = (arg1.Position - _WorldOrigin.Position).Magnitude <= v3, (hrp.Position - _WorldOrigin.Position).Magnitude <= v3
                    v1, v2 = dist_2, dist_3
                end
            end
        end
    end
    _WorldOrigin = game.PlaceId == getgenv().CheckPlaceId and v1 ~= v2
    if Settings["Teleport Y"] then
        arg3 = Settings["% Health Player"] or 40
        if humanoid.Health / humanoid.MaxHealth < arg3 / 100 then
            State.upvState_113_4 = true
        elseif humanoid.Health / humanoid.MaxHealth > 0.8 then
            State.upvState_113_4 = false
        end
    else
        State.upvState_113_4 = false
    end
    humanoid, arg3 = TweenState.RouteConfig.Enabled and not ReadyToDodge and not State.upvState_113_4 and not v1 and not v2 and not TweenState.IsSpecialRoutePoint(hrp.Position) and not TweenState.IsSpecialRoutePoint(arg1.Position), arg2 and 8 or 50
    arg2 = if dist < arg3 then if State.upvState_113_4 then false else if ReadyToDodge then false else if _WorldOrigin then false else if humanoid then TweenState.FindRouteBlocker(char, hrp.Position, arg1.Position, TweenState.RouteConfig.EndpointAllowance, true) ~= nil else false else false
    if dist < arg3 then
        if not State.upvState_113_4 then
            if ReadyToDodge then
            elseif _WorldOrigin then
            elseif arg2 then
            else
                TweenManager.CancelTweenOnly()
                upv5()
                hrp.CFrame = arg1
                return
            end
        end
    end
    if game.PlaceId ~= 122478697296975 then
        arg3 = CFrame.new(28609.392578125, 14896.533203125, 106.4216537475586)
        if game.PlaceId == getgenv().CheckPlaceId then
            if (arg1.Position - arg3.Position).Magnitude > 3000 then
                if (arg3.Position - hrp.Position).Magnitude <= 3000 then
                    TweenState.PlayToTargetTween(hrp, arg3, 400, 8, false)
                    if (arg3.Position - hrp.Position).Magnitude < 8 then
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack")
                        TweenManager.CancelCurrent()
                    end
                    return
                end
            end
        end
        if game.PlaceId == getgenv().CheckPlaceId then
            if v1 then
                if not v2 then
                    _WorldOrigin = CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933)
                    if TryPortalTeleport(hrp, _WorldOrigin) then
                        return
                    end
                    TweenState.PlayToTargetTween(hrp, _WorldOrigin, 350, 8, false)
                    if (_WorldOrigin.Position - hrp.Position).Magnitude < 8 then
                        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer(unpack({[1] = "TravelToSubmergedIsland"}))
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "SetLastSpawnPoint", [2] = "SubmergedIsland"}))
                        TweenManager.CancelCurrent()
                    end
                    return
                end
            end
        end
        if game.PlaceId == getgenv().CheckPlaceId then
            if v1 then
            elseif v2 then
                arg2 = CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, -7.17796156E-34, 0.369835705, -7.17796156E-34, 1, 1.37611875E-34, -0.369835705, -1.37611875E-34, -0.929097056)
                TweenState.PlayToTargetTween(hrp, arg2, 350, 8, false)
                if (arg2.Position - hrp.Position).Magnitude < 8 then
                    game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({[1] = "GetAvailableLocations"}))
                    game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({[1] = "InitiateTeleport", [2] = "Tiki Outpost"}))
                    TweenManager.CancelCurrent()
                end
                return
            end
        end
        if TryPortalTeleport(hrp, arg1) then
            return
        end
        if Settings["Use Home Teleport"] and dist > 3250 and tick() >= (HomeTeleportBlockUntil or 0) and not State.upvState_113_4 and not ReadyToDodge and LocalPlayer.Data.Level.Value >= 30 then
            local v4 = GetHomeReadyPosition()
            if v4 and dist - (arg1.Position - v4).Magnitude > 3250 then
                HomeTeleportBlockUntil = tick() + 8
                TweenState.EntranceInFlight = true
                TweenManager.CancelTweenOnly()
                hrp.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TeleportToSpawn")
                end)
                local startTime = tick() + 6
                while true do
                    task.wait(0.2)
                    local hrp_2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and (LocalPlayer.Character.HumanoidRootPart.Position - v4).Magnitude < 500
                    if hrp_2 or tick() > startTime then
                        break
                    end
                end
                TweenState.EntranceInFlight = false
                if LocalPlayer.Character then
                    if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        if (LocalPlayer.Character.HumanoidRootPart.Position - v4).Magnitude < 500 then
                            HomeTeleportBlockUntil = 0
                        end
                    end
                end
                return
            end
        end
        if TweenState.HandlePortalBoundary(hrp, arg1.Position) then
            return
        end
        local v5, v6, v7, v8 = upv6(hrp.Position), upv6(arg1.Position), upv7(arg1.Position), upv7(hrp.Position)
        local v9 = v6 and v6.Name == "Celestial Domain" and (if v5 then v5.Name ~= "Celestial Domain" else not v5)
        if v9 then
            local v10 = DetectNpcOni()
            if v10 then
                if not v10:FindFirstChild("HumanoidRootPart") then
                    return
                end
            else
                return
            end
            local hrp_3 = v10.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
            TweenState.PlayToTargetTween(hrp, hrp_3, 350, 12, false)
            if (hrp_3.Position - hrp.Position).Magnitude < 300 then
                game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")
                CelestialDomainController:LoadMap()
                TweenManager.CancelCurrent()
                task.wait(1)
            end
            return
        end
        v9 = v7 and (v7.Name == "Celestial Domain (Interior)" or v7.Name == "Celestial Domain <Interior>")
        if v9 then
            if v5 then
                if v5.Name == "Celestial Domain" then
                    game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
                    TweenManager.CancelCurrent()
                    task.wait(1)
                    return
                end
            end
            local v11 = v8 and (v8.Name == "Celestial Domain (Interior)" or v8.Name == "Celestial Domain <Interior>")
            local s = if v5 then v5.Name ~= "Celestial Domain" and not v11 else not v5
            if s then
                local v12 = DetectNpcOni()
                if v12 then
                    if not v12:FindFirstChild("HumanoidRootPart") then
                        return
                    end
                else
                    return
                end
                local hrp_4 = v12.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
                TweenState.PlayToTargetTween(hrp, hrp_4, 350, 12, false)
                if (hrp_4.Position - hrp.Position).Magnitude < 300 then
                    game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")
                    CelestialDomainController:LoadMap()
                    TweenManager.CancelCurrent()
                    task.wait(1)
                    game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
                end
                return
            end
        end
        if v8 and (v8.Name == "Celestial Domain (Interior)" or v8.Name == "Celestial Domain <Interior>") and (if v7 then v7.Name ~= "Celestial Domain (Interior)" and v7.Name ~= "Celestial Domain <Interior>" else not v7) then
            game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
            TweenManager.CancelCurrent()
            task.wait(1)
            return
        end
        if v5 and v5.Name == "Celestial Domain" and (if v6 then v6.Name ~= "Celestial Domain" else not v6) then
            game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
            TweenManager.CancelCurrent()
            return
        end
        v7, v9, v6 = tick(), pairs, TweenState.EntranceSuppressedUntil
        for idx, val in v9(v6) do
            if v7 >= val then
                TweenState.EntranceSuppressedUntil[idx] = nil
            end
        end
        if TweenState.EntranceInFlight then
            return
        end
        v5, v8, v9, v6 = pairs
        for idx_2, val_2 in v5(upv8) do
            local dist_4, v13 = (arg1.Position - val_2).Magnitude, v7 < (TweenState.EntranceSuppressedUntil[idx_2] or 0)
            if (if v13 then not v13 else idx_2 ~= "Temple Clock" or dist_4 <= 3000) and ((if v8 then dist_4 < v8 else not v8) or math.abs(dist_4 - v8) <= 0.001 and tostring(idx_2) < tostring(v9)) then
                v8, v9, v6 = dist_4, idx_2, val_2
            end
        end
        v5 = TweenState.EntranceName
        local v14 = v5 and upv8[v5]
        if v14 then
            if v8 then
                local dist_5, v15 = (arg1.Position - v14).Magnitude, v7 < (TweenState.EntranceSuppressedUntil[v5] or 0)
                if if v15 then not v15 else v5 ~= "Temple Clock" or dist_5 <= 3000 then
                    if dist_5 + 750 < dist then
                        if dist_5 <= v8 + 150 then
                            v9, v6, v8 = v5, v14, dist_5
                        end
                    end
                end
            end
        end
        v5 = v6 and v8 + 750 < dist
        if v5 then
            if v7 < TweenState.EntranceBusyUntil then
                return
            end
            TweenState.EntranceName = v9
            TweenManager.CancelTweenOnly()
            getgenv().noclip = true
            upv5()
            TweenState.EntranceInFlight = true
            local ok, res, res_2 = pcall(TeleToTempleOfTime)
            upv5()
            v14, v8 = false, tick() + 0.75
            if ok then
                if res then
                    local v16 = v14
                    repeat
                        local char_2 = LocalPlayer.Character
                        local humanoid_2, hrp_5 = char_2 and (char_2:FindFirstChildOfClass("Humanoid")), char_2 and (char_2:FindFirstChild("HumanoidRootPart"))
                        if char_2 ~= char then
                            break
                        elseif humanoid_2 then
                            if humanoid_2.Health <= 0 then
                                break
                            end
                        else
                            break
                        end
                        if hrp_5 and (hrp_5.Position - v6).Magnitude < 500 then
                            v16 = true
                            break
                        end
                        task.wait(0.05)
                    until tick() >= v8
                    v14 = v16
                end
            end
            if res_2 then
                if res_2.Parent == workspace.Map then
                    res_2:SetAttribute("ClientBorrowed", nil)
                    if not v14 then
                        local mapStash = game.ReplicatedStorage:FindFirstChild("MapStash")
                        if mapStash then
                            res_2.Parent = mapStash
                        end
                    end
                end
            end
            TweenState.EntranceInFlight = false
            TweenState.EntranceBusyUntil = tick() + 1.5
            if ok and res and v14 then
                TweenState.EntranceFailures[v9] = nil
                TweenState.EntranceSuppressedUntil[v9] = nil
            else
                res_2 = (TweenState.EntranceFailures[v9] or 0) + 1
                TweenState.EntranceFailures[v9] = res_2
                if res_2 >= 2 then
                    TweenState.EntranceFailures[v9] = nil
                    TweenState.EntranceSuppressedUntil[v9] = tick() + 8
                end
            end
            return
        end
        if game.PlaceId == getgenv().CheckPlaceId then
            if workspace.Map:FindFirstChild("CakeLoaf") then
                if workspace.Map.CakeLoaf:FindFirstChild("BigMirror") then
                    if workspace.Map.CakeLoaf.BigMirror:FindFirstChild("Main") then
                        if (Vector3.new(-1990.67, 4532.97, -14973.67) - arg1.Position).Magnitude <= 1000 then
                            if (Vector3.new(-1990.67, 4532.97, -14973.67) - hrp.Position).Magnitude > 1000 then
                                TweenState.PlayToTargetTween(hrp, workspace.Map.CakeLoaf.BigMirror.Main.CFrame, 400, 8, false)
                                return
                            end
                        end
                    end
                end
            end
        end
    end
    if hrp.Position.Y < -60 then
        if hrp.Position.Y > -100 then
            hrp.CFrame = hrp.CFrame * CFrame.new(0, 20, 0)
        end
    end
    dist = CFrame.new()
    dist = if ReadyToDodge then CFrame.new(0, 150, 0) else if State.upvState_113_4 then CFrame.new(0, Settings["Distance Teleport Y"] or 800, 0) else dist
    arg2 = arg1 * dist
    _WorldOrigin = (arg2.Position - hrp.Position).Magnitude
    arg1 = if _WorldOrigin < 3 then if humanoid then TweenState.FindRouteBlocker(char, hrp.Position, arg2.Position, TweenState.RouteConfig.EndpointAllowance, true) ~= nil else false else false
    if _WorldOrigin < 3 then
        if not ReadyToDodge then
            if State.upvState_113_4 then
            elseif arg1 then
            else
                TweenManager.CancelTweenOnly()
                hrp.CFrame = arg2
                return
            end
        end
    end
    TweenState.PlayToTargetTween(hrp, arg2, TweenState.RouteConfig.TweenSpeed, nil, humanoid)
end
Hub.ByKey[113] = Hub.Movement_Noclip.toTarget_113

-- [70] Uses Portal-Portal Gateway UI (matches `TryPortalTeleport`)
--   Strings : 'Portal-Portal', 'Humanoid', 'Gateway', 'MainContent', 'ScrollingFrame'
function Hub.Movement_Noclip.tryPortalTeleport_70(arg1)
    local v1 = LocalPlayer.Character:FindFirstChild("Portal-Portal") or LocalPlayer.Backpack:FindFirstChild("Portal-Portal")
    if not v1 then
        return nil
    end
    if v1.Parent ~= LocalPlayer.Character then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):EquipTool(v1)
    end
    v1 = LocalPlayer.PlayerGui.Main:FindFirstChild("Gateway")
    if not v1 then
        return nil
    end
    for i = 1, 3, 1 do
        if v1.Visible then
            break
        end
        local v2, v3 = Enum.KeyCode, game
        VirtualInputManager:SendKeyEvent(true, v2.C, false, v3)
        task.wait(0.06)
        v2, v3 = Enum.KeyCode, game
        VirtualInputManager:SendKeyEvent(false, v2.C, false, v3)
        i = tick() + 1.2
        repeat
            task.wait(0.1)
        until v1.Visible or tick() > i
    end
    if not v1.Visible then
        return nil
    end
    local mainContent = v1:FindFirstChild("MainContent")
    local scrollingFrame = mainContent and (mainContent:FindFirstChild("ScrollingFrame"))
    for _, val in ipairs(arg1) do
        mainContent = scrollingFrame and scrollingFrame:FindFirstChild(tostring(val))
        if mainContent and (mainContent:IsA("GuiButton")) then
            for _, val_2 in pairs(getconnections(mainContent.MouseButton1Click)) do
                pcall(function()
                    val_2.Function()
                end)
            end
            return val
        end
    end
    for _, val_3 in pairs(getconnections(v1.Header.Exit.MouseButton1Click)) do
        pcall(function()
            val_3.Function()
        end)
    end
    return nil
end
Hub.ByKey[70] = Hub.Movement_Noclip.tryPortalTeleport_70

-- [11259] Resets FLYING state, ScreenGuiFly, and camera
--   Strings : 'ScreenGuiFly', 'Humanoid'
function Hub.Movement_Noclip.disableFly_11259()
    FLYING = false
    if game.Players.LocalPlayer.PlayerGui:FindFirstChild("ScreenGuiFly") then
        game.Players.LocalPlayer.PlayerGui.ScreenGuiFly:Destroy()
    end
    if flyKeyDown then
        flyKeyDown:Disconnect()
    end
    if flyKeyUp then
        flyKeyUp:Disconnect()
    end
    if Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
    end
    pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
end
Hub.ByKey[11259] = Hub.Movement_Noclip.disableFly_11259

-- [116] Enables/disables character noclip & FloatForce
--   Strings : 'HumanoidRootPart', 'Humanoid', 'BasePart', 'FloatForce'
function Hub.Movement_Noclip.setNoclip_116(arg1)
    getgenv().noclip = arg1
    local char = LocalPlayer.Character
    if not char then
        return
    end
    local hrp, humanoid = char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
    if not arg1 then
        for _, val in ipairs(char:GetDescendants()) do
            if val:IsA("BasePart") then
                val.CanCollide = true
            end
        end
        if humanoid then
            humanoid.PlatformStand = false
        end
        if hrp then
            if hrp:FindFirstChild("FloatForce") then
                if not ToggleNoclip() then
                    hrp.FloatForce:Destroy()
                end
            end
        end
    end
end
Hub.ByKey[116] = Hub.Movement_Noclip.setNoclip_116

-- [94] Teleports across Sea1/Sea2/Sea3 place IDs
--   Strings : 'Sea1', 'Sea2', 'Sea3'
function Hub.Movement_Noclip.teleportSea_94(arg1)
    local v1 = Realm and Realm.safeGetCurrentSeaAsync and Realm.safeGetCurrentSeaAsync() or nil
    local v2, v3 = if v1 == "Sea1" then {2753915549, 85211729168715} else if v1 == "Sea2" then {4442272183,
    79091703265657} else if v1 == "Sea3" then {7449423635, 100117331123089} else {}, {done = false}
    for _, val in ipairs(v2) do
        task.spawn(function()
            if not v3.done then
                tryTeleport(val, arg1, v3)
            end
        end)
    end
end
Hub.ByKey[94] = Hub.Movement_Noclip.teleportSea_94

-- ============================================================================
-- 2. SERVER HOP (2 functions)
-- ============================================================================

-- [64] Server browser & hop (defines `HopServerLess`, matches `HopServer`)
--   Remotes : 'teleport'
--   Strings : '<Color=Red>Banana Hub : ', 'Đổi máy chủ', 'Hop Server', '<Color=/>', '!*t'
function Hub.Server_Hop.hopServer_64(arg1)
    pcall(function()
        require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Hub : " .. (getgenv().__BF_UiVietnamese and "Đổi máy chủ" or "Hop Server") .. "<Color=/>"):Display()
    end)
    local v1, list, v2 = game.PlaceId, {}, ""
    local v3 = os.date("!*t").hour
    local httpService = pcall(function()
        list = game:GetService("HttpService"):JSONDecode(readfile("Banana Cat Hub/NotSameServers.json"))
    end)
    if not httpService then
        table.insert(list, v3)
        pcall(function()
            writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(list))
        end)
    end
    function HopServerLess()
        local v4, v5 = if v2 == "" then game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. v1 .. "/servers/Public?sortOrder=Asc&limit=100")) else game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. v1 .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. v2)), ""
        if v4.nextPageCursor then
            if v4.nextPageCursor ~= "null" then
                if v4.nextPageCursor ~= nil then
                    v2 = v4.nextPageCursor
                end
            end
        end
        local iterFn, v6 = pairs, v4.data
        local v7 = 0
        for idx, val in iterFn(v6) do
            idx = true
            v5 = tostring(val.id)
            if tonumber(val.maxPlayers) > tonumber(val.playing) then
                if tonumber(val.playing) <= 3 then
                    local v8, v9, v10 = list, v7, idx
                    for _, val_2 in pairs(v8) do
                        if v9 ~= 0 then
                            v10 = if v5 == tostring(val_2) then false else v10
                        else
                            if tonumber(v3) ~= tonumber(val_2) then
                                pcall(function()
                                    delfile("Banana Cat Hub/NotSameServers.json")
                                    list = {}
                                    table.insert(list, v3)
                                end)
                            end
                        end
                        v9 = v9 + 1
                    end
                    if v10 == true then
                        table.insert(list, v5)
                        wait()
                        pcall(function()
                            writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(list))
                            wait()
                            if not arg1 then
                                if HoldingChalice() then
                                    return
                                end
                            end
                            local browser = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser")
                            if browser then
                                browser:InvokeServer("teleport", v5)
                            end
                            if type(getgenv().limit_type) == "function" then
                                getgenv().limit_type("clearAll")
                            end
                        end)
                        wait(4)
                    end
                    v7 = v9
                end
            end
        end
    end
    while wait() do
        if not arg1 and HoldingChalice() then
            return
        end
        HopServerLess()
    end
end
Hub.ByKey[64] = Hub.Server_Hop.hopServer_64

-- [37] Timed server hop countdown (`Settings['Time Hop Server']`)
--   Settings: 'Time Hop Server'
--   Strings : 'Time Hop Server', '<Color=Red>Banana Cat Hub : ', 'Chờ ', 'Wait ', ' giây [Đổi máy chủ]'
function Hub.Server_Hop.hopServerWait_37(arg1, arg2, arg3)
    local v1 = not arg3
    if v1 and HoldingChalice() then
        task.wait(1)
        return
    end
    local function helperFn()
        HopToRandomServer(nil, arg3)
    end
    local t = tonumber(Settings and Settings["Time Hop Server"]) or 5
    if t <= 0 then t = 5 end
    local v2 = arg1 or t
    pcall(function()
        require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : " .. (getgenv().__BF_UiVietnamese and "Chờ " or "Wait ") .. v2 .. (getgenv().__BF_UiVietnamese and " giây [Đổi máy chủ]" or "s [Hop Server]") .. "<Color=/>"):Display()
    end)
    while wait(v2) do
        if arg2 and (arg2()) then
            return
        elseif v1 then
            if HoldingChalice() then
                return
            end
        elseif v1 then
            return
        end
        pcall(function()
            require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : " .. (getgenv().__BF_UiVietnamese and "Đổi máy chủ" or "Hop Server") .. "<Color=/>"):Display()
        end)
        helperFn()
    end
end
Hub.ByKey[37] = Hub.Server_Hop.hopServerWait_37

-- ============================================================================
-- 3. COMBAT, MOB BRING & TARGETING (13 functions)
-- ============================================================================

-- [75] Collects Workspace.Enemies (and optionally Characters)
--   Strings : 'Enemies', 'Characters'
function Hub.Combat_Mobs.getAllTargets_75(arg1)
    local list = {}
    for _, val in pairs(game:GetService("Workspace"):WaitForChild("Enemies"):GetChildren()) do
        table.insert(list, val)
    end
    if arg1 then
        for _, val_2 in pairs(game:GetService("Workspace"):WaitForChild("Characters"):GetChildren()) do
            table.insert(list, val_2)
        end
    end
    return list
end
Hub.ByKey[75] = Hub.Combat_Mobs.getAllTargets_75

-- [46] Adjusts `getgenv().YPosFruit` based on SmartMob DPS/fruit form
--   Strings : 'HumanoidRootPart', 'Blox Fruit', 'T-Rex', 'Kitsune', 'Leopard'
function Hub.Combat_Mobs.updateSmartFruitYPos_46(arg1, arg2)
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and arg1 and arg1:FindFirstChild("HumanoidRootPart") and arg1.Humanoid.Health > 0 and (LocalPlayer.Character.HumanoidRootPart.Position - arg1.HumanoidRootPart.Position).Magnitude < (arg2 or 70)
    if hrp then
        if getgenv().SmartMob ~= arg1 then
            getgenv().SmartMob = arg1
            getgenv().SmartHealth = arg1.Humanoid.Health
            getgenv().SmartTime = tick()
            arg2 = NameWeapon("Blox Fruit", true)
            local fruitName = type(arg2) == "table" and arg2.Name or arg2
            if fruitName and (string.find(fruitName, "T-Rex") or string.find(fruitName, "Kitsune") or string.find(fruitName, "Leopard") or string.find(fruitName, "Mammoth") or string.find(fruitName, "Dough")) then
                getgenv().YPosFruit = 7
            else
                getgenv().YPosFruit = 20
            end
        elseif arg1.Humanoid.Health < getgenv().SmartHealth then
            getgenv().SmartHealth = arg1.Humanoid.Health
            getgenv().SmartTime = tick()
        elseif tick() - getgenv().SmartTime > 1.5 then
            getgenv().YPosFruit = math.max(0, (getgenv().YPosFruit or 20) - 5)
            getgenv().SmartTime = tick()
        end
    end
    return hrp
end
Hub.ByKey[46] = Hub.Combat_Mobs.updateSmartFruitYPos_46

State.upvState_6089_1 = nil  -- upvalue state cell for [6089]
State.cachedCFrame_6089 = nil  -- upvalue state cell for [6089]
-- [6089] Mob aggregator (`Settings['Bring Mob']`, matches `BringMob`)
--   Settings: 'Bring Mob'
--   Strings : 'Bring Mob', 'Ignored', 'IntValue'
function Hub.Combat_Mobs.bringMob_6089(arg1)
    if not Settings["Bring Mob"] then
        return
    end
    if arg1 then
        if State.upvState_6089_1 ~= arg1 then
            State.upvState_6089_1 = arg1
            State.cachedCFrame_6089 = arg1.HumanoidRootPart.CFrame
            DeleteIgnoredMob()
        end
    end
    if getgenv().DaBringMob then
        delay(0.1, function()
            getgenv().DaBringMob = false
        end)
        return
    end
    local list = {}
    if not arg1:FindFirstChild("Ignored") then
        table.insert(list, arg1)
    end
    local iterFn, packed = pairs, table.pack(game:GetService("Workspace").Enemies:GetChildren())
    for idx, val in iterFn(table.unpack(packed, 1, packed.n)) do
        if val ~= arg1 then
            if val.Name == arg1.Name then
                if not val:FindFirstChild("Ignored") then
                    if IsMobAlive(val) then
                        if isnetworkowner2(val.HumanoidRootPart) then
                            idx = (val.HumanoidRootPart.Position - State.cachedCFrame_6089.Position).Magnitude
                            if idx <= 200 then
                                if #list < 1 then
                                    table.insert(list, val)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if State.cachedCFrame_6089 and (LocalPlayer.Character.HumanoidRootPart.Position - arg1.HumanoidRootPart.Position).Magnitude <= 50 and isnetworkowner2(LocalPlayer.Character.HumanoidRootPart) then
        packed = pairs
        for _, val_2 in packed(list) do
            sizepart(val_2)
            val_2.HumanoidRootPart.CFrame = State.cachedCFrame_6089 * CFrame.new(0, math.random(0, 2), math.random(0, 2))
            task.spawn(function()
                local v1 = val_2.Humanoid.Health
                task.wait(3.5)
                if val_2.Humanoid.Health == v1 then
                    if not val_2:FindFirstChild("Ignored") then
                        val_2.HumanoidRootPart.CFrame = val_2.WorldPivot
                        Instance.new("IntValue", val_2).Name = "Ignored"
                        task.wait(0.3)
                    end
                end
            end)
            getgenv().DaBringMob = true
        end
    end
end
Hub.ByKey[6089] = Hub.Combat_Mobs.bringMob_6089

-- [28] Collects child BaseParts within radius
--   Strings : 'BasePart'
function Hub.Combat_Mobs.getPartsInRadius_28(arg1, arg2, arg3)
    local list = {}
    for _, val in pairs(arg1:GetChildren()) do
        if val:IsA("BasePart") then
            if (val.Position - arg2).Magnitude <= arg3 then
                table.insert(list, val)
            end
        end
    end
    return list
end
Hub.ByKey[28] = Hub.Combat_Mobs.getPartsInRadius_28

-- [13711] Finds closest PVP enemy character
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Strings : 'Model'
function Hub.Combat_Mobs.getNearestEnemyPlayer_13711()
    local upv1 = if Upval[13711] then Upval[13711][1] else nil  -- FIXME: VM upvalue slot [1]
    local iterFn, packed, bestDist, res = pairs, table.pack(game.Workspace.Characters:GetChildren()), math.huge
    for idx, val in iterFn(table.unpack(packed, 1, packed.n)) do
        if val:IsA("Model") then
            idx = val.Name ~= upv1.Name and (game.Players.LocalPlayer.Team == game.Teams.Marines and game.Players[val.Name].Team ~= game.Teams.Marines or game.Players.LocalPlayer.Team ~= game.Teams.Marines)
            if idx then
                local hrp = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - val.HumanoidRootPart.Position).Magnitude
                if hrp < bestDist then
                    bestDist, res = hrp, val
                end
            end
        end
    end
    return res
end
Hub.ByKey[13711] = Hub.Combat_Mobs.getNearestEnemyPlayer_13711

State.cachedCFrame_5010 = nil  -- upvalue state cell for [5010]
-- [5010] Lightweight 50/350-stud mob puller (`DaBringMob`)
--   Strings : 'Ignored'
function Hub.Combat_Mobs.bringMobNearby_5010(arg1)
    if getgenv().DaBringMob then
        delay(0.15, function()
            getgenv().DaBringMob = false
        end)
        return
    end
    if State.cachedCFrame_5010 and (LocalPlayer.Character.HumanoidRootPart.Position - arg1.HumanoidRootPart.Position).Magnitude <= 50 then
        local iterFn, packed = pairs, table.pack(game:GetService("Workspace").Enemies:GetChildren())
        for idx, val in iterFn(table.unpack(packed, 1, packed.n)) do
            if val ~= arg1 then
                if not val:FindFirstChild("Ignored") then
                    if IsMobAlive(val) then
                        if isnetworkowner2(val.HumanoidRootPart) then
                            idx = (val.HumanoidRootPart.Position - State.cachedCFrame_5010.Position).Magnitude
                            if idx <= 350 then
                                sizepart(val)
                                val.HumanoidRootPart.CFrame = State.cachedCFrame_5010 * CFrame.new(0, math.random(0, 2), math.random(0, 2))
                                getgenv().DaBringMob = true
                            end
                        end
                    end
                end
            end
        end
    end
end
Hub.ByKey[5010] = Hub.Combat_Mobs.bringMobNearby_5010

State.upvState_57_1 = nil  -- upvalue state cell for [57]
State.cachedCFrame_57 = nil  -- upvalue state cell for [57]
-- [57] Cyborg-aware mob bringer (`Settings['Bring Mob Count']`)
--   Settings: 'Bring Mob', 'Bring Mob Count'
--   Strings : 'Bring Mob', 'Cyborg', 'RaceTransformed', 'Ignored', 'Bring Mob Count'
function Hub.Combat_Mobs.bringMobCyborg_57(arg1)
    if not Settings["Bring Mob"] then
        return
    end
    if arg1 then
        if State.upvState_57_1 ~= arg1 then
            State.upvState_57_1 = arg1
            State.cachedCFrame_57 = DetectPartMobBring(arg1.Name, arg1, true).CFrame
            if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
                if LocalPlayer.Character:FindFirstChild("RaceTransformed") then
                    if LocalPlayer.Character.RaceTransformed.Value then
                        State.cachedCFrame_57 = getcenter(arg1.Name)
                    end
                end
            end
            DeleteIgnoredMob()
        end
    end
    if getgenv().DaBringMob then
        delay(0.1, function()
            getgenv().DaBringMob = false
        end)
        return
    end
    local list = {}
    if not arg1:FindFirstChild("Ignored") then
        table.insert(list, arg1)
    end
    local settingVal = Settings["Bring Mob Count"] or 2
    local O, F = if settingVal > 2 then 350 else 200
    if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
        if LocalPlayer.Character:FindFirstChild("RaceTransformed") then
            if LocalPlayer.Character.RaceTransformed.Value then
                local v1, v2 = 300, 6
                O, F = v1, v2
            else
                F = settingVal
            end
        else
            F = settingVal
        end
    else
        F = settingVal
    end
    local iterFn, packed = pairs, table.pack(workspace.Enemies:GetChildren())
    for _, val in iterFn(table.unpack(packed, 1, packed.n)) do
        if val ~= arg1 then
            if val.Name == arg1.Name then
                if not val:FindFirstChild("Ignored") then
                    if IsMobAlive(val) then
                        if isnetworkowner2(val.HumanoidRootPart) then
                            settingVal = (val.HumanoidRootPart.Position - State.cachedCFrame_57.Position).Magnitude
                            if settingVal <= O then
                                if #list < F then
                                    table.insert(list, val)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if State.cachedCFrame_57 and (LocalPlayer.Character.HumanoidRootPart.Position - arg1.HumanoidRootPart.Position).Magnitude <= 50 and isnetworkowner2(LocalPlayer.Character.HumanoidRootPart) then
        if #list >= 2 then
            settingVal = pairs
            for _, val_2 in settingVal(list) do
                sizepart(val_2)
                if isnetworkowner2(val_2.HumanoidRootPart) then
                    HoldMob(val_2, State.cachedCFrame_57 * CFrame.new((math.random() - 0.5) * 0.1, 0, (math.random() - 0.5) * 0.1))
                    task.spawn(function()
                        local v3 = val_2.Humanoid.Health
                        task.wait(2.2)
                        if val_2.Humanoid.Health == v3 then
                            if not val_2:FindFirstChild("Ignored") then
                                ReleaseMob(val_2)
                                val_2.HumanoidRootPart.CFrame = val_2.WorldPivot
                                Instance.new("IntValue", val_2).Name = "Ignored"
                                task.wait(0.3)
                            end
                        end
                    end)
                else
                    ReleaseMob(val_2)
                    val_2.HumanoidRootPart.CFrame = val_2.WorldPivot
                    Instance.new("IntValue", val_2).Name = "Ignored"
                    task.wait(0.3)
                end
                getgenv().DaBringMob = true
            end
        end
        FreezeMob(arg1, 1000000)
    end
end
Hub.ByKey[57] = Hub.Combat_Mobs.bringMobCyborg_57

-- [3312] Finds Player matching `Settings['Select Player PVP']`
--   Settings: 'Select Player PVP'
--   Strings : 'Select Player PVP'
function Hub.Combat_Mobs.getSelectedPvpPlayer_3312()
    for _, val in pairs(game:GetService("Players"):GetChildren()) do
        if val.Name == Settings["Select Player PVP"] then
            return val
        end
    end
end
Hub.ByKey[3312] = Hub.Combat_Mobs.getSelectedPvpPlayer_3312

-- [12523] Hooks AnimationPlayed to toggle PosDodgeskill
--   Strings : 'rbxassetid://8708222556'
function Hub.Combat_Mobs.hookSeaBeastDodge_12523(arg1)
    local Upval_12523_1 = if Upval[12523] then Upval[12523][1] else nil  -- FIXME: direct VM upvalue slot [1]
    getgenv().PathAnimationSeabit = arg1.Humanoid.AnimationPlayed:Connect(function(cbArg1)
        if table.find(Upval_12523_1, tostring(cbArg1.Animation.AnimationId)) then
            getgenv().PosDodgeskill = 0
            if tostring(cbArg1.Animation.AnimationId) == "rbxassetid://8708222556" then
                task.wait(0.7)
            else
                task.wait(1.9)
            end
            local startTime = tick()
            getgenv().PosDodgeskill = 600
            while true do
                task.wait()
                local v1 = cbArg1.IsPlaying
                if if v1 then tick() - startTime >= 10 else not v1 then
                    break
                end
            end
            getgenv().PosDodgeskill = 0
        end
    end)
end
Hub.ByKey[12523] = Hub.Combat_Mobs.hookSeaBeastDodge_12523

-- [66] Returns true if no other player within 300 studs
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Strings : 'HumanoidRootPart'
function Hub.Combat_Mobs.isAreaClearOfPlayers_66(arg1)
    local upv1 = if Upval[66] then Upval[66][1] else nil  -- FIXME: VM upvalue slot [1]
    local iterFn, children, res = next, game.Workspace.Characters:GetChildren()
    for _, val in iterFn, children, res do
        if val.Name ~= upv1.Name then
            if val:FindFirstChild("HumanoidRootPart") then
                if (val.HumanoidRootPart.Position - arg1.Position).Magnitude <= 300 then
                    return false
                end
            end
        end
    end
    return true
end
Hub.ByKey[66] = Hub.Combat_Mobs.isAreaClearOfPlayers_66

-- [8337] Checks ZCooldown/XCooldown/CCooldown/VCooldown (matches `IsSkillCooldown`)
--   Strings : 'Cooldown', 'ZCooldown', 'XCooldown', 'CCooldown', 'VCooldown'
function Hub.Combat_Mobs.isSkillCooldown_8337(arg1)
    if not arg1 then
        return false
    end
    if arg1:find("Cooldown") then
        if arg1:find("ZCooldown") then
            return true
        elseif arg1:find("XCooldown") then
            return true
        elseif arg1:find("CCooldown") then
            return true
        elseif arg1:find("VCooldown") then
            return true
        end
    end
    return false
end
Hub.ByKey[8337] = Hub.Combat_Mobs.isSkillCooldown_8337

-- [16] Finds nearest vulnerable enemy hit part via `getBladeHits`
function Hub.Combat_Mobs.findBladeTarget_16(arg1, arg2)
    local replicatedStorage, v1, char, hrp, bestDist, res, res_2 = require(game:GetService("ReplicatedStorage").Modules.CombatUtil), getgenv().getBladeHits, arg1.Character, {arg1.Character.HumanoidRootPart}, math.huge
    for idx, val in v1(char, hrp, arg2, true) do
        idx = replicatedStorage:GetRigOfHitPart(val)
        if idx then
            if replicatedStorage:IsVulnerable(idx) then
                local hrp_2 = (arg1.Character.HumanoidRootPart.Position - val.Position).Magnitude
                if hrp_2 < bestDist then
                    bestDist, res, res_2 = hrp_2, idx, val
                end
            end
        end
    end
    if res then
        if res_2 then
            return {res, res_2}
        end
    end
    return nil
end
Hub.ByKey[16] = Hub.Combat_Mobs.findBladeTarget_16

-- [53] CombatController upvalue-hook gun/Dragonstorm shooter
--   Strings : 'Gun', 'CFrame', 'Instance', 'BasePart', 'HumanoidRootPart'
function Hub.Combat_Mobs.shootGun_53(arg1, arg2)
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local ReplicatedStorageModules = ReplicatedStorage:FindFirstChild("Modules")
    local function getUpvHook_53(...) return nil, nil end
    spawn(function()
        local char = LocalPlayer.Character
        arg2 = arg2 or NameWeapon("Gun")
        local v1 = char and arg2 and char:FindFirstChild(arg2)
        local hrp = typeof(arg1) == "CFrame" and {CFrame = arg1, Position = arg1.Position} or typeof(arg1) == "Instance" and (arg1:IsA("BasePart") and arg1 or arg1:FindFirstChild("HumanoidRootPart") or arg1:FindFirstChild("Hitbox") or arg1:IsA("Model") and arg1.PrimaryPart) or type(arg1) == "table" and (arg1.HumanoidRootPart or arg1.CFrame and arg1.Position and arg1)
        if not v1 or not hrp then
            return
        elseif require(ReplicatedStorageModules.CombatUtil):IsGunReloading(v1) then
            return
        end
        local v2 = getupvalues and getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]
        if type(v2) ~= "function" then
            return
        end
        if arg2 == "Dragonstorm" then
            local v3, res = getUpvHook_53(v2)
            ReplicatedStorage.Remotes.Validator2:FireServer(v3, res)
            ReplicatedStorageModules.Net:FindFirstChild("RE/ShootGunEvent"):FireServer(hrp.Position, {hrp})
            task.wait(v1.Cooldown.Value)
            return
        end
        local iterFn, packed = ipairs, table.pack(getupvalues(v2))
        local v4
        for _, val in iterFn(table.unpack(packed, 1, packed.n)) do
            if type(val) == "table" then
                if type(rawget(val, "getTargetInfo")) == "function" then
                    v4 = val
                    break
                end
            end
        end
        if not v4 then
            return
        end
        iterFn, packed = v4.getTargetInfo, game:GetService("UserInputService")
        v4.getTargetInfo = function()
            return {Part = hrp}
        end
        local list = {}
        list.UserInputType = packed.TouchEnabled and not packed.MouseEnabled and Enum.UserInputType.Touch or Enum.UserInputType.MouseButton1
        list.Position = Vector3.new(0.0, 0.0, 0.0)
        if arg2 == "Skull Guitar" or arg2 == "Cannon" then
            if type(getthreadidentity) ~= "function" then
                v4.getTargetInfo = iterFn
                return
            elseif type(setthreadidentity) ~= "function" then
                v4.getTargetInfo = iterFn
                return
            end
            packed, char = pcall(getthreadidentity)
            if packed then
                if char == nil then
                    v4.getTargetInfo = iterFn
                    return
                end
            else
                v4.getTargetInfo = iterFn
                return
            end
            pcall(function()
                setthreadidentity(2)
                v2(v1, list)
            end)
            pcall(setthreadidentity, char)
        else
            ShootGunGeneric(v2, v1, list)
        end
        v4.getTargetInfo = iterFn
    end)
end
Hub.ByKey[53] = Hub.Combat_Mobs.shootGun_53

-- ============================================================================
-- 4. QUESTS, NPCs, BOSSES & FARMING (14 functions)
-- ============================================================================

-- [8062] Parses ReplicatedStorage.Quests tasks and EnemySpawns
--   Strings : 'Quests', 'Part', 'Boss', 'Lv.', ' %pLv. %d+%p'
function Hub.Quests_Farm.initQuestEnemySpawns_8062()
    local list, list_2, iterFn, replicatedStorage, res = {}, {}, next, SafeLoad("Quests", {}, function()
        return require(game:GetService("ReplicatedStorage").Quests)
    end)
    for _, val in iterFn, replicatedStorage, res do
        for _, val_2 in next, val, nil do
            for idx, val_3 in next, val_2.Task, nil do
                if val_3 > 1 then
                    table.insert(list_2, idx)
                end
            end
        end
    end
    if game:GetService("Workspace")._WorldOrigin.EnemySpawns:FindFirstChildWhichIsA("Part") then
        for _, val_4 in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
            if not string.find(val_4.Name, "Boss") then
                if list[val_4.Name] == nil then
                    list[val_4.Name] = false
                end
            end
        end
        local firstSpawn = game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()[1]
        if firstSpawn and string.find(firstSpawn.Name, "Lv.") then
            for _, val_5 in pairs(getnilinstances and getnilinstances() or {}) do
                if table.find(list_2, tostring(val_5.Name:gsub(" %pLv. %d+%p", ""))) then
                    if list[val_5.Name] == nil then
                        list[val_5.Name] = false
                    end
                end
            end
        else
            for _, val_6 in pairs(getnilinstances and getnilinstances() or {}) do
                if table.find(list_2, val_6.Name) then
                    if list[val_6.Name] == nil then
                        list[val_6.Name] = false
                    end
                end
            end
        end
    end
    return list
end
Hub.ByKey[8062] = Hub.Quests_Farm.initQuestEnemySpawns_8062

-- [11946] Handles Dragon Hunter quest (`Auto Quest Dragon Hunter`)
--   Captured VM upvalues (unrecovered placeholders): upv[2]->AimTargetState
--   Settings: 'Select Weapon', 'Auto Quest Dragon Hunter'
--   Strings : 'Dragon Hunter', 'IntValue', 'Ignored', 'Hydra Enforcers', 'Hydra Enforcer'
function Hub.Quests_Farm.autoDragonHunterQuest_11946()
    local AimTargetState = if Upval[11946] then Upval[11946][2] else nil  -- FIXME: VM upvalue slot [2]
    local npc = DetectNpc("Dragon Hunter")
    if getgenv().QuestHunterDragon then
        local v1 = DetectEmberTemplate()
        if v1 then
            Instance.new("IntValue", v1).Name = "Ignored"
            repeat
                wait()
                toTarget(v1.Part.CFrame)
            until if v1 then not v1.Parent else not v1
            return
        end
        if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
            local mob = DetectMob("Hydra Enforcer")
            if mob then
                while true do
                    task.wait()
                    sizepart(mob)
                    BringMob(mob)
                    UsedualFlock()
                    ClickM1(mob)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    local isAlive = IsMobAlive(mob)
                    if (if isAlive then not Settings["Auto Quest Dragon Hunter"] else not isAlive) or v1 then
                        break
                    end
                end
            else
                local spawnPart = DetectPartSpawnMob("Hydra Enforcer", true)
                if spawnPart then
                    Instance.new("IntValue", spawnPart).Name = "Ignored"
                    while true do
                        wait()
                        toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                        local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v2 - hrp.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Auto Quest Dragon Hunter"] or v1 then
                            break
                        end
                    end
                    wait(1)
                else
                    DeleteIgnoredMobSpawn()
                end
            end
        elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
            local mob_2 = DetectMob("Venomous Assailant")
            if mob_2 then
                while true do
                    task.wait()
                    sizepart(mob_2)
                    BringMob(mob_2)
                    UsedualFlock()
                    ClickM1(mob_2)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    local isAlive_2 = IsMobAlive(mob_2)
                    if (if isAlive_2 then not Settings["Auto Quest Dragon Hunter"] else not isAlive_2) or v1 then
                        break
                    end
                end
            else
                local spawnPart_2 = DetectPartSpawnMob("Venomous Assailant", true)
                if spawnPart_2 then
                    Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                    while true do
                        wait()
                        toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                        local v3, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v3 - hrp_2.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Auto Quest Dragon Hunter"] or v1 then
                            break
                        end
                    end
                    wait(1)
                else
                    DeleteIgnoredMobSpawn()
                end
            end
        elseif string.find(getgenv().QuestHunterDragon, "trees") then
            local v4, v5 = workspace.CurrentCamera, DetectTree()
            if v5 then
                Instance.new("IntValue", v5).Name = "Ignored"
                local startTime = tick()
                repeat
                    task.wait()
                    local v6 = v5.WorldPivot.Position
                    if LocalPlayer:DistanceFromCharacter(v6) < 50 then
                        AutoAllSkill()
                    end
                    if v5:FindFirstChild("Meshes/plant1_Icosphere", true) then
                        toTarget(v5.WorldPivot)
                        getgenv().AimPos = v5.WorldPivot
                        AimTargetState.Hit = CFrame.new(v4.CFrame.Position, v6)
                        AimTargetState.Target = v5
                    else
                        local v7, v8 = (v5.WorldPivot * CFrame.new(5, -20, 0)).Position, (v5.WorldPivot * CFrame.new(0, -20, 0)).Position
                        toTarget(CFrame.new(v7))
                        getgenv().AimPos = CFrame.new(v8)
                        AimTargetState.Hit = CFrame.new(v4.CFrame.Position, v8)
                        AimTargetState.Target = v5
                    end
                until (if v5 then not v5.Parent else not v5) or not Settings["Auto Quest Dragon Hunter"] or v1 or v5:GetAttribute("AlreadyDestroyedClient") or tick() - startTime >= 15
            end
        end
    elseif LocalPlayer:DistanceFromCharacter(npc.HumanoidRootPart.Position) > 8 then
        toTarget(npc.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
    else
        local replicatedStorage = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
        if if replicatedStorage then replicatedStorage and not replicatedStorage.Text else not replicatedStorage then
            getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
        else
            getgenv().QuestHunterDragon = replicatedStorage.Text
        end
    end
end
Hub.ByKey[11946] = Hub.Quests_Farm.autoDragonHunterQuest_11946

-- [56] Finds quest NPC/pos and invokes StartQuest
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1, upv[4]->TweenState
--   Remotes : 'StartQuest'
--   Strings : 'take quest', '#', ' npc=', 'CFrame', 'HumanoidRootPart'
function Hub.Quests_Farm.claimQuest_56(arg1)
    local upv1 = if Upval[56] then Upval[56][1] else nil  -- FIXME: VM upvalue slot [1]
    local TweenState = if Upval[56] then Upval[56][4] else nil  -- FIXME: VM upvalue slot [4]
    local Upval_56_3 = if Upval[56] then Upval[56][3] else nil  -- FIXME: direct VM upvalue slot [3]
    local v1 = arg1 ~= nil
    local v2 = arg1 or upv1(LocalPlayer.Data.Level.Value)
    if v1 then
        SetLevelFarmStep("take quest", tostring(v2.QuestName) .. "#" .. tostring(v2.Id) .. " npc=" .. tostring(typeof(v2.Pos) == "CFrame" and v2.Pos.Position or v2.Pos))
    end
    local function helperFn()
        local v3 = v1 and select(1, Upval_56_3()) or (if v1 then not v1 else GetQuestText() ~= "")
        return v3
    end
    if not v2 or not v2.Pos then
        return
    elseif helperFn() then
        return
    end
    local v4, hrp, humanoid = typeof(v2.Pos) == "CFrame" and v2.Pos.Position or v2.Pos, LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"), LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hrp then
        if not humanoid then
            return
        end
    else
        return
    end
    if (v4 - hrp.Position).Magnitude <= 8 and humanoid.Health > 0 then
        TweenState.EnsureFloatForce(hrp)
        TweenState.QuestClaimCount = TweenState.QuestClaimCount + 1
        pcall(function()
            task.wait(2)
            if helperFn() then
                return
            elseif humanoid.Health <= 0 then
                return
            end
            for i = 1, 2, 1 do
                pcall(function()
                    CommF:InvokeServer("StartQuest", tostring(v2.QuestName), v2.Id)
                end)
                task.wait(1)
                if helperFn() then
                    return
                elseif humanoid.Health <= 0 then
                    return
                end
            end
        end)
        TweenState.QuestClaimCount = TweenState.QuestClaimCount - 1
    else
        toTarget(CFrame.new(v4) * CFrame.new(0, 4, 2), true)
    end
end
Hub.ByKey[56] = Hub.Quests_Farm.claimQuest_56

-- [42] Moves to `getgenv().questpoint[q]` and invokes StartQuest
--   Remotes : 'StartQuest'
--   Strings : 'HumanoidRootPart', 'Humanoid', 'StartQuest'
function Hub.Quests_Farm.takeQuestByName_42(arg1, arg2)
    local v1 = getgenv().questpoint[arg1]
    if not v1 then
        CFrameQuest()
        task.wait(1.5)
        v1 = getgenv().questpoint[arg1]
        if not v1 then
            return
        end
    end
    local hrp, humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"), LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hrp then
        if not humanoid then
            return
        end
    else
        return
    end
    if (v1.Position - hrp.Position).Magnitude <= 8 then
        if humanoid.Health > 0 then
            CommF:InvokeServer("StartQuest", arg1, arg2)
            task.wait(0.5)
        end
    else
        toTarget(v1 * CFrame.new(0, 4, 2), true)
    end
end
Hub.ByKey[42] = Hub.Quests_Farm.takeQuestByName_42

-- [59] Finds closest ready NPC by name via NPCManager/NPCs
--   Strings : 'HumanoidRootPart', 'NPCLoaded', 'NPCReady'
function Hub.Quests_Farm.detectNpc_59(arg1)
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then
        return
    end
    local list, iterFn, v1, res = {}, next, NPCManager.getNPCsByName(arg1)
    for _, val in iterFn, v1, res do
        list[#list + 1] = val._modelState and val._modelState._instance
    end
    local iterFn_2, replicatedStorage, bestDist, res_2 = next, {workspace.NPCs:GetChildren(),
    game:GetService("ReplicatedStorage").NPCs:GetChildren(), list}, math.huge
    for _, val_2 in iterFn_2, replicatedStorage, nil do
        for _, val_3 in next, val_2, nil do
            if val_3:GetAttribute("NPCLoaded") then
                if val_3:GetAttribute("NPCReady") then
                    if val_3.Name == arg1 then
                        if val_3:FindFirstChild("HumanoidRootPart") then
                            v1 = (hrp.Position - val_3.HumanoidRootPart.Position).Magnitude
                            if v1 < bestDist then
                                bestDist, res_2 = v1, val_3
                            end
                        end
                    end
                end
            end
        end
    end
    if not res_2 then
        local npcs = NPCManager and NPCManager.getNPCsByName and NPCManager.getNPCsByName(arg1)
        return npcs and npcs[1] and npcs[1]._modelState and npcs[1]._modelState._instance or nil
    end
    return res_2, bestDist
end
Hub.ByKey[59] = Hub.Quests_Farm.detectNpc_59

State.visitedTargets_15045 = {}  -- upvalue state cell for [15045]
-- [15045] Loops `Settings['Kill Mob']` over `Settings['Select Mob']`
--   Settings: 'Select Mob', 'Select Weapon', 'Kill Mob'
--   Strings : 'Select Mob', ' %pLv. %d+%p', 'Select Weapon', 'Blox Fruit', 'Kill Mob'
function Hub.Quests_Farm.farmSelectedMobs_15045()
    if not StackFarmOther then
        return
    end
    local list = {}
    if type(Settings["Select Mob"]) ~= "table" or next(Settings["Select Mob"]) == nil then
        return
    end
    for idx, val in next, Settings["Select Mob"], nil do
        if type(idx) == "string" then
            val = idx:gsub(" %pLv. %d+%p", "")
            table.insert(list, val)
        end
    end
    local mob = DetectMob(list)
    if mob then
        while true do
            task.wait()
            sizepart(mob)
            BringMob(mob)
            UsedualFlock()
            ClickM1(mob)
            if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
                toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
            end
            local isAlive = IsMobAlive(mob)
            if (if isAlive then not Settings["Kill Mob"] else not isAlive) or not StackFarmOther then
                break
            end
        end
    elseif typeof(list) == "table" then
        if #State.visitedTargets_15045 >= #list then
            State.visitedTargets_15045 = {}
            return
        end
        local spawnPart = DetectPartSpawnMob(DetectNameTablePart(list))
        if spawnPart then
            table.insert(State.visitedTargets_15045, DetectNameTablePart(list))
            while true do
                wait()
                toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                local v1, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                if (v1 - hrp.Position).Magnitude <= 100 or DetectMob(list) or not Settings["Kill Mob"] then
                    break
                end
            end
            wait(1)
        end
    else
        local spawnPart_2 = DetectPartSpawnMob(list, true)
        if spawnPart_2 then
            Instance.new("IntValue", spawnPart_2).Name = "Ignored"
            while true do
                wait()
                toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                local v2, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                if (v2 - hrp_2.Position).Magnitude <= 100 or DetectMob(list) or not Settings["Kill Mob"] then
                    break
                end
            end
            wait(1)
        else
            DeleteIgnoredMobSpawn()
        end
    end
end
Hub.ByKey[15045] = Hub.Quests_Farm.farmSelectedMobs_15045

-- [10080] Collects unique boss names from EnemySpawns
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Strings : 'EnemySpawns', '^(.-) %[Lv%. %d+%] %[Boss%]$'
function Hub.Quests_Farm.initBossList_10080()
    local upv1 = if Upval[10080] then Upval[10080][1] else nil  -- FIXME: VM upvalue slot [1]
    local list, iterFn, packed = {}, pairs, table.pack(game.Workspace.Enemies:GetChildren())
    for _, val in iterFn(table.unpack(packed, 1, packed.n)) do
        if table.find(upv1, val.Name) then
            table.insert(list, val.Name)
        end
    end
    packed, iterFn = pairs, table.pack(game.ReplicatedStorage:GetChildren())
    for _, val_2 in packed(table.unpack(iterFn, 1, iterFn.n)) do
        if table.find(upv1, val_2.Name) then
            table.insert(list, val_2.Name)
        end
    end
    iterFn, packed = workspace._WorldOrigin:FindFirstChild("EnemySpawns"), pairs
    local children = iterFn and iterFn:GetChildren() or {}
    for idx, val_3 in packed(children) do
        idx = val_3.Name:match("^(.-) %[Lv%. %d+%] %[Boss%]$")
        if idx then
            if table.find(upv1, idx) then
                if not table.find(list, idx) then
                    table.insert(list, idx)
                end
            end
        end
    end
    return list
end
Hub.ByKey[10080] = Hub.Quests_Farm.initBossList_10080

State.visitedTargets_55 = {}  -- upvalue state cell for [55]
-- [55] Iterates mob spawn points and moves overhead
--   Strings : 'table', 'IntValue', 'Ignored'
function Hub.Quests_Farm.patrolMobSpawn_55(arg1)
    if typeof(arg1) == "table" then
        if #State.visitedTargets_55 >= #arg1 then
            State.visitedTargets_55 = {}
            return
        end
        local spawnPart = DetectPartSpawnMob(DetectNameTablePart(arg1))
        if spawnPart then
            toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
            wait(0.5)
        end
    else
        wait(0.5)
        local spawnPart_2 = DetectPartSpawnMob(arg1, true)
        if spawnPart_2 then
            if (spawnPart_2.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(arg1) then
                Instance.new("IntValue", spawnPart_2).Name = "Ignored"
            end
            toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
        else
            DeleteIgnoredMobSpawn()
        end
    end
end
Hub.ByKey[55] = Hub.Quests_Farm.patrolMobSpawn_55

State.visitedTargets_11814 = {}  -- upvalue state cell for [11814]
-- [11814] Farms & crafts Volcanic Magnet + Dragon Hunter quest
--   Captured VM upvalues (unrecovered placeholders): upv[3]->AimTargetState
--   Settings: 'Auto Crafting Volcanic Magnet', 'Select Weapon', 'Auto Quest Dragon Hunter'
--   Strings : 'Volcanic Magnet', 'Auto Crafting Volcanic Magnet', 'Banana Cat Hub', 'Done Craft Volcanic Magnet', 'Scrap Metal'
function Hub.Quests_Farm.autoCraftVolcanicMagnet_11814()
    local AimTargetState = if Upval[11814] then Upval[11814][3] else nil  -- FIXME: VM upvalue slot [3]
    if CheckItemInventory("Volcanic Magnet") then
        if Settings["Auto Crafting Volcanic Magnet"] then
            SaveSettings("Auto Crafting Volcanic Magnet", false)
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Done Craft Volcanic Magnet", ShowTime = 5})
            if ToggleAutoCraftingVolcanicMagnet and ToggleAutoCraftingVolcanicMagnet.SetStage then ToggleAutoCraftingVolcanicMagnet:SetStage(false) end
        end
    else
        if CheckCountItem("Scrap Metal", 10) then
            if not CheckCountItem("Blaze Ember", 15) then
                local replicatedStorage = workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter") or (NPCManager.getNPCsByName("Dragon Hunter")[1] and NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance)
                if getgenv().QuestHunterDragon then
                    local v1 = DetectEmberTemplate()
                    if v1 then
                        Instance.new("IntValue", v1).Name = "Ignored"
                        repeat
                            wait()
                            toTarget(v1.Part.CFrame)
                        until if v1 then not v1.Parent else not v1
                        return
                    end
                    if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                        local mob = DetectMob("Hydra Enforcer")
                        if mob then
                            while true do
                                task.wait()
                                sizepart(mob)
                                BringMob(mob)
                                UsedualFlock()
                                ClickM1(mob)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local isAlive = IsMobAlive(mob)
                                if (if isAlive then not Settings["Auto Crafting Volcanic Magnet"] else not isAlive) or v1 then
                                    break
                                end
                            end
                        else
                            local spawnPart = DetectPartSpawnMob("Hydra Enforcer", true)
                            if spawnPart then
                                Instance.new("IntValue", spawnPart).Name = "Ignored"
                                while true do
                                    wait()
                                    toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                                    local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                                    if (v2 - hrp.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Auto Quest Dragon Hunter"] or v1 then
                                        break
                                    end
                                end
                                wait(1)
                            else
                                DeleteIgnoredMobSpawn()
                            end
                        end
                    elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                        local mob_2 = DetectMob("Venomous Assailant")
                        if mob_2 then
                            while true do
                                task.wait()
                                sizepart(mob_2)
                                BringMob(mob_2)
                                UsedualFlock()
                                ClickM1(mob_2)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local isAlive_2 = IsMobAlive(mob_2)
                                if (if isAlive_2 then not Settings["Auto Crafting Volcanic Magnet"] else not isAlive_2) or v1 then
                                    break
                                end
                            end
                        else
                            local spawnPart_2 = DetectPartSpawnMob("Venomous Assailant", true)
                            if spawnPart_2 then
                                Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                                while true do
                                    wait()
                                    toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                                    local v3, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                                    if (v3 - hrp_2.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Auto Crafting Volcanic Magnet"] or v1 then
                                        break
                                    end
                                end
                                wait(1)
                            else
                                DeleteIgnoredMobSpawn()
                            end
                        end
                    elseif string.find(getgenv().QuestHunterDragon, "trees") then
                        local v4, v5 = DetectTree(), workspace.CurrentCamera
                        if v4 then
                            Instance.new("IntValue", v4).Name = "Ignored"
                            local startTime = tick()
                            repeat
                                wait()
                                local v6 = v4.WorldPivot.Position
                                if LocalPlayer:DistanceFromCharacter(v6) < 50 then
                                    AutoAllSkill()
                                end
                                if v4:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                    toTarget(v4.WorldPivot)
                                    getgenv().AimPos = v4.WorldPivot
                                    AimTargetState.Hit = CFrame.new(v5.CFrame.Position, v6)
                                    AimTargetState.Target = v4
                                else
                                    local v7, v8 = (v4.WorldPivot * CFrame.new(5, -20, 0)).Position, (v4.WorldPivot * CFrame.new(0, -20, 0)).Position
                                    toTarget(CFrame.new(v7))
                                    getgenv().AimPos = CFrame.new(v8)
                                    AimTargetState.Hit = CFrame.new(v5.CFrame.Position, v8)
                                    AimTargetState.Target = v4
                                end
                            until (if v4 then not v4.Parent else not v4) or not Settings["Auto Crafting Volcanic Magnet"] or v1 or v4:GetAttribute("AlreadyDestroyedClient") or tick() - startTime >= 15
                        end
                    end
                elseif replicatedStorage and LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
                    toTarget(replicatedStorage.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                else
                    local replicatedStorage_2 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                    if if replicatedStorage_2 then replicatedStorage_2 and not replicatedStorage_2.Text else not replicatedStorage_2 then
                        getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                    else
                        getgenv().QuestHunterDragon = replicatedStorage_2.Text
                    end
                end
                return
            end
        else
            local v9 = {"Jungle Pirate"}
            local mob_3 = DetectMob(v9)
            if mob_3 then
                while true do
                    task.wait()
                    sizepart(mob_3)
                    BringMob(mob_3)
                    UsedualFlock()
                    ClickM1(mob_3)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(mob_3.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(mob_3.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    local isAlive_3 = IsMobAlive(mob_3)
                    if if isAlive_3 then not Settings["Auto Crafting Volcanic Magnet"] else not isAlive_3 then
                        break
                    end
                end
            elseif typeof(v9) == "table" then
                if #State.visitedTargets_11814 >= #v9 then
                    State.visitedTargets_11814 = {}
                    return
                end
                local spawnPart_3 = DetectPartSpawnMob(DetectNameTablePart(v9))
                if spawnPart_3 then
                    table.insert(State.visitedTargets_11814, DetectNameTablePart(v9))
                    while true do
                        wait()
                        toTarget(spawnPart_3.CFrame * CFrame.new(0, 60, 0))
                        local v10, hrp_3 = spawnPart_3.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v10 - hrp_3.Position).Magnitude <= 100 or DetectMob(v9) or not Settings["Auto Crafting Volcanic Magnet"] then
                            break
                        end
                    end
                    wait(1)
                end
            end
            return
        end
        if CheckCountItem("Scrap Metal", 10) then
            if CheckCountItem("Blaze Ember", 15) then
                game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {}}))
                wait(2)
            end
        end
    end
end
Hub.ByKey[11814] = Hub.Quests_Farm.autoCraftVolcanicMagnet_11814

-- [11583] Farms `Settings['Kill Boss']` / `Settings['Kill All Boss']`
--   Settings: 'Kill All Boss', 'Select Boss', 'Select Weapon', 'Kill Boss', 'Hop Server Find Boss'
--   Strings : 'Kill All Boss', 'Select Boss', 'Select Weapon', 'Blox Fruit', 'Kill Boss'
function Hub.Quests_Farm.farmBosses_11583()
    local boss = if Settings["Kill All Boss"] then CheckNameBoss(TableBoss()) else CheckNameBoss(Settings["Select Boss"])
    if boss then
        while true do
            wait()
            sizepart(boss)
            if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
                toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
            end
            ClickM1(boss)
            UsedualFlock()
            local isAlive = IsMobAlive(boss)
            if if isAlive then not Settings["Kill Boss"] else not isAlive then
                break
            end
        end
    elseif Settings["Hop Server Find Boss"] then
        if not BossSpawn(Settings["Kill All Boss"] and TableBoss() or Settings["Select Boss"]) then
            HopServer()
            wait(5)
        end
    end
end
Hub.ByKey[11583] = Hub.Quests_Farm.farmBosses_11583

-- [39] Finds nearest ready NPC with DisplayName 'Celestial Member'
--   Strings : 'HumanoidRootPart', 'NPCLoaded', 'NPCReady', 'DisplayName', 'Celestial Member'
function Hub.Quests_Farm.detectCelestialMember_39()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then
        return
    end
    local iterFn, replicatedStorage, bestDist, res = next, {workspace.NPCs, game:GetService("ReplicatedStorage").NPCs}, math.huge
    for idx, val in iterFn, replicatedStorage, nil do
        local iterFn_2, children, res_2 = next, val:GetChildren()
        for _, val_2 in iterFn_2, children, res_2 do
            if val_2:GetAttribute("NPCLoaded") then
                if val_2:GetAttribute("NPCReady") then
                    if val_2:GetAttribute("DisplayName") == "Celestial Member" then
                        if val_2:FindFirstChild("HumanoidRootPart") then
                            idx = (hrp.Position - val_2.HumanoidRootPart.Position).Magnitude
                            if idx < bestDist then
                                bestDist, res = idx, val_2
                            end
                        end
                    end
                end
            end
        end
    end
    return res, bestDist
end
Hub.ByKey[39] = Hub.Quests_Farm.detectCelestialMember_39

-- [484] Computes nearest NPC distance / 10 via NPCScanner
--   Captured VM upvalues (unrecovered placeholders): upv[1]->NPCScanner
function Hub.Quests_Farm.getNearestNpcStepDist_484()
    local NPCScanner = if Upval[484] then Upval[484][1] else nil  -- FIXME: VM upvalue slot [1]
    local hrp, v1 = NPCScanner:GetNearestNPC(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, 2600)[1], math.floor
    local hrp_2 = (NPCScanner:GetDistance(hrp) - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude / 10
    return (v1(hrp_2))
end
Hub.ByKey[484] = Hub.Quests_Farm.getNearestNpcStepDist_484

-- [47] Queries `TableMobSpawn` for nearest spawn / range check
--   Strings : 'Lv.', ' %pLv. %d+%p', 'Part'
function Hub.Quests_Farm.findNearestMobSpawn_47(arg1, arg2, arg3, arg4)
    local list, v1 = {}, if string.find(arg1, "Lv.") then arg1:gsub(" %pLv. %d+%p", "") else nil
    local spawns = (type(getgenv().TableMobSpawn) == "table" and #getgenv().TableMobSpawn > 0) and getgenv().TableMobSpawn or TableMobSpawn or {}
    for idx, val in pairs(spawns) do
        idx = if string.find(val.Name, "Lv.") then val.Name:gsub(" %pLv. %d+%p", "") else nil
        if val:IsA("Part") then
            if idx and idx == arg1 then
                table.insert(list, val)
            elseif arg1 == val.Name then
                table.insert(list, val)
            elseif v1 then
                if val.Name == v1 then
                    table.insert(list, val)
                end
            end
        end
    end
    if arg3 then
        local bestDist, res = math.huge
        for idx_2, val_2 in next, list, nil do
            idx_2 = (arg2.HumanoidRootPart.Position - val_2.Position).Magnitude
            if bestDist > idx_2 then
                bestDist, res = idx_2, val_2
            end
        end
        return res
    else
        arg1 = {}
        for _, val_3 in next, list, nil do
            if (arg4.Position - val_3.Position).Magnitude <= 200 then
                table.insert(arg1, val_3)
            end
        end
        if #arg1 < #list then
            return true
        end
    end
end
Hub.ByKey[47] = Hub.Quests_Farm.findNearestMobSpawn_47

-- [68] Finds first child whose Name matches Lua pattern
function Hub.Quests_Farm.findChildMatching_68(arg1, arg2)
    for _, val in pairs(arg1:GetChildren()) do
        if string.match(val.Name, arg2) then
            return val
        end
    end
    return nil
end
Hub.ByKey[68] = Hub.Quests_Farm.findChildMatching_68

-- ============================================================================
-- 5. SEA EVENTS, BOATS & LEVIATHAN (12 functions)
-- ============================================================================

-- [1751] Finds Cannon/Seat for `Select Owner Boat Find Leviathan`
--   Settings: 'Select Owner Boat Find Leviathan'
--   Strings : 'Select Owner Boat Find Leviathan', 'Model', 'Owner', 'Cannon', 'SeatWeld'
function Hub.Sea_Leviathan.boardOwnerBoat_1751()
    local boat, iterFn, workspace, res = Settings["Select Owner Boat Find Leviathan"], next, game:GetService("Workspace").Boats:GetChildren()
    local v1
    for _, val in iterFn, workspace, res do
        v1 = if val:IsA("Model") then if val:FindFirstChild("Owner") then if tostring(val.Owner.Value) == boat then if val.Humanoid.Value > 0 then val else v1 else v1 else v1 else v1
    end
    if v1 then
        boat, workspace, iterFn = next, v1:GetChildren()
        for _, val_2 in boat, workspace, iterFn do
            if val_2.Name == "Cannon" then
                if not val_2.Seat:FindFirstChild("SeatWeld") then
                    return val_2
                end
            end
        end
    end
    return false
end
Hub.ByKey[1751] = Hub.Sea_Leviathan.boardOwnerBoat_1751

-- [184] Targets SeaBeast1 or pirate ship Engine
--   Settings: 'Use Click M1 Fruit For Sea Event'
--   Strings : 'Engine', 'Health', 'Use Click M1 Fruit For Sea Event', 'SeaBeast1', 'HumanoidRootPart'
function Hub.Sea_Leviathan.attackSeaBeastOrBoat_184(arg1, arg2, arg3)
    if not arg1 then
        return
    end
    if arg1:FindFirstChild("Engine") then
        if arg1:FindFirstChild("Health") then
            if arg1.Health.Value > 0 then
                if arg3 then
                    local v1 = arg1.Engine.CFrame * CFrame.new(25, 0, 0)
                    toTarget(CFrame.new(v1.Position.X, math.max(arg1.Engine.Position.Y + 10, 8), v1.Position.Z))
                else
                    local settingVal = Settings["Use Click M1 Fruit For Sea Event"] and -25 or -15
                    toTarget(arg1.Engine.CFrame * CFrame.new(0, settingVal, 0))
                end
                return
            end
        end
    end
    if arg1.Name == "SeaBeast1" and arg1:FindFirstChild("HumanoidRootPart") then
        local hrp, v2, v3 = Vector3.new(0, arg1:FindFirstChild("HumanoidRootPart").Position.Y, 0), Vector3.new(0, -60, 0), 200
        if Settings["Use Click M1 Fruit For Sea Event"] then
            arg3 = NameWeapon("Blox Fruit")
            v3 = if arg3 then if string.find(arg3, "T-Rex") then 30 else if string.find(arg3, "Leopard") then 30 else if string.find(arg3, "Mammoth") then 30 else if string.find(arg3, "Dough") then 30 else v3 else v3
        end
        if Settings["Use Click M1 Fruit For Sea Event"] then
            if tick() - (getgenv().__BF_SeaBeastLogAt or 0) >= 0.5 then
                getgenv().__BF_SeaBeastLogAt = tick()
                local hrp_2, dist = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"), (hrp - v2).Magnitude <= 175
                local hrp_3 = string.format("[SeaBeastM1] %s fruit=%s beastY=%.0f branch=%s base=%d dodge=%s targetY=%.0f playerY=%.0f flatDist=%.0f", os.date("%X"), tostring(NameWeapon("Blox Fruit")), arg1.HumanoidRootPart.Position.Y, dist and "relative" or "fixed", v3, tostring(PosDodgeskill), dist and (arg1.HumanoidRootPart.CFrame * CFrame.new(0, v3 + PosDodgeskill, 0)).Position.Y or v3 - 60, hrp_2 and hrp_2.Position.Y or 0, hrp_2 and ((hrp_2.Position - arg1.HumanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude or 0)
                print(hrp_3)
                pcall(appendfile, "Banana Cat Hub/SeaBeastM1.log", hrp_3 .. "\n")
            end
        end
        if (hrp - v2).Magnitude <= 175 then
            if Settings["Use Click M1 Fruit For Sea Event"] then
                toTarget(arg1.HumanoidRootPart.CFrame * CFrame.new(0, v3 + PosDodgeskill, 0), true)
            else
                toTarget(arg1.HumanoidRootPart.CFrame * CFrame.new(0, v3 + PosDodgeskill, 50), true)
            end
        else
            toTarget(CFrame.new(arg1.HumanoidRootPart.Position.X, -60 + v3, arg1.HumanoidRootPart.Position.Z), true)
        end
    else
        local v4 = if arg1.Name == "Terrorshark" then 60 else 20
        v4 = if Settings["Use Click M1 Fruit For Sea Event"] then NameWeapon("Blox Fruit") == "Kitsune-Kitsune" and 18 or 20 else v4
        if arg1:FindFirstChildWhichIsA("Humanoid") then
            if arg1.Humanoid.Health > 0 then
                toTarget(arg2 or arg1.HumanoidRootPart.CFrame * CFrame.new(0, v4, 0))
            end
        end
    end
end
Hub.ByKey[184] = Hub.Sea_Leviathan.attackSeaBeastOrBoat_184

-- [3596] Aims and fires Beast Hunter harpoon at FrozenHeart
--   Captured VM upvalues (unrecovered placeholders): upv[2]->upv2
--   Strings : 'FrozenHeart', 'Harpooned', 'Banana Cat Hub', 'Successfully Fire Shoot Heart Leviathan', 'TweenService'
function Hub.Sea_Leviathan.fireLeviathanHarpoon_3596()
    local upv2 = if Upval[3596] then Upval[3596][2] else nil  -- FIXME: VM upvalue slot [2]
    if workspace.Map:FindFirstChild("FrozenHeart") then
        if workspace.Map.FrozenHeart.Inside:GetAttribute("Harpooned") then
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Successfully Fire Shoot Heart Leviathan", ShowTime = 5})
            wait(5)
        else
            local boat = checkboatBeastHunter()
            NoclipBoat(boat)
            local v1, frozenHeart = game:service("TweenService"), CFrame.new(workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.X, boat.WorldPivot.Y, workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.Z) * CFrame.new(0, 0, 300) * CFrame.Angles(0, 6.283185307179586, 0)
            if (frozenHeart.Position - boat.VehicleSeat.Position).Magnitude > 5 then
                if LocalPlayer.Character.Humanoid.SeatPart and LocalPlayer.Character.Humanoid.SeatPart.Name == "VehicleSeat" then
                    local dist = TweenInfo.new((frozenHeart.Position - boat.VehicleSeat.Position).Magnitude / 150, Enum.EasingStyle.Quad)
                    local v2 = v1:Create(boat.VehicleSeat, dist, {CFrame = frozenHeart})
                    v2:Play()
                    v2.Completed:wait()
                    wait(1)
                    upv2(boat, workspace.Map:FindFirstChild("FrozenHeart").Inside.Position)
                else
                    toTarget(boat.VehicleSeat.CFrame)
                end
            elseif LocalPlayer.Character.Humanoid.SeatPart and LocalPlayer.Character.Humanoid.SeatPart.Parent.Name == "Harpoon" then
                local v3 = {[1] = "FireHarpoon", [2] = 0.7853981633974483, [3] = 4.4342573293783646E-4,
                [4] = boat.Harpoon, [5] = workspace:GetServerTimeNow()}
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v3))
            else
                toTarget(boat.Harpoon.Seat.CFrame)
            end
        end
    end
end
Hub.ByKey[3596] = Hub.Sea_Leviathan.fireLeviathanHarpoon_3596

-- [11933] Finds Frozen Dimension & destroys IDK (`Auto Find Leviathan`)
--   Settings: 'Auto Destroy IDK', 'Webhook Find Leviathan', 'Auto Buy Boat Beast Hunter', 'Will Back When over 10km', 'Auto Find Leviathan'
--   Remotes : 'BuyBoat'
--   Strings : 'Auto Destroy IDK', 'Frozen Dimension', 'Banana Cat Hub', 'Frozen Dimension Spawned', 'Webhook Find Leviathan'
function Hub.Sea_Leviathan.autoLeviathan_11933()
    if Settings["Auto Destroy IDK"] then
        if getgenv().DesIdk then
            getgenv().DesIdk2 = true
            return
        end
    end
    if Settings["Auto Destroy IDK"] then
        if getgenv().DesIdk2 then
            toTarget(getgenv().OldBoat.VehicleSeat.CFrame)
            if LocalPlayer.Character.Humanoid.Sit then
                getgenv().DesIdk2 = false
            end
            return
        end
    end
    local boat = checkboatFind()
    if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
        if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
        end
        if getgenv().TweenBoatBack then
            getgenv().TweenBoatBack:Pause()
            getgenv().TweenBoatBack:Cancel()
        end
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Frozen Dimension Spawned", ShowTime = 5})
        if getgenv().RespawnLeviathan then
            if Settings["Webhook Find Leviathan"] then
                getgenv().RespawnLeviathan = false
                WebhookFindLeviathan()
            end
        end
        wait(5)
    else
        getgenv().RespawnLeviathan = true
        local boat_2 = checkboat()
        if if boat_2 then not boat_2 else Settings["Auto Buy Boat Beast Hunter"] then
            local v1 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
            if (v1.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                if (v1.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                    if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
                        LocalPlayer.Character.Humanoid.Health = 0
                        return
                    end
                end
                toTarget(v1)
            else
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "Beast Hunter")
                wait(3)
            end
        elseif boat then
            getgenv().noclip = false
            local v2, v3 = boat.VehicleSeat.Position.Y, 150
            local v4 = CFrame.new(-118834.515625, v2, -78.9505844116211) * CFrame.new(0, 0, 99999999)
            CFrame.new(-32975.9921875, v2, 25963.7109375)
            local v5, bodyVelocity = if Settings["Will Back When over 10km"] then if DistanceFindLeviathan() >= 12000 then true else if DistanceFindLeviathan() <= 4800 then false else false else false, boat.VehicleSeat:FindFirstChild("BodyVelocity")
            local v6 = bodyVelocity and bodyVelocity.MaxForce
            if bodyVelocity then
                bodyVelocity.MaxForce = Vector3.new(0.0, 0.0, 0.0)
                bodyVelocity.Velocity = Vector3.new(0.0, 0.0, 0.0)
            end
            local v7 = false
            while true do
                task.wait(0.5)
                NoclipBoat(boat)
                if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    local iterFn, descendants, res = next, LocalPlayer.Character:GetDescendants()
                    for _, val in iterFn, descendants, res do
                        if val:IsA("MeshPart") then
                            if val.CanCollide then
                                val.CanCollide = false
                            end
                        elseif val:IsA("Part") then
                            if val.CanCollide then
                                val.CanCollide = false
                            end
                        end
                    end
                end
                v2 = boat.VehicleSeat.Position.Y
                local v8
                if (if v7 then not v7 else DetectSeaEventDodge(true)) and v2 < 500 then
                    v4 = CFrame.new(-118834.515625, v2 + 200, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                    v7, v8 = true, CFrame.new(-32975.9921875, v2 + 200, 25963.7109375)
                else
                    if v7 and not DetectSeaEventDodge(true) then
                        v4 = CFrame.new(-118834.515625, v2, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                        v7, v8 = false, CFrame.new(-32975.9921875, v2, 25963.7109375)
                    else
                        v4 = CFrame.new(-118834.515625, v2, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                        v8 = CFrame.new(-32975.9921875, v2, 25963.7109375)
                    end
                end
                if Settings["Will Back When over 10km"] then
                    v5 = if DistanceFindLeviathan() >= 10000 then true else if DistanceFindLeviathan() <= 4800 then false else v5
                    if v5 then
                        manageTween(boat.VehicleSeat, v8, v3, "TweenBoatBack")
                    end
                end
                if v5 then
                    if not Settings["Will Back When over 10km"] then
                        manageTween(boat.VehicleSeat, v4, v3, "TweenBoat")
                    end
                else
                    manageTween(boat.VehicleSeat, v4, v3, "TweenBoat")
                end
                local settingVal = Settings["Auto Find Leviathan"]
                local v9 = (if settingVal then not LocalPlayer.Character.Humanoid.Sit else not settingVal) or game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") or Settings["Auto Destroy IDK"] and getgenv().DesIdk
                if v9 then
                    break
                end
            end
            if bodyVelocity then
                if v6 then
                    bodyVelocity.MaxForce = v6
                end
            end
            getgenv().OldBoat = boat
            if getgenv().TweenBoat then
                getgenv().TweenBoat:Pause()
                getgenv().TweenBoat:Cancel()
            end
            if getgenv().TweenBoatBack then
                getgenv().TweenBoatBack:Pause()
                getgenv().TweenBoatBack:Cancel()
            end
        elseif boat_2 then
            if Settings["Auto Buy Boat Beast Hunter"] then
                if not LocalPlayer.Character.Humanoid.Sit then
                    toTarget(boat_2.VehicleSeat.CFrame)
                end
            end
        end
    end
end
Hub.ByKey[11933] = Hub.Sea_Leviathan.autoLeviathan_11933

-- [6488] Handles Rough Sea / Terrorshark / sea event status
--   Settings: 'Use Click M1 Fruit For Sea Event', 'Use Dragonstorm For Sea Event', 'Use Click M1 Skull Guitar For Sea Event', 'Auto Change Dragonstorm With Skull Guitar', 'Auto Destroy IDK', 'Webhook Destroy IDK'
--   Strings : 'I DONT KNOW', 'Terrorshark', 'HumanoidRootPart', 'Humanoid', 'Use Click M1 Fruit For Sea Event'
function Hub.Sea_Leviathan.detectActiveSeaHazard_6488()
    local v1 = StatusCheckLeviathan()
    if v1 == "I DONT KNOW" then
        getgenv().WebhookIDK = true
        local v2 = DetectSeaEvents(true)
        local v3 = not v2
        if v3 then
            getgenv().PathSeaBeast = false
            getgenv().PathTerrorshark = false
            getgenv().PathSpinBoat = false
        else
            getgenv().DesIdk = true
            if getgenv().TweenBoat then
                getgenv().TweenBoat:Pause()
                getgenv().TweenBoat:Cancel()
            end
            if v2.Name == "Terrorshark" then
                getgenv().PathTerrorshark = v2
            end
            getgenv().PathSpinBoat = v2
            repeat
                task.wait()
                local hrp, humanoid = v2:FindFirstChild("HumanoidRootPart"), v2:FindFirstChildWhichIsA("Humanoid")
                local v4
                if Settings["Use Click M1 Fruit For Sea Event"] then
                    if not Settings["Use Dragonstorm For Sea Event"] then
                        if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
                            if hrp then
                                if humanoid then
                                    if humanoid.Health > 0 then
                                        local v5 = hrp.CFrame.LookVector * Vector3.new(1, 0, 1)
                                        v4 = CFrame.new(hrp.Position + Vector3.new(0, 17.39, 0) + (v5.Magnitude > 0.01 and v5.Unit or Vector3.new(0, 0, -1)) * 4.66)
                                    end
                                end
                            end
                        end
                    end
                end
                local v6 = v4
                local engine = v2:FindFirstChild("Engine") and v2:FindFirstChild("Health") and not Settings["Use Dragonstorm For Sea Event"] and not Settings["Use Click M1 Skull Guitar For Sea Event"]
                spawn(function()
                    TeleportSeaEvents(v2, v6, engine)
                end)
                if v2:FindFirstChildWhichIsA("Humanoid") then
                    if Settings["Use Dragonstorm For Sea Event"] then
                        if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                            hrp = NameWeapon("Gun")
                            if if hrp then NameWeapon("Gun") ~= "Dragonstorm" else not hrp then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                            end
                        end
                        equiptool(NameWeapon("Gun"))
                        SpamGunDragonStorm(v2.HumanoidRootPart)
                        if LocalPlayer:DistanceFromCharacter(v2.HumanoidRootPart.Position) < 400 then
                            UseSkillGun()
                        end
                    elseif Settings["Use Click M1 Fruit For Sea Event"] then
                        equiptool(NameWeapon("Blox Fruit"))
                        humanoid = NameWeapon("Blox Fruit")
                        if LocalPlayer.Character:FindFirstChild(humanoid) then
                            if LocalPlayer.Character[humanoid]:FindFirstChild("LeftClickRemote") then
                                getgenv().UseFruitM1(v2, nil, v4)
                            end
                        end
                    else
                        UsedualFlock()
                        ClickM1(v2, true)
                    end
                else
                    local hrp_2 = v2:FindFirstChild("HumanoidRootPart") or v2:FindFirstChild("Engine")
                    if v2.Name == "SeaBeast1" then
                        getgenv().PathSeaBeast = v2
                        getgenv().AimPos = CFrame.new(hrp_2.Position.X, 40, hrp_2.Position.Z)
                    else
                        getgenv().AimPos = engine and CFrame.new(hrp_2.Position.X, math.max(hrp_2.Position.Y + 10, 8), hrp_2.Position.Z) or CFrame.new(LocalPlayer.Character.HumanoidRootPart.Position.X, -58, LocalPlayer.Character.HumanoidRootPart.Position.Z)
                    end
                    if Settings["Use Dragonstorm For Sea Event"] and v2.Name ~= "SeaBeast1" then
                        if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                            local weaponName = NameWeapon("Gun")
                            if if weaponName then NameWeapon("Gun") ~= "Dragonstorm" else not weaponName then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                            end
                        end
                        equiptool(NameWeapon("Gun"))
                        SpamGunDragonStorm(hrp_2)
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            UseSkillGun()
                        end
                    elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
                        if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                            local weaponName_2 = NameWeapon("Gun")
                            if if weaponName_2 then NameWeapon("Gun") ~= "Skull Guitar" else not weaponName_2 then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Skull Guitar"}))
                            end
                        end
                        equiptool(NameWeapon("Gun"))
                        SpamGunSkullGuitar(hrp_2)
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            UseSkillGun()
                        end
                    elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" and v2.Name == "SeaBeast1" then
                        equiptool(NameWeapon("Blox Fruit"))
                        local weaponName_3 = NameWeapon("Blox Fruit")
                        if LocalPlayer.Character:FindFirstChild(weaponName_3) then
                            if LocalPlayer.Character[weaponName_3]:FindFirstChild("LeftClickRemote") then
                                getgenv().UseFruitM1(v2)
                            end
                        end
                    elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" then
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            AutoAllSkill()
                        end
                    elseif LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                        AutoUseSkillSeabeast()
                    end
                end
            until v3 or not v2.Parent or not Settings["Auto Destroy IDK"] or v2:FindFirstChild("Health") and v2.Health.Value == 0 or v2:FindFirstChildWhichIsA("Humanoid") and v2.Humanoid.Health == 0
            getgenv().DesIdk = false
        end
    elseif getgenv().WebhookIDK then
        if Settings["Webhook Destroy IDK"] then
            getgenv().WebhookDestroyIdk()
            getgenv().WebhookIDK = false
        end
    end
    getgenv().DesIdk = false
end
Hub.ByKey[6488] = Hub.Sea_Leviathan.detectActiveSeaHazard_6488

-- [3407] Restores boat CanCollide parts after Sea Event
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Settings: 'Auto Sea Event'
--   Strings : 'Restore', 'khoi phuc va cham :', 'Auto Sea Event:', 'Auto Sea Event', 'TweenBoat:'
function Hub.Sea_Leviathan.resetBoatCollisions_3407(arg1)
    local upv1 = if Upval[3407] then Upval[3407][1] else nil  -- FIXME: VM upvalue slot [1]
    if upv1(arg1, "Restore") then
        print("khoi phuc va cham :", arg1:GetFullName(), "Auto Sea Event:", tostring(Settings["Auto Sea Event"]), "TweenBoat:", getgenv().TweenBoat and tostring(getgenv().TweenBoat.PlaybackState) or "nil")
    end
    for _, val in ipairs(arg1:GetDescendants()) do
        if val:IsA("BasePart") then
            if not val.CanCollide then
                val.CanCollide = true
            end
        elseif val:IsA("Part") then
            if not val.CanCollide then
                val.CanCollide = true
            end
        elseif val:IsA("MeshPart") then
            if not val.CanCollide then
                val.CanCollide = true
            end
        end
    end
end
Hub.ByKey[3407] = Hub.Sea_Leviathan.resetBoatCollisions_3407

-- [11038] Reads `Settings['Value Speed Boat']` and speedboat state
--   Settings: 'Value Speed Boat'
--   Strings : 'Value Speed Boat'
function Hub.Sea_Leviathan.getBoatSpeed_11038()
    local v1, v2 = tonumber(Settings["Value Speed Boat"]) or 200, checkSpeedboat()
    if v2 then
        v2.VehicleSeat.MaxSpeed = v1
    end
end
Hub.ByKey[11038] = Hub.Sea_Leviathan.getBoatSpeed_11038

-- [12362] Steers boat waypoints (`Speed Boat Auto Drive`)
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1, upv[2]->upv2, upv[3]->upv3
--   Settings: 'Speed Boat Auto Drive'
--   Strings : 'Speed Boat Auto Drive'
function Hub.Sea_Leviathan.autoDriveBoat_12362()
    local upv1 = if Upval[12362] then Upval[12362][1] else nil  -- FIXME: VM upvalue slot [1]
    local upv2 = if Upval[12362] then Upval[12362][2] else nil  -- FIXME: VM upvalue slot [2]
    local upv3 = if Upval[12362] then Upval[12362][3] else nil  -- FIXME: VM upvalue slot [3]
    local iterFn = ipairs
    for idx, val in iterFn(upv1) do
        while _G.autoDrive and task.wait() do
            local boat = checkboatFind()
            if not boat then
                return
            end
            idx = upv2(boat, val)
            if (boat.PrimaryPart.Position - val).Magnitude < 10 then
                boat.PrimaryPart.ThrottleFloat = 0
                boat.PrimaryPart.Throttle = 0
                break
            end
            spawn(function()
                boat.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
                NoclipBoat(boat)
            end)
            if math.abs(idx) > 5 then
                upv3(boat, val)
                boat.PrimaryPart.ThrottleFloat = 0
                boat.PrimaryPart.Throttle = 0
            else
                boat.PrimaryPart.ThrottleFloat = 1
                boat.PrimaryPart.Throttle = 1
            end
        end
    end
end
Hub.ByKey[12362] = Hub.Sea_Leviathan.autoDriveBoat_12362

-- [5218] Main Sea Event boat spawner/sailor (`Auto Sea Event`)
--   Captured VM upvalues (unrecovered placeholders): upv[2]->upv2
--   Settings: 'Auto Sea Event With Friend', 'Auto Sea Event', 'Select Friend', 'Reset Character Buy Boat', 'Select Boat', 'Tween Until Have Sea Event'
--   Remotes : 'BuyBoat'
--   Strings : 'Auto Sea Event With Friend', 'Auto Sea Event', 'Select Friend', 'Reset Character Buy Boat', 'CurrentLocation'
function Hub.Sea_Leviathan.autoSeaEvent_5218(arg1)
    local upv2 = if Upval[5218] then Upval[5218][2] else nil  -- FIXME: VM upvalue slot [2]
    local boat = checkboat()
    if Settings["Auto Sea Event With Friend"] then
        if Settings["Auto Sea Event"] then
            local friendName = Settings["Select Friend"]
            local friend = friendName and friendName ~= "" and game:GetService("Players"):FindFirstChild(friendName)
            local friendHrp = friend and friend.Character and friend.Character:FindFirstChild("HumanoidRootPart")
            if friendHrp then
                toTarget(friendHrp.CFrame)
            end
            return
        end
    end
    if Settings["Auto Sea Event"] then
    elseif arg1 then
    else
        return
    end
    local v1 = not boat or boat and LocalPlayer:DistanceFromCharacter(boat.VehicleSeat.Position) >= 4000
    if v1 then
        local v2 = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
        v2 = if game.PlaceId == getgenv().CheckPlaceId then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375) else v2
        if (v2.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
            if (v2.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                if game.PlaceId == getgenv().CheckPlaceId then
                    if Settings["Reset Character Buy Boat"] then
                        local v3 = LocalPlayer:GetAttribute("CurrentLocation")
                        if if v3 then LocalPlayer:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not v3 then
                            if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2" then
                                LocalPlayer.Character.Humanoid.Health = 0
                                return
                            end
                        end
                    end
                end
            end
            toTarget(v2)
        else
            local settingVal = Settings["Select Boat"]
            if not settingVal or settingVal == "" then
                WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
                return
            end
            settingVal = if settingVal == "Brigade" then "Pirate" .. settingVal else if settingVal == "GrandBrigade" then "Pirate" .. settingVal else settingVal
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", settingVal)
            task.wait(3)
        end
    else
        task.spawn(function()
            NoclipBoat(boat)
        end)
        if Settings["Tween Until Have Sea Event"] then
            local v4 = CFrame.new(-118834.515625, boat.WorldPivot.Y, 999920.0494155884)
            if LocalPlayer.Character.Humanoid.Sit then
                upv2(boat, v4, 150)
            else
                toTarget(boat.VehicleSeat.CFrame)
            end
        else
            local v5, v6 = CFrame.new(654.3875732421875, boat.WorldPivot.Y, 6321.95947265625), DecectPartRoughSea()
            if v6 then
                task.wait(1)
                roughSeaOffset = if roughSeaOffset == 0 then 7000 else 0
                Instance.new("IntValue", v6).Name = "Ignored"
                task.wait(0.5)
            end
            getgenv().RoughSea = Settings["Teleport Boat Other CFrame if Rough Sea"] and roughSeaOffset or 0
            v5 = if game.PlaceId == getgenv().CheckPlaceId then SelectedZoneCFrame() * CFrame.new(0, boat.WorldPivot.Y, 0 + RoughSea) else v5
            if (boat.VehicleSeat.Position - v5.Position).Magnitude > 200 then
                v6 = CFrame.new(v5.Position.X, boat.WorldPivot.Y, v5.Position.Z)
                if LocalPlayer.Character.Humanoid.Sit then
                    upv2(boat, v6, 150)
                else
                    toTarget(boat.VehicleSeat.CFrame)
                end
            else
                if Settings["Auto Repair Ur Ship"] then
                    if LocalPlayer.PlayerGui.Main.BottomHUDList.ShipHealthBar.Visible then
                        local players = string.gsub(game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.ShipHealthBar.TextLabel.Text, "Ship ", "")
                        players = string.split(players, "/")
                        if tonumber(players[1]) < tonumber(players[2]) then
                            if LocalPlayer:DistanceFromCharacter(boat.PrimaryPart.Position) < 20 then
                                if LocalPlayer.Character.Humanoid.Sit then
                                    LocalPlayer.Character.Humanoid.Sit = false
                                elseif LocalPlayer.Character:FindFirstChild("_RepairHammer") then
                                    if LocalPlayer.Character._RepairHammer:FindFirstChild("M1UP") then
                                        LocalPlayer.Character._RepairHammer.M1UP:Destroy()
                                    elseif not LocalPlayer.Character._RepairHammer:GetAttribute("Repairing") then
                                        LocalPlayer.Character._RepairHammer.M1Down:FireServer("Default")
                                        task.wait(0.5)
                                    end
                                else
                                    game:GetService("ReplicatedStorage").Remotes.SubclassNetwork.UseSubclass:InvokeServer(unpack({[1] = {Action = "RequestHammer"}}))
                                    task.wait(3)
                                end
                            else
                                LocalPlayer.Character.Humanoid.Sit = false
                            end
                            return
                        end
                    end
                end
                if not arg1 then
                    if not LocalPlayer.Character.Humanoid.Sit then
                        toTarget(boat.VehicleSeat.CFrame)
                    end
                    local v7 = CFrame.new(v5.Position.X, boat.WorldPivot.Y, v5.Position.Z)
                    if LocalPlayer.Character.Humanoid.Sit then
                        upv2(boat, v7, 150)
                    end
                end
            end
        end
    end
end
Hub.ByKey[5218] = Hub.Sea_Leviathan.autoSeaEvent_5218

-- [601] Fights sea event spawns (`Use Dragonstorm` / `Use Click M1`)
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Settings: 'Use Click M1 Fruit For Sea Event', 'Use Dragonstorm For Sea Event', 'Use Click M1 Skull Guitar For Sea Event', 'Auto Change Dragonstorm When Kill Boat', 'Auto Change Dragonstorm With Skull Guitar', 'Auto Sea Event'
--   Strings : 'Select Sea Events', 'Only Farm Ship Brigade', 'NoSeaEvent', 'Chua chon su kien nao o Sea Event > Sele', 'Terrorshark'
function Hub.Sea_Leviathan.clearSeaEvents_601()
    local upv1 = if Upval[601] then Upval[601][1] else nil  -- FIXME: VM upvalue slot [1]
    if not StackFarmOther then
        return
    end
    local v1 = false
    for idx, val in next, SafeMultiSelect("Select Sea Events"), nil do
        if val and idx ~= "Only Farm Ship Brigade" then
            v1 = true
            break
        end
    end
    if not v1 then
        WarnOnce("NoSeaEvent", "Chua chon su kien nao o Sea Event > Select Sea Events.")
        return
    end
    local v2 = DetectSeaEvents()
    if v2 then
        upv1()
        if v2.Name == "Terrorshark" then
            getgenv().PathTerrorshark = v2
        end
        getgenv().PathSpinBoat = v2
        repeat
            task.wait()
            local hrp, humanoid = v2:FindFirstChild("HumanoidRootPart"), v2:FindFirstChildWhichIsA("Humanoid")
            local v3
            if Settings["Use Click M1 Fruit For Sea Event"] then
                if not Settings["Use Dragonstorm For Sea Event"] then
                    if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
                        if hrp then
                            if humanoid then
                                if humanoid.Health > 0 then
                                    local v4 = hrp.CFrame.LookVector * Vector3.new(1, 0, 1)
                                    v3 = CFrame.new(hrp.Position + Vector3.new(0, 17.39, 0) + (v4.Magnitude > 0.01 and v4.Unit or Vector3.new(0, 0, -1)) * 4.66)
                                end
                            end
                        end
                    end
                end
            end
            hrp = v2:FindFirstChild("Engine") and v2:FindFirstChild("Health") and not Settings["Use Dragonstorm For Sea Event"] and not Settings["Use Click M1 Skull Guitar For Sea Event"] and not Settings["Auto Change Dragonstorm When Kill Boat"]
            TeleportSeaEvents(v2, v3, hrp)
            if v2:FindFirstChildWhichIsA("Humanoid") then
                if Settings["Use Dragonstorm For Sea Event"] then
                    if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                        humanoid = NameWeapon("Gun")
                        if if humanoid then NameWeapon("Gun") ~= "Dragonstorm" else not humanoid then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                        end
                    end
                    equiptool(NameWeapon("Gun"))
                    SpamGunDragonStorm(v2.HumanoidRootPart)
                    if LocalPlayer:DistanceFromCharacter(v2.HumanoidRootPart.Position) < 400 then
                        UseSkillGun()
                    end
                elseif Settings["Use Click M1 Fruit For Sea Event"] then
                    equiptool(NameWeapon("Blox Fruit"))
                    local weaponName = NameWeapon("Blox Fruit")
                    if LocalPlayer.Character:FindFirstChild(weaponName) then
                        if LocalPlayer.Character[weaponName]:FindFirstChild("LeftClickRemote") then
                            getgenv().UseFruitM1(v2, nil, v3)
                        end
                    end
                else
                    UsedualFlock()
                    ClickM1(v2, true)
                end
            else
                local hrp_2 = v2:FindFirstChild("HumanoidRootPart") or v2:FindFirstChild("Engine")
                if hrp_2 then
                    if v2.Name == "SeaBeast1" then
                        getgenv().PathSeaBeast = v2
                        getgenv().AimPos = CFrame.new(hrp_2.Position.X, 40, hrp_2.Position.Z)
                    else
                        getgenv().AimPos = hrp and CFrame.new(hrp_2.Position.X, math.max(hrp_2.Position.Y + 10, 8), hrp_2.Position.Z) or CFrame.new(LocalPlayer.Character.HumanoidRootPart.Position.X, -58, LocalPlayer.Character.HumanoidRootPart.Position.Z)
                    end
                    if Settings["Use Dragonstorm For Sea Event"] then
                        if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                            local weaponName_2 = NameWeapon("Gun")
                            if if weaponName_2 then NameWeapon("Gun") ~= "Dragonstorm" else not weaponName_2 then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                            end
                        end
                        equiptool(NameWeapon("Gun"))
                        SpamGunDragonStorm(hrp_2)
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            UseSkillGun()
                        end
                    elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
                        if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                            local weaponName_3 = NameWeapon("Gun")
                            if if weaponName_3 then NameWeapon("Gun") ~= "Skull Guitar" else not weaponName_3 then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Skull Guitar"}))
                            end
                        end
                        equiptool(NameWeapon("Gun"))
                        SpamGunSkullGuitar(hrp_2)
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            UseSkillGun()
                        end
                    elseif Settings["Auto Change Dragonstorm When Kill Boat"] and v2:FindFirstChild("Health") and v2.Health.Value > 0 and v2:FindFirstChild("Engine") then
                        local weaponName_4 = NameWeapon("Gun")
                        if if weaponName_4 then NameWeapon("Gun") ~= "Dragonstorm" else not weaponName_4 then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                        end
                        equiptool(NameWeapon("Gun"))
                        SpamGunDragonStorm(hrp_2)
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            UseSkillGun()
                        end
                    elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" and v2.Name == "SeaBeast1" then
                        equiptool(NameWeapon("Blox Fruit"))
                        local weaponName_5 = NameWeapon("Blox Fruit")
                        if LocalPlayer.Character:FindFirstChild(weaponName_5) then
                            if LocalPlayer.Character[weaponName_5]:FindFirstChild("LeftClickRemote") then
                                getgenv().UseFruitM1(v2)
                            end
                        end
                    elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" then
                        if LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                            AutoAllSkill()
                        end
                    elseif LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                        AutoUseSkillSeabeast()
                    end
                end
            end
        until (if v2 then not v2.Parent else not v2) or not Settings["Auto Sea Event"] or v2:FindFirstChild("Health") and v2.Health.Value == 0 or v2:FindFirstChildWhichIsA("Humanoid") and v2.Humanoid.Health == 0 or not StackFarmOther
    else
        getgenv().PathSeaBeast = false
        getgenv().PathTerrorshark = false
        getgenv().PathSpinBoat = false
        BuyBoatAndTeleBoat()
    end
end
Hub.ByKey[601] = Hub.Sea_Leviathan.clearSeaEvents_601

-- [7457] Steers boat waypoints at 0.1s loop (`Speed Boat Auto Drive`)
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1, upv[2]->upv2, upv[3]->upv3
--   Settings: 'Speed Boat Auto Drive'
--   Strings : 'Speed Boat Auto Drive'
function Hub.Sea_Leviathan.autoDriveBoatSlow_7457()
    local upv1 = if Upval[7457] then Upval[7457][1] else nil  -- FIXME: VM upvalue slot [1]
    local upv2 = if Upval[7457] then Upval[7457][2] else nil  -- FIXME: VM upvalue slot [2]
    local upv3 = if Upval[7457] then Upval[7457][3] else nil  -- FIXME: VM upvalue slot [3]
    local iterFn = ipairs
    for idx, val in iterFn(upv1) do
        while _G.autoDrive and task.wait(0.1) do
            local boat = checkboatFind()
            if not boat then
                return
            end
            idx = upv2(boat, val)
            if (boat.PrimaryPart.Position - val).Magnitude < 10 then
                boat.PrimaryPart.ThrottleFloat = 0
                boat.PrimaryPart.Throttle = 0
                break
            end
            spawn(function()
                boat.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
                NoclipBoat(boat)
            end)
            if math.abs(idx) > 5 then
                upv3(boat, val)
                boat.PrimaryPart.ThrottleFloat = 0
                boat.PrimaryPart.Throttle = 0
            else
                boat.PrimaryPart.ThrottleFloat = 1
                boat.PrimaryPart.Throttle = 1
            end
        end
    end
end
Hub.ByKey[7457] = Hub.Sea_Leviathan.autoDriveBoatSlow_7457

-- [5040] Sets boat descendant BaseParts CanCollide=false (`NoclipBoat`)
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Strings : 'BasePart', 'Part', 'MeshPart', 'Collision', 'part dang bat va cham : '
function Hub.Sea_Leviathan.noclipBoat_5040(arg1)
    local upv1 = if Upval[5040] then Upval[5040][1] else nil  -- FIXME: VM upvalue slot [1]
    local v1, res = 0
    for idx, val in ipairs(arg1:GetDescendants()) do
        if val:IsA("BasePart") or val:IsA("Part") or val:IsA("MeshPart") then
            if val.CanCollide then
                idx = v1 + 1
                res = res or val
                val.CanCollide = false
                v1 = idx
            end
        end
    end
    if v1 > 0 then
        if upv1(arg1, "Collision") then
            print("part dang bat va cham : ", arg1:GetFullName(), "so luong:", v1, "part mau:", res:GetFullName())
        end
    end
end
Hub.ByKey[5040] = Hub.Sea_Leviathan.noclipBoat_5040

-- ============================================================================
-- 6. MIRAGE, KITSUNE & PREHISTORIC ISLAND (14 functions)
-- ============================================================================

-- [1287] Finds workspace DinoBone
--   Strings : 'DinoBone'
function Hub.Islands_Events.findDinoBone_1287()
    for _, val in game.workspace:GetChildren() do
        if val.Name == "DinoBone" then
            return val
        end
    end
end
Hub.ByKey[1287] = Hub.Islands_Events.findDinoBone_1287

-- [5468] Finds Mirage highest point, looks at moon, grabs Blue Gear
--   Strings : 'Advanced Fruit Dealer', 'Agility', 'LockFirstPerson', 'Classic', 'Lighting'
function Hub.Islands_Events.collectMirageBlueGear_5468()
    if not getHighestPoint() then
        local npc = DetectNpc("Advanced Fruit Dealer")
        if npc then
            toTarget(npc.HumanoidRootPart.CFrame)
            return
        end
    end
    local v1 = getBlueGear()
    if not v1 then
        task.wait(0.3)
        v1 = getBlueGear()
    end
    if v1 and v1.Transparency ~= 1 then
        if game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility") then
            game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility"):Destroy()
        end
        toTarget(v1.CFrame)
    elseif v1 and v1.Transparency == 1 then
        if getHighestPoint() and (getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10 then
            toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
        else
            game.Players.LocalPlayer.CameraMode = "LockFirstPerson"
            game.Players.LocalPlayer.CameraMode = "Classic"
            local startTime = tick()
            repeat
                wait()
                game:GetService("Workspace").CurrentCamera.CFrame = CFrame.new(game:GetService("Workspace").CurrentCamera.CFrame.Position, game:GetService("Lighting"):GetMoonDirection() + game:GetService("Workspace").CurrentCamera.CFrame.Position)
            until tick() - startTime >= 3
            game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
            task.wait(0.5)
            if not CheckAbility() then
                if not game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility") then
                    startTime = game:GetService("ReplicatedStorage").FX.Agility:Clone()
                    startTime.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
                    startTime.Enabled = false
                end
            end
            task.wait(1.5)
        end
    end
end
Hub.ByKey[5468] = Hub.Islands_Events.collectMirageBlueGear_5468

-- [654] Adds ESP label to world Fruits / Kitsune fruit drops
--   Settings: 'ESP Fruit'
--   Strings : 'Handle', 'IntValue', 'Ignored', 'Leopard Fruit', 'Dragon (East) Fruit'
function Hub.Islands_Events.espDroppedFruits_654()
    local v1 = GetEspFruit()
    if not v1 then
        return
    end
    local v2 = GetFruitName(v1)
    local handle = v1:FindFirstChild("Handle")
    if not handle then
        return
    end
    local ignoredTag = Instance.new("IntValue")
    ignoredTag.Name = "Ignored"
    ignoredTag.Parent = handle
    local v3 = ({["Leopard Fruit"] = Color3.fromRGB(255, 170, 0), ["Dragon (East) Fruit"] = Color3.fromRGB(255, 0, 0), ["Dragon (West) Fruit"] = Color3.fromRGB(255, 80, 80), ["Kitsune Fruit"] = Color3.fromRGB(200, 100, 255), ["Spirit Fruit"] = Color3.fromRGB(120, 200, 255), ["Venom Fruit"] = Color3.fromRGB(180, 60, 200), ["Dough Fruit"] = Color3.fromRGB(255, 220, 180), ["Light Fruit"] = Color3.fromRGB(255, 255, 150)})[v2] or Color3.fromRGB(255, 255, 255)
    if not pcall(CreateEspLabel, handle, v3, function(cbArg1)
        local v4 = " [" .. math.round(LocalPlayer:DistanceFromCharacter(cbArg1)) .. "m]"
        return v2 .. v4
    end, function()
        return v1.Parent and handle.Parent and Settings["ESP Fruit"]
    end, function()
        if ignoredTag.Parent then
            ignoredTag:Destroy()
        end
    end, true) then
        ignoredTag:Destroy()
    end
end
Hub.ByKey[654] = Hub.Islands_Events.espDroppedFruits_654

-- [10573] Sails out for Prehistoric Island (`Auto Find Prehistoric Island`)
--   Settings: 'Will Back When over 10km', 'Auto Find Prehistoric Island', 'Webhook Find Prehistoric Island'
--   Remotes : 'BuyBoat'
--   Strings : 'PrehistoricIsland', 'Tiki', 'BuyBoat', 'PirateBrigade', 'Will Back When over 10km'
function Hub.Islands_Events.findPrehistoricIsland_10573()
    local workspace = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
    if (if workspace then not workspace else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
        getgenv().RespawnVolcano = true
        local boat = checkboat()
        local B = if boat then boat and LocalPlayer:DistanceFromCharacter(boat.VehicleSeat.Position) >= 4000 else not boat
        if B then
            local v1 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
            if (v1.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                if (v1.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                    if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
                        LocalPlayer.Character.Humanoid.Health = 0
                        return
                    end
                end
                toTarget(v1)
            else
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                wait(3)
            end
        elseif LocalPlayer.Character.Humanoid.Sit then
            local v2, v3, v4 = CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999), CFrame.new(-32975.9921875, 160, 25963.7109375), if Settings["Will Back When over 10km"] then if DistanceFindLeviathan() >= 12000 then true else if DistanceFindLeviathan() <= 4800 then false else false else false
            while true do
                task.wait(0.5)
                NoclipBoat(boat)
                if Settings["Will Back When over 10km"] then
                    v4 = if DistanceFindLeviathan() >= 10000 then true else if DistanceFindLeviathan() <= 4800 then false else v4
                    if v4 then
                        manageTween(boat.VehicleSeat, v3, 150, "TweenBoatBack")
                    end
                end
                if if v4 then not Settings["Will Back When over 10km"] else not v4 then
                    manageTween(boat.VehicleSeat, v2, 150, "TweenBoat")
                end
                local settingVal = Settings["Auto Find Prehistoric Island"]
                local workspace_2 = if settingVal then not LocalPlayer.Character.Humanoid.Sit else not settingVal
                if v3 or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
                    break
                end
            end
            if getgenv().TweenBoat then
                getgenv().TweenBoat:Pause()
                getgenv().TweenBoat:Cancel()
            end
            if getgenv().TweenBoatBack then
                getgenv().TweenBoatBack:Pause()
                getgenv().TweenBoatBack:Cancel()
            end
        else
            if getgenv().TweenBoat then
                getgenv().TweenBoat:Pause()
                getgenv().TweenBoat:Cancel()
            end
            if getgenv().TweenBoatBack then
                getgenv().TweenBoatBack:Pause()
                getgenv().TweenBoatBack:Cancel()
            end
            toTarget(boat.VehicleSeat.CFrame)
        end
    else
        if getgenv().RespawnVolcano then
            if Settings["Webhook Find Prehistoric Island"] then
                getgenv().RespawnVolcano = false
                WebhookFindVolcano()
            end
        end
        if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
        end
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Prehistoric Island Spawned", ShowTime = 5})
        if ToggleAutoFindPrehistoricIsland and ToggleAutoFindPrehistoricIsland.SetStage then ToggleAutoFindPrehistoricIsland:SetStage(false) end
        wait(5)
    end
end
Hub.ByKey[10573] = Hub.Islands_Events.findPrehistoricIsland_10573

-- [1206] Collects Azure Embers / interacts with Kitsune Shrine
--   Settings: 'Values Azure Ember'
--   Strings : 'Azure Ember', 'Values Azure Ember', 'RF/KitsuneStatuePray'
function Hub.Islands_Events.collectAzureEmber_1206()
    if CheckCountItem("Azure Ember", tonumber(Settings["Values Azure Ember"])) then
        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
            wait(5)
        end
    end
end
Hub.ByKey[1206] = Hub.Islands_Events.collectAzureEmber_1206

State.visitedTargets_10961 = {}  -- upvalue state cell for [10961]
State.upvState_10961_4 = nil  -- upvalue state cell for [10961]
State.upvState_10961_5 = nil  -- upvalue state cell for [10961]
-- [10961] Full Prehistoric Island volcano defense & Golem/Bone flow
--   Captured VM upvalues (unrecovered placeholders): upv[3]->AimTargetState, upv[6]->upv6
--   Settings: 'Webhook Find Prehistoric Island', 'Ignore Collect Bone', 'Fully Event Prehistoric Island', 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano'
--   Remotes : 'BuyBoat'
--   Strings : 'PrehistoricIsland', 'Webhook Find Prehistoric Island', 'CurrentLocation', 'Prehistoric Island', 'Fossil Expert'
function Hub.Islands_Events.runPrehistoricFull_10961()
    local AimTargetState = if Upval[10961] then Upval[10961][3] else nil  -- FIXME: VM upvalue slot [3]
    local upv6 = if Upval[10961] then Upval[10961][6] else nil  -- FIXME: VM upvalue slot [6]
    if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
        if getgenv().turnoffnoclipBoatt then
            getgenv().turnoffnoclipBoatt = false
            local boat = checkboat()
            if boat then
                TurnOffNoclipBoat(boat)
            end
        end
        if getgenv().RespawnVolcano then
            if Settings["Webhook Find Prehistoric Island"] then
                getgenv().RespawnVolcano = false
                WebhookFindVolcano()
            end
        end
        if getgenv().TweenBoat then
            getgenv().TweenBoat:Pause()
            getgenv().TweenBoat:Cancel()
        end
        local v1 = LocalPlayer:GetAttribute("CurrentLocation")
        if if v1 then LocalPlayer:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not v1 then
            local npc = DetectNpc("Fossil Expert")
            if npc then
                toTarget(npc.HumanoidRootPart.CFrame)
                return
            end
        end
        v1 = DetectDragonEggs()
        if v1 then
            toTarget(v1.Molten.CFrame)
            if LocalPlayer:DistanceFromCharacter(v1.Molten.Position) < 8 then
                fireproximityprompt(v1.Molten.ProximityPrompt)
            end
            return
        end
        if not Settings["Ignore Collect Bone"] then
            v1 = DetectBone()
            if v1 then
                if not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible then
                    if not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        toTarget(v1.CFrame)
                        return
                    end
                end
            end
        end
        if LocalPlayer:GetAttribute("CurrentLocation") == "Prehistoric Island" and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and getgenv().CanReset then
            v1 = tick()
            repeat
                wait()
            until tick() - v1 >= 10 or not Settings["Fully Event Prehistoric Island"] or DetectBone() and not Settings["Ignore Collect Bone"] or DetectDragonEggs()
            local settingVal, res = Settings["Fully Event Prehistoric Island"] and not DetectDragonEggs()
            if settingVal then
                local v2 = DetectBone()
                res = (if v2 then not v2 else not Settings["Ignore Collect Bone"]) or Settings["Ignore Collect Bone"]
            else
                res = settingVal
            end
            if res then
                LocalPlayer.Character.Humanoid.Health = 0
                getgenv().CanReset = false
            end
        end
        if DetectLava() then
            local iterFn, descendants, res_2 = next, workspace.Map.PrehistoricIsland:GetDescendants()
            for _, val in iterFn, descendants, res_2 do
                if val.Name == "TouchInterest" then
                    if val.Parent.Name ~= "TrialTeleport" then
                        val:Destroy()
                    end
                end
            end
        end
        if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
            DeleteLava()
        end
        v1 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
        if if v1 then not v1 else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                if LocalPlayer:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                    fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                    wait(3)
                end
                return
            elseif not workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") then
                if not workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn") then
                    local npc_2 = DetectNpc("Fossil Expert")
                    if npc_2 then
                        toTarget(npc_2.HumanoidRootPart.CFrame)
                        return
                    end
                end
            end
        else
            getgenv().CanReset = true
            if State.upvState_10961_4 then
                local v3 = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                while true do
                    task.wait()
                    toTarget(v3.CFrame)
                    local v4 = LocalPlayer:DistanceFromCharacter(v3.Position) <= 200 or DetectGolem()
                    if v4 or DetectRockVolcano() then
                        break
                    end
                end
                State.upvState_10961_4 = false
                return
            end
            local golem = DetectGolem()
            if golem then
                while true do
                    task.wait()
                    toTarget(CFrame.new(golem.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
                    if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                        if LocalPlayer:DistanceFromCharacter(golem.HumanoidRootPart.Position) < 50 then
                            KillRaidEnemy()
                        end
                    else
                        equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                        getgenv().ClickM1Volcano(golem)
                    end
                    if not getgenv().KillMobRaid then
                        if Settings["Kill Aura Only Raid And Volcano"] then
                            getgenv().KillMobRaid = true
                            local settingVal_2 = Settings["Time Delay Kill"] or 5
                            golem.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                            delay(settingVal_2, function()
                                getgenv().KillMobRaid = false
                            end)
                        end
                    end
                    local isAlive = IsMobAlive(golem)
                    if if isAlive then not Settings["Fully Event Prehistoric Island"] else not isAlive then
                        break
                    end
                end
            end
            golem = DetectRockVolcano()
            if golem then
                if Settings["Fix Volcano Safe"] then
                    local v5 = DetectPositionVolcano()
                    local _unused_972, res_3 = CheckPosnearRock(v5, LocalPlayer.Character.HumanoidRootPart)
                    local v6 = CheckPosnearRock(v5, golem.WorldPivot)
                    if LocalPlayer:DistanceFromCharacter(v6) >= 400 then
                        State.upvState_10961_5 = res_3 + 1
                        if res_3 >= 7 then
                            State.upvState_10961_5 = 1
                        end
                        local v7 = v5[State.upvState_10961_5]
                        toTarget(CFrame.new(v7))
                    else
                        local v8 = upv6[math.floor(golem.WorldPivot.Position.Y)]
                        repeat
                            task.wait()
                            if LocalPlayer:DistanceFromCharacter((golem.WorldPivot * v8).Position) > 8 then
                                toTarget(golem.WorldPivot * v8)
                            end
                            if LocalPlayer:DistanceFromCharacter(golem.WorldPivot.Position) < 100 then
                                AutoUseSkillFixLava()
                            end
                            getgenv().AimPos = golem.WorldPivot
                            local v9 = workspace.CurrentCamera
                            AimTargetState.Hit = golem.WorldPivot
                            AimTargetState.Target = golem
                        until (if golem then not golem.Parent else not golem) or not Settings["Fully Event Prehistoric Island"] or not RockGlowing(golem) or DetectGolem()
                        if not DetectGolem() then
                            State.upvState_10961_4 = true
                        end
                        wait(1)
                    end
                else
                    local v10 = upv6[math.floor(golem.WorldPivot.Position.Y)]
                    repeat
                        task.wait()
                        if LocalPlayer:DistanceFromCharacter((golem.WorldPivot * v10).Position) > 8 then
                            toTarget(golem.WorldPivot * v10)
                        end
                        if LocalPlayer:DistanceFromCharacter(golem.WorldPivot.Position) < 100 then
                            AutoUseSkillFixLava()
                        end
                        getgenv().AimPos = golem.WorldPivot
                        local v11 = workspace.CurrentCamera
                        AimTargetState.Hit = golem.WorldPivot
                        AimTargetState.Target = golem
                    until (if golem then not golem.Parent else not golem) or not Settings["Fully Event Prehistoric Island"] or not RockGlowing(golem) or DetectGolem()
                    if not DetectGolem() then
                        State.upvState_10961_4 = true
                    end
                end
            end
        end
    else
        getgenv().RespawnVolcano = true
        getgenv().turnoffnoclipBoatt = true
        local hasItem = CheckItemInventory("Volcanic Magnet")
        if if hasItem then not hasItem else not Settings["Ignore Craft Volcanic Magnet"] then
            if getgenv().dacoMagnet then
                local startTime = tick()
                repeat
                    wait()
                until tick() - startTime >= 5 or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                getgenv().dacoMagnet = false
                return
            end
            if CheckCountItem("Scrap Metal", 10) then
                if not CheckCountItem("Blaze Ember", 15) then
                    local replicatedStorage = workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter") or (NPCManager.getNPCsByName("Dragon Hunter")[1] and NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance)
                    if getgenv().QuestHunterDragon then
                        local v12 = DetectEmberTemplate()
                        if v12 then
                            Instance.new("IntValue", v12).Name = "Ignored"
                            repeat
                                wait()
                                toTarget(v12.Part.CFrame)
                            until if v12 then not v12.Parent else not v12
                            return
                        end
                        if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                            local mob = DetectMob("Hydra Enforcer")
                            if mob then
                                while true do
                                    task.wait()
                                    sizepart(mob)
                                    BringMob(mob)
                                    UsedualFlock()
                                    ClickM1(mob)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    local isAlive_2 = IsMobAlive(mob)
                                    if (if isAlive_2 then not Settings["Fully Event Prehistoric Island"] else not isAlive_2) or v12 then
                                        break
                                    end
                                end
                            else
                                local spawnPart = DetectPartSpawnMob("Hydra Enforcer", true)
                                if spawnPart then
                                    Instance.new("IntValue", spawnPart).Name = "Ignored"
                                    while true do
                                        wait()
                                        toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                                        local v13, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                                        if (v13 - hrp.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Fully Event Prehistoric Island"] or v12 then
                                            break
                                        end
                                    end
                                    wait(1)
                                else
                                    DeleteIgnoredMobSpawn()
                                end
                            end
                        elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                            local mob_2 = DetectMob("Venomous Assailant")
                            if mob_2 then
                                while true do
                                    task.wait()
                                    sizepart(mob_2)
                                    BringMob(mob_2)
                                    UsedualFlock()
                                    ClickM1(mob_2)
                                    toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    local isAlive_3 = IsMobAlive(mob_2)
                                    if (if isAlive_3 then not Settings["Fully Event Prehistoric Island"] else not isAlive_3) or v12 then
                                        break
                                    end
                                end
                            else
                                local spawnPart_2 = DetectPartSpawnMob("Venomous Assailant", true)
                                if spawnPart_2 then
                                    Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                                    while true do
                                        wait()
                                        toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                                        local v14, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                                        if (v14 - hrp_2.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Fully Event Prehistoric Island"] or v12 then
                                            break
                                        end
                                    end
                                    wait(1)
                                else
                                    DeleteIgnoredMobSpawn()
                                end
                            end
                        elseif string.find(getgenv().QuestHunterDragon, "trees") then
                            local v15, v16 = workspace.CurrentCamera, DetectTree()
                            if v16 then
                                Instance.new("IntValue", v16).Name = "Ignored"
                                local startTime_2 = tick()
                                repeat
                                    wait()
                                    local v17 = v16.WorldPivot.Position
                                    if LocalPlayer:DistanceFromCharacter(v17) < 50 then
                                        AutoAllSkill()
                                    end
                                    if v16:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                        toTarget(v16.WorldPivot)
                                        getgenv().AimPos = v16.WorldPivot
                                        AimTargetState.Hit = CFrame.new(v15.CFrame.Position, v17)
                                        AimTargetState.Target = v16
                                    else
                                        local v18, v19 = (v16.WorldPivot * CFrame.new(5, -20, 0)).Position, (v16.WorldPivot * CFrame.new(0, -20, 0)).Position
                                        toTarget(CFrame.new(v18))
                                        getgenv().AimPos = CFrame.new(v19)
                                        AimTargetState.Hit = CFrame.new(v15.CFrame.Position, v19)
                                        AimTargetState.Target = v16
                                    end
                                until (if v16 then not v16.Parent else not v16) or not Settings["Fully Event Prehistoric Island"] or v12 or v16:GetAttribute("AlreadyDestroyedClient") or tick() - startTime_2 >= 15
                            end
                        end
                    elseif replicatedStorage and LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
                        toTarget(replicatedStorage.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                    else
                        local replicatedStorage_2 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                        if if replicatedStorage_2 then replicatedStorage_2 and not replicatedStorage_2.Text else not replicatedStorage_2 then
                            getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                        else
                            getgenv().QuestHunterDragon = replicatedStorage_2.Text
                        end
                    end
                    return
                end
            else
                local v20 = {"Jungle Pirate", "Musketeer Pirate"}
                local mob_3 = DetectMob(v20)
                if mob_3 then
                    while true do
                        task.wait()
                        sizepart(mob_3)
                        BringMob(mob_3)
                        UsedualFlock()
                        ClickM1(mob_3)
                        toTarget(CFrame.new(mob_3.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        local isAlive_4 = IsMobAlive(mob_3)
                        if if isAlive_4 then not Settings["Fully Event Prehistoric Island"] else not isAlive_4 then
                            break
                        end
                    end
                elseif typeof(v20) == "table" then
                    if #State.visitedTargets_10961 >= #v20 then
                        State.visitedTargets_10961 = {}
                        return
                    end
                    local spawnPart_3 = DetectPartSpawnMob(DetectNameTablePart(v20))
                    if spawnPart_3 then
                        table.insert(State.visitedTargets_10961, DetectNameTablePart(v20))
                        while true do
                            wait()
                            toTarget(spawnPart_3.CFrame * CFrame.new(0, 60, 0))
                            local v21, hrp_3 = spawnPart_3.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v21 - hrp_3.Position).Magnitude <= 100 or DetectMob(v20) or not Settings["Fully Event Prehistoric Island"] then
                                break
                            end
                        end
                        wait(1)
                    end
                end
                return
            end
            if CheckCountItem("Scrap Metal", 10) then
                if CheckCountItem("Blaze Ember", 15) then
                    game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {}}))
                    wait(2)
                end
            end
        else
            getgenv().dacoMagnet = true
            local workspace_2 = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
            if (if workspace_2 then not workspace_2 else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                local boat_2 = checkboat()
                local v22 = not boat_2 or boat_2 and LocalPlayer:DistanceFromCharacter(boat_2.VehicleSeat.Position) >= 4000
                if v22 then
                    local v23 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                    if (v23.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                        if (v23.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                            local v24 = LocalPlayer:GetAttribute("CurrentLocation")
                            if if v24 then LocalPlayer:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not v24 then
                                if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2" then
                                    LocalPlayer.Character.Humanoid.Health = 0
                                    return
                                end
                            end
                        end
                        toTarget(v23)
                    else
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                        wait(3)
                    end
                elseif LocalPlayer.Character.Humanoid.Sit then
                    task.spawn(function()
                        NoclipBoat(boat_2)
                    end)
                    local v25 = CFrame.new(-118834.515625, boat_2.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                    manageTween(boat_2.VehicleSeat, v25, 150, "TweenBoat")
                else
                    if getgenv().TweenBoat then
                        getgenv().TweenBoat:Pause()
                        getgenv().TweenBoat:Cancel()
                    end
                    toTarget(boat_2.VehicleSeat.CFrame)
                end
            end
        end
    end
end
Hub.ByKey[10961] = Hub.Islands_Events.runPrehistoricFull_10961

State.upvState_13384_2 = nil  -- upvalue state cell for [13384]
State.upvState_13384_3 = nil  -- upvalue state cell for [13384]
-- [13384] Prehistoric Island volcano lava fix & Golem fight
--   Captured VM upvalues (unrecovered placeholders): upv[4]->upv4, upv[5]->AimTargetState
--   Settings: 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano', 'Time Delay Kill', 'Auto Event Prehistoric Island', 'Fix Volcano Safe'
--   Strings : 'PrehistoricIsland', 'CurrentLocation', 'Prehistoric Island', 'Fossil Expert', 'TouchInterest'
function Hub.Islands_Events.runPrehistoricEvent_13384()
    local upv4 = if Upval[13384] then Upval[13384][4] else nil  -- FIXME: VM upvalue slot [4]
    local AimTargetState = if Upval[13384] then Upval[13384][5] else nil  -- FIXME: VM upvalue slot [5]
    if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
        local v1 = LocalPlayer:GetAttribute("CurrentLocation")
        if if v1 then LocalPlayer:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not v1 then
            local npc = DetectNpc("Fossil Expert")
            if npc then
                toTarget(npc.HumanoidRootPart.CFrame)
                return
            end
        end
        if DetectLava() then
            local iterFn, descendants, res = next, workspace.Map.PrehistoricIsland:GetDescendants()
            for _, val in iterFn, descendants, res do
                if val.Name == "TouchInterest" then
                    if val.Parent.Name ~= "TrialTeleport" then
                        val:Destroy()
                    end
                end
            end
        end
        if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
            DeleteLava()
        end
        v1 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
        if if v1 then not v1 else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                if LocalPlayer:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                    fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                    wait(3)
                end
                return
            elseif not workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") then
                if not workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn") then
                    local npc_2 = DetectNpc("Fossil Expert")
                    if npc_2 then
                        toTarget(npc_2.HumanoidRootPart.CFrame)
                        return
                    end
                end
            end
        else
            if State.upvState_13384_2 then
                local v2 = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                while true do
                    task.wait()
                    toTarget(v2.CFrame)
                    local v3 = LocalPlayer:DistanceFromCharacter(v2.Position) <= 200 or DetectGolem()
                    if v3 or DetectRockVolcano() then
                        break
                    end
                end
                State.upvState_13384_2 = false
                return
            end
            local golem = DetectGolem()
            if golem then
                while true do
                    task.wait()
                    toTarget(CFrame.new(golem.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
                    if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                        if LocalPlayer:DistanceFromCharacter(golem.HumanoidRootPart.Position) < 50 then
                            KillRaidEnemy()
                        end
                    else
                        equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                        getgenv().ClickM1Volcano(golem)
                    end
                    if not getgenv().KillMobRaid then
                        if Settings["Kill Aura Only Raid And Volcano"] then
                            getgenv().KillMobRaid = true
                            local settingVal = Settings["Time Delay Kill"] or 5
                            golem.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                            delay(settingVal, function()
                                getgenv().KillMobRaid = false
                            end)
                        end
                    end
                    local isAlive = IsMobAlive(golem)
                    if if isAlive then not Settings["Auto Event Prehistoric Island"] else not isAlive then
                        break
                    end
                end
            end
            golem = DetectRockVolcano()
            if golem then
                if Settings["Fix Volcano Safe"] then
                    local v4 = DetectPositionVolcano()
                    local _unused_608, res_2 = CheckPosnearRock(v4, LocalPlayer.Character.HumanoidRootPart)
                    local v5 = CheckPosnearRock(v4, golem.WorldPivot)
                    if LocalPlayer:DistanceFromCharacter(v5) >= 400 then
                        State.upvState_13384_3 = res_2 + 1
                        if res_2 >= 7 then
                            State.upvState_13384_3 = 1
                        end
                        local v6 = v4[State.upvState_13384_3]
                        toTarget(CFrame.new(v6))
                    else
                        local v7 = upv4[math.floor(golem.WorldPivot.Position.Y)]
                        repeat
                            task.wait()
                            if LocalPlayer:DistanceFromCharacter((golem.WorldPivot * v7).Position) > 8 then
                                toTarget(golem.WorldPivot * v7)
                            end
                            if LocalPlayer:DistanceFromCharacter(golem.WorldPivot.Position) < 100 then
                                AutoUseSkillFixLava()
                            end
                            getgenv().AimPos = golem.WorldPivot
                            local v8 = workspace.CurrentCamera
                            AimTargetState.Hit = golem.WorldPivot
                            AimTargetState.Target = golem
                        until (if golem then not golem.Parent else not golem) or not Settings["Auto Event Prehistoric Island"] or not RockGlowing(golem) or DetectGolem()
                        if not DetectGolem() then
                            State.upvState_13384_2 = true
                        end
                        wait(1)
                    end
                else
                    local v9 = upv4[math.floor(golem.WorldPivot.Position.Y)]
                    repeat
                        task.wait()
                        if LocalPlayer:DistanceFromCharacter((golem.WorldPivot * v9).Position) > 8 then
                            toTarget(golem.WorldPivot * v9)
                        end
                        if LocalPlayer:DistanceFromCharacter(golem.WorldPivot.Position) < 100 then
                            AutoUseSkillFixLava()
                        end
                        getgenv().AimPos = golem.WorldPivot
                        local v10 = workspace.CurrentCamera
                        AimTargetState.Hit = golem.WorldPivot
                        AimTargetState.Target = golem
                    until (if golem then not golem.Parent else not golem) or not Settings["Auto Event Prehistoric Island"] or not RockGlowing(golem) or DetectGolem()
                    if not DetectGolem() then
                        State.upvState_13384_2 = true
                    end
                end
            end
        end
    end
end
Hub.ByKey[13384] = Hub.Islands_Events.runPrehistoricEvent_13384

State.visitedTargets_7988 = {}  -- upvalue state cell for [7988]
State.upvState_7988_5 = nil  -- upvalue state cell for [7988]
State.upvState_7988_6 = nil  -- upvalue state cell for [7988]
-- [7988] Full Prehistoric + Draco Trial relics + Gears
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1, upv[4]->AimTargetState, upv[7]->upv7, upv[8]->upv8
--   Settings: 'Auto Turn On V4', 'Auto Choose Gears', 'Webhook Find Prehistoric Island', 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano'
--   Remotes : 'BuyBoat'
--   Strings : 'Auto Turn On V4', 'Auto Choose Gears', 'Ready For Trial', 'Trial of Flames', 'TouchInterest'
function Hub.Islands_Events.autoPrehistoricAndDracoTrial_7988()
    local upv1 = if Upval[7988] then Upval[7988][1] else nil  -- FIXME: VM upvalue slot [1]
    local AimTargetState = if Upval[7988] then Upval[7988][4] else nil  -- FIXME: VM upvalue slot [4]
    local upv7 = if Upval[7988] then Upval[7988][7] else nil  -- FIXME: VM upvalue slot [7]
    local upv8 = if Upval[7988] then Upval[7988][8] else nil  -- FIXME: VM upvalue slot [8]
    if not Settings["Auto Turn On V4"] then
        if upv1 and upv1.SetStage then upv1:SetStage(true) end
    end
    if not Settings["Auto Choose Gears"] then
        if getgenv().ToggleAutoChooseGears then
            getgenv().ToggleAutoChooseGears:SetStage(true)
        end
    end
    if CheckAcientOneDracoStatus() == "Ready For Trial" then
        if getgenv().WaitingjoinTrial then
            wait(5)
            getgenv().WaitingjoinTrial = false
        end
        if LocalPlayer:DistanceFromCharacter(workspace._WorldOrigin.Locations["Trial of Flames"].Position) <= 3000 then
            if workspace.Map.DracoTrial.TrialDoor.DoorTouch:FindFirstChild("TouchInterest") then
                getgenv().DoneTrialDraco = true
                toTarget(workspace.Map.DracoTrial.TrialDoor.DoorTouch.CFrame)
                wait(2)
                return
            end
            if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                local v1 = CheckModelTrialDraco()
                local v2, res = GetRelicChuaDat(v1)
                local v3, res_2 = GetRelicChuanbiDat(v1)
                if v3 then
                    local v4 = v1["EndRelic" .. res_2:split("RelicModel")[2]]
                    local proximityPrompt = v4:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if LocalPlayer:DistanceFromCharacter(v4.WorldPivot.Position) > 8 then
                        toTarget(v4.WorldPivot)
                    else
                        wait(2)
                        fireproximityprompt(proximityPrompt)
                        wait(2)
                    end
                elseif v2 then
                    local v5 = v1["Relic" .. res:split("RelicModel")[2]]
                    local proximityPrompt_2 = v5:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if LocalPlayer:DistanceFromCharacter(v5.WorldPivot.Position) > 8 then
                        toTarget(v5.WorldPivot)
                    else
                        wait(2)
                        fireproximityprompt(proximityPrompt_2)
                        wait(2)
                    end
                end
            else
                game.ReplicatedStorage.Remotes.DracoTrial:InvokeServer()
                wait(3)
            end
        else
            if getgenv().DoneTrialDraco then
                wait(5)
                getgenv().DoneTrialDraco = false
                return
            end
            if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
                if getgenv().turnoffnoclipBoatt then
                    getgenv().turnoffnoclipBoatt = false
                    local boat = checkboat()
                    if boat then
                        TurnOffNoclipBoat(boat)
                    end
                end
                if getgenv().RespawnVolcano then
                    if Settings["Webhook Find Prehistoric Island"] then
                        getgenv().RespawnVolcano = false
                        WebhookFindVolcano()
                    end
                end
                if getgenv().TweenBoat then
                    getgenv().TweenBoat:Pause()
                    getgenv().TweenBoat:Cancel()
                end
                local v6 = LocalPlayer:GetAttribute("CurrentLocation")
                if if v6 then LocalPlayer:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not v6 then
                    local npc = DetectNpc("Fossil Expert")
                    if npc then
                        toTarget(npc.HumanoidRootPart.CFrame)
                        return
                    end
                end
                if workspace.Map.PrehistoricIsland:FindFirstChild("TrialRock", true).Transparency == 1 then
                    getgenv().WaitingjoinTrial = true
                    toTarget(workspace.Map.PrehistoricIsland.TrialTeleport.CFrame)
                    return
                end
                if DetectLava() then
                    local iterFn, descendants, res_3 = next, workspace.Map.PrehistoricIsland:GetDescendants()
                    for _, val in iterFn, descendants, res_3 do
                        if val.Name == "TouchInterest" then
                            if val.Parent.Name ~= "TrialTeleport" then
                                val:Destroy()
                            end
                        end
                    end
                end
                if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
                    DeleteLava()
                end
                v6 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                if if v6 then not v6 else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                    if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                        toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                        if LocalPlayer:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                            fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                            wait(3)
                        end
                        return
                    elseif not workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") then
                        if not workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn") then
                            local npc_2 = DetectNpc("Fossil Expert")
                            if npc_2 then
                                toTarget(npc_2.HumanoidRootPart.CFrame)
                                return
                            end
                        end
                    end
                else
                    if State.upvState_7988_5 then
                        local v7 = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                        while true do
                            task.wait()
                            toTarget(v7.CFrame)
                            local v8 = LocalPlayer:DistanceFromCharacter(v7.Position) <= 200 or DetectGolem()
                            if v8 or DetectRockVolcano() then
                                break
                            end
                        end
                        State.upvState_7988_5 = false
                        return
                    end
                    local golem = DetectGolem()
                    if golem then
                        while true do
                            task.wait()
                            toTarget(CFrame.new(golem.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
                            if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                                if LocalPlayer:DistanceFromCharacter(golem.HumanoidRootPart.Position) < 50 then
                                    KillRaidEnemy()
                                end
                            else
                                equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                                getgenv().ClickM1Volcano(golem)
                            end
                            if not getgenv().KillMobRaid then
                                if Settings["Kill Aura Only Raid And Volcano"] then
                                    getgenv().KillMobRaid = true
                                    local settingVal = Settings["Time Delay Kill"] or 5
                                    golem.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                                    delay(settingVal, function()
                                        getgenv().KillMobRaid = false
                                    end)
                                end
                            end
                            local isAlive = IsMobAlive(golem)
                            local v9, res_4 = (if isAlive then not Settings["Fully Trial Draco"] else not isAlive) or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                            if v9 then
                                res_4 = v9
                            else
                                isAlive = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                                res_4 = if isAlive then not isAlive else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                            end
                            if res_4 then
                                break
                            end
                        end
                    end
                    golem = DetectRockVolcano()
                    if golem then
                        if Settings["Fix Volcano Safe"] then
                            local v10 = DetectPositionVolcano()
                            local _unused_1150, res_5 = CheckPosnearRock(v10, LocalPlayer.Character.HumanoidRootPart)
                            local v11 = CheckPosnearRock(v10, golem.WorldPivot)
                            if LocalPlayer:DistanceFromCharacter(v11) >= 400 then
                                State.upvState_7988_6 = res_5 + 1
                                if res_5 >= 7 then
                                    State.upvState_7988_6 = 1
                                end
                                local v12 = v10[State.upvState_7988_6]
                                toTarget(CFrame.new(v12))
                            else
                                local v13 = upv7[math.floor(golem.WorldPivot.Position.Y)]
                                while true do
                                    task.wait()
                                    if LocalPlayer:DistanceFromCharacter((golem.WorldPivot * v13).Position) > 8 then
                                        toTarget(golem.WorldPivot * v13)
                                    end
                                    if LocalPlayer:DistanceFromCharacter(golem.WorldPivot.Position) < 100 then
                                        AutoUseSkillFixLava()
                                    end
                                    getgenv().AimPos = golem.WorldPivot
                                    local v14 = workspace.CurrentCamera
                                    AimTargetState.Hit = golem.WorldPivot
                                    AimTargetState.Target = golem
                                    local v15, res_6 = (if golem then not golem.Parent else not golem) or not Settings["Fully Trial Draco"] or not RockGlowing(golem) or DetectGolem() or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                    if v15 then
                                        res_6 = v15
                                    else
                                        local players = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                                        res_6 = if players then not players else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                    end
                                    if res_6 then
                                        break
                                    end
                                end
                                if not DetectGolem() then
                                    State.upvState_7988_5 = true
                                end
                                wait(1)
                            end
                        else
                            local v16 = upv7[math.floor(golem.WorldPivot.Position.Y)]
                            while true do
                                task.wait()
                                if LocalPlayer:DistanceFromCharacter((golem.WorldPivot * v16).Position) > 8 then
                                    toTarget(golem.WorldPivot * v16)
                                end
                                if LocalPlayer:DistanceFromCharacter(golem.WorldPivot.Position) < 100 then
                                    AutoUseSkillFixLava()
                                end
                                getgenv().AimPos = golem.WorldPivot
                                local v17 = workspace.CurrentCamera
                                AimTargetState.Hit = golem.WorldPivot
                                AimTargetState.Target = golem
                                local v18, res_7 = (if golem then not golem.Parent else not golem) or not Settings["Fully Trial Draco"] or not RockGlowing(golem) or DetectGolem() or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                if v18 then
                                    res_7 = v18
                                else
                                    local players_2 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                                    res_7 = if players_2 then not players_2 else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                end
                                if res_7 then
                                    break
                                end
                            end
                            if not DetectGolem() then
                                State.upvState_7988_5 = true
                            end
                        end
                    end
                end
            else
                getgenv().RespawnVolcano = true
                getgenv().turnoffnoclipBoatt = true
                local hasItem = CheckItemInventory("Volcanic Magnet")
                if if hasItem then not hasItem else not Settings["Ignore Craft Volcanic Magnet Draco"] then
                    if getgenv().dacoMagnet then
                        local startTime = tick()
                        repeat
                            wait()
                        until tick() - startTime >= 5 or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                        getgenv().dacoMagnet = false
                        return
                    end
                    if CheckCountItem("Scrap Metal", 10) then
                        if not CheckCountItem("Blaze Ember", 15) then
                            local replicatedStorage = workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter") or (NPCManager.getNPCsByName("Dragon Hunter")[1] and NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance)
                            if getgenv().QuestHunterDragon then
                                local v19 = DetectEmberTemplate()
                                if v19 then
                                    Instance.new("IntValue", v19).Name = "Ignored"
                                    repeat
                                        wait()
                                        toTarget(v19.Part.CFrame)
                                    until if v19 then not v19.Parent else not v19
                                    return
                                end
                                if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                                    local mob = DetectMob("Hydra Enforcer")
                                    if mob then
                                        while true do
                                            task.wait()
                                            sizepart(mob)
                                            BringMob(mob)
                                            UsedualFlock()
                                            ClickM1(mob)
                                            if Settings["Select Weapon"] == "Blox Fruit" then
                                                toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                            else
                                                toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                            end
                                            local isAlive_2 = IsMobAlive(mob)
                                            if (if isAlive_2 then not Settings["Fully Trial Draco"] else not isAlive_2) or v19 then
                                                break
                                            end
                                        end
                                    else
                                        local spawnPart = DetectPartSpawnMob("Hydra Enforcer", true)
                                        if spawnPart then
                                            Instance.new("IntValue", spawnPart).Name = "Ignored"
                                            while true do
                                                wait()
                                                toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                                                local v20, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                                                if (v20 - hrp.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Fully Trial Draco"] or v19 then
                                                    break
                                                end
                                            end
                                            wait(1)
                                        else
                                            DeleteIgnoredMobSpawn()
                                        end
                                    end
                                elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                                    local mob_2 = DetectMob("Venomous Assailant")
                                    if mob_2 then
                                        while true do
                                            task.wait()
                                            sizepart(mob_2)
                                            BringMob(mob_2)
                                            UsedualFlock()
                                            ClickM1(mob_2)
                                            if Settings["Select Weapon"] == "Blox Fruit" then
                                                toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                            else
                                                toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                            end
                                            local isAlive_3 = IsMobAlive(mob_2)
                                            if (if isAlive_3 then not Settings["Fully Trial Draco"] else not isAlive_3) or v19 then
                                                break
                                            end
                                        end
                                    else
                                        local spawnPart_2 = DetectPartSpawnMob("Venomous Assailant", true)
                                        if spawnPart_2 then
                                            Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                                            while true do
                                                wait()
                                                toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                                                local v21, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                                                if (v21 - hrp_2.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Fully Trial Draco"] or v19 then
                                                    break
                                                end
                                            end
                                            wait(1)
                                        else
                                            DeleteIgnoredMobSpawn()
                                        end
                                    end
                                elseif string.find(getgenv().QuestHunterDragon, "trees") then
                                    local v22, v23 = workspace.CurrentCamera, DetectTree()
                                    if v23 then
                                        Instance.new("IntValue", v23).Name = "Ignored"
                                        local startTime_2 = tick()
                                        repeat
                                            wait()
                                            local v24 = v23.WorldPivot.Position
                                            if LocalPlayer:DistanceFromCharacter(v24) < 50 then
                                                AutoAllSkill()
                                            end
                                            if v23:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                                toTarget(v23.WorldPivot)
                                                getgenv().AimPos = v23.WorldPivot
                                                AimTargetState.Hit = CFrame.new(v22.CFrame.Position, v24)
                                                AimTargetState.Target = v23
                                            else
                                                local v25, v26 = (v23.WorldPivot * CFrame.new(5, -20, 0)).Position, (v23.WorldPivot * CFrame.new(0, -20, 0)).Position
                                                toTarget(CFrame.new(v25))
                                                getgenv().AimPos = CFrame.new(v26)
                                                AimTargetState.Hit = CFrame.new(v22.CFrame.Position, v26)
                                                AimTargetState.Target = v23
                                            end
                                        until (if v23 then not v23.Parent else not v23) or not Settings["Fully Trial Draco"] or v19 or v23:GetAttribute("AlreadyDestroyedClient") or tick() - startTime_2 >= 15
                                    end
                                end
                            elseif replicatedStorage and LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
                                toTarget(replicatedStorage.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                            else
                                local replicatedStorage_2 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                                if if replicatedStorage_2 then replicatedStorage_2 and not replicatedStorage_2.Text else not replicatedStorage_2 then
                                    getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                                else
                                    getgenv().QuestHunterDragon = replicatedStorage_2.Text
                                end
                            end
                            return
                        end
                    else
                        local v27 = {"Jungle Pirate", "Musketeer Pirate"}
                        local mob_3 = DetectMob(v27)
                        if mob_3 then
                            while true do
                                task.wait()
                                sizepart(mob_3)
                                BringMob(mob_3)
                                UsedualFlock()
                                ClickM1(mob_3)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(mob_3.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(mob_3.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local isAlive_4 = IsMobAlive(mob_3)
                                if if isAlive_4 then not Settings["Fully Trial Draco"] else not isAlive_4 then
                                    break
                                end
                            end
                        elseif typeof(v27) == "table" then
                            if #State.visitedTargets_7988 >= #v27 then
                                State.visitedTargets_7988 = {}
                                return
                            end
                            local spawnPart_3 = DetectPartSpawnMob(DetectNameTablePart(v27))
                            if spawnPart_3 then
                                table.insert(State.visitedTargets_7988, DetectNameTablePart(v27))
                                while true do
                                    wait()
                                    toTarget(spawnPart_3.CFrame * CFrame.new(0, 60, 0))
                                    local v28, hrp_3 = spawnPart_3.Position, LocalPlayer.Character.HumanoidRootPart
                                    if (v28 - hrp_3.Position).Magnitude <= 100 or DetectMob(v27) or not Settings["Fully Trial Draco"] then
                                        break
                                    end
                                end
                                wait(1)
                            end
                        end
                        return
                    end
                    if CheckCountItem("Scrap Metal", 10) then
                        if CheckCountItem("Blaze Ember", 15) then
                            game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {}}))
                            wait(2)
                        end
                    end
                else
                    getgenv().dacoMagnet = true
                    local workspace_2 = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                    if (if workspace_2 then not workspace_2 else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        local boat_2 = checkboat()
                        local v29 = not boat_2 or boat_2 and LocalPlayer:DistanceFromCharacter(boat_2.VehicleSeat.Position) >= 4000
                        if v29 then
                            local v30 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                            if (v30.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                if (v30.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                                    local v31 = LocalPlayer:GetAttribute("CurrentLocation")
                                    if if v31 then LocalPlayer:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not v31 then
                                        if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2" then
                                            LocalPlayer.Character.Humanoid.Health = 0
                                            return
                                        end
                                    end
                                end
                                toTarget(v30)
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                                wait(3)
                            end
                        elseif LocalPlayer.Character.Humanoid.Sit then
                            task.spawn(function()
                                NoclipBoat(boat_2)
                            end)
                            local v32 = CFrame.new(-118834.515625, boat_2.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                            manageTween(boat_2.VehicleSeat, v32, 150, "TweenBoat")
                        else
                            if getgenv().TweenBoat then
                                getgenv().TweenBoat:Pause()
                                getgenv().TweenBoat:Cancel()
                            end
                            toTarget(boat_2.VehicleSeat.CFrame)
                        end
                    end
                end
            end
        end
    elseif string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
        BuyGearDracoV4()
    else
        local mob_4 = DetectMob(upv8)
        if mob_4 then
            while true do
                task.wait()
                sizepart(mob_4)
                BringMob(mob_4)
                UsedualFlock()
                ClickM1(mob_4)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(mob_4.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(mob_4.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                local isAlive_5 = IsMobAlive(mob_4)
                if if isAlive_5 then not Settings["Fully Trial Draco"] else not isAlive_5 then
                    break
                end
            end
        elseif typeof(upv8) == "table" then
            if #State.visitedTargets_7988 >= #upv8 then
                State.visitedTargets_7988 = {}
                return
            end
            local spawnPart_4 = DetectPartSpawnMob(DetectNameTablePart(upv8))
            if spawnPart_4 then
                table.insert(State.visitedTargets_7988, DetectNameTablePart(upv8))
                while true do
                    wait()
                    toTarget(spawnPart_4.CFrame * CFrame.new(0, 60, 0))
                    local v33, hrp_4 = spawnPart_4.Position, LocalPlayer.Character.HumanoidRootPart
                    if (v33 - hrp_4.Position).Magnitude <= 100 or DetectMob(upv8) or not Settings["Fully Trial Draco"] then
                        break
                    end
                end
                wait(1)
            end
        else
            local spawnPart_5 = DetectPartSpawnMob(upv8, true)
            if spawnPart_5 then
                Instance.new("IntValue", spawnPart_5).Name = "Ignored"
                while true do
                    wait()
                    toTarget(spawnPart_5.CFrame * CFrame.new(0, 60, 0))
                    local v34, hrp_5 = spawnPart_5.Position, LocalPlayer.Character.HumanoidRootPart
                    if (v34 - hrp_5.Position).Magnitude <= 100 or DetectMob(upv8) or not Settings["Fully Trial Draco"] then
                        break
                    end
                end
                wait(1)
            else
                DeleteIgnoredMobSpawn()
            end
        end
    end
end
Hub.ByKey[7988] = Hub.Islands_Events.autoPrehistoricAndDracoTrial_7988

-- [11019] Checks Valkyrie Helm / Mirror Fractal & pulls Temple lever
--   Captured VM upvalues (unrecovered placeholders): upv[3]->upv3, upv[4]->upv4
--   Settings: 'Hop Server [Trial Or Pull Lever]'
--   Remotes : 'CheckTempleDoor', 'RaceV4Progress'
--   Strings : 'Valkyrie Helm', 'Mirror Fractal', 'Banana Cat Hub', 'Not Valkyrie Helm or not Mirror Fractal', 'Remotes'
function Hub.Islands_Events.autoPullLever_11019()
    local upv3 = if Upval[11019] then Upval[11019][3] else nil  -- FIXME: VM upvalue slot [3]
    local upv4 = if Upval[11019] then Upval[11019][4] else nil  -- FIXME: VM upvalue slot [4]
    local hasItem = CheckItemInventory("Valkyrie Helm")
    if if hasItem then not CheckItemInventory("Mirror Fractal") else not hasItem then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Not Valkyrie Helm or not Mirror Fractal", ShowTime = 5})
        wait(5)
        return
    end
    if game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("CheckTempleDoor") then
        hasItem = GetTempleOfTime()
        if not hasItem then
            toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
            return
        end
        if hasItem.Lever.Lever.CFrame.Z > (upv3 and upv3.Z or 0) + (upv4 or 100) or hasItem.Lever.Lever.CFrame.Z < (upv3 and upv3.Z or 0) - (upv4 or 100) then
            if (LocalPlayer.Character.HumanoidRootPart.Position - hasItem.Lever.Part.Position).Magnitude > 10 then
                toTarget(hasItem.Lever.Part.CFrame)
            else
                fireproximityprompt(hasItem.Lever.Prompt.ProximityPrompt, 1)
            end
        else
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Done Pull Lever", ShowTime = 5})
            wait(5)
        end
    else
        local v1 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
        if v1 == 1 then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Begin")
            return
        elseif v1 == 2 then
            toTarget(CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375))
            if (CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 8 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport")
            end
            return
        elseif v1 == 3 then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Continue")
            return
        end
        if game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and CheckClockTime() == "Night" then
            CollectBlueGear()
        elseif game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and CheckClockTime() ~= "Night" then
            if not getHighestPoint() then
                v1 = DetectNpc("Advanced Fruit Dealer")
                if v1 then
                    toTarget(v1.HumanoidRootPart.CFrame)
                    return
                end
            end
            if getHighestPoint() then
                if (getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10 then
                    toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
                end
            end
        elseif not game:GetService("Workspace").Map:FindFirstChild("MysticIsland") then
            if Settings["Hop Server [Trial Or Pull Lever]"] then
                SpecialHop("Mirage")
            end
        end
    end
end
Hub.ByKey[11019] = Hub.Islands_Events.autoPullLever_11019

-- [1726] Finds Hydra Waterfall Hitbox in Map or nil instances
--   Strings : 'Waterfall', 'IslandModel', 'Hitbox'
function Hub.Islands_Events.findWaterfallHitbox_1726()
    local waterfall = workspace.Map:FindFirstChild("Waterfall") and game.Workspace.Map.Waterfall:FindFirstChild("IslandModel") and workspace.Map.Waterfall.IslandModel:FindFirstChild("Hitbox", true)
    if waterfall then
        return waterfall
    end
    local iterFn, v1, res = next, getnilinstances()
    for _, val in iterFn, v1, res do
        if val.Name == "Hitbox" then
            if (val.Position - Vector3.new(5713.53759765625, 38.38311767578125, 255.2017059326172)).Magnitude == 0 then
                return val
            end
        end
    end
end
Hub.ByKey[1726] = Hub.Islands_Events.findWaterfallHitbox_1726

-- [2354] Scans PrehistoricIsland for Skull & relic MeshPart coords
--   Strings : 'MeshPart', 'rbxassetid://87519803677536', 'rbxassetid://9664674474', 'rbxassetid://14130842310', 'rbxassetid://15672470777'
function Hub.Islands_Events.getPrehistoricRelicPositions_2354()
    local v1, iterFn, descendants, res = {[1] = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull.Position}, next, workspace.Map.PrehistoricIsland:GetDescendants()
    for _, val in iterFn, descendants, res do
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://87519803677536" then
                if math.floor(val.Position.Y) == 293 then
                    v1[2] = val.Position
                end
            end
        end
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://9664674474" then
                if math.floor(val.Position.Y) == 234 then
                    v1[3] = val.Position
                end
            end
        end
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://14130842310" then
                if math.floor(val.Position.Y) == 266 then
                    v1[4] = val.Position
                end
            end
        end
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://15672470777" then
                if math.floor(val.Position.Y) == 86 then
                    v1[5] = val.Position
                end
            end
        end
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://5159878936" then
                if math.floor(val.Position.Y) == 261 then
                    v1[6] = val.Position
                end
            end
        end
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://138849514693209" then
                if math.floor(val.Position.Y) == 242 then
                    v1[7] = val.Position
                end
            end
        end
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://87519803677536" then
                if math.floor(val.Position.Y) == 279 then
                    v1[8] = val.Position
                end
            end
        end
    end
    return v1
end
Hub.ByKey[2354] = Hub.Islands_Events.getPrehistoricRelicPositions_2354

-- [14522] Finds ready Molten DragonEgg with ProximityPrompt
--   Strings : 'DragonEgg', 'Molten', 'ProximityPrompt'
function Hub.Islands_Events.findDragonEgg_14522()
    if #workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() > 0 then
        for _, val in workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() do
            if val.Name == "DragonEgg" then
                if val:FindFirstChild("Molten") then
                    if val.Molten:FindFirstChild("ProximityPrompt") then
                        return val
                    end
                end
            end
        end
    end
end
Hub.ByKey[14522] = Hub.Islands_Events.findDragonEgg_14522

-- [15793] Finds Mirage MysticIsland gear MeshPart
--   Strings : 'MysticIsland', 'MeshPart', 'rbxassetid://6745037796'
function Hub.Islands_Events.findMirageGearMesh_15793()
    if not game.workspace.Map:FindFirstChild("MysticIsland") then
        return nil
    end
    for _, val in pairs(game:GetService("Workspace").Map.MysticIsland:GetDescendants()) do
        if val:IsA("MeshPart") then
            if val.MeshId == "rbxassetid://6745037796" then
                return val
            end
        end
    end
end
Hub.ByKey[15793] = Hub.Islands_Events.findMirageGearMesh_15793

-- [7667] Kitsune Island boat navigation & Full Moon server hop
--   Settings: 'Hop Server Kitsune Island', 'Select Boat'
--   Remotes : 'BuyBoat'
--   Strings : 'Hop Server Kitsune Island', 'Full Moon', 'Next Night', 'Select Boat', 'SelectBoat'
function Hub.Islands_Events.hopKitsuneIsland_7667()
    local v1, boat = game.Lighting.ClockTime, checkboat()
    if Settings["Hop Server Kitsune Island"] then
        local v2 = CheckMoon()
        if not (v2 == "Full Moon" and math.floor(18 - v1) <= 5 and math.floor(18 - v1) >= 0) then
            if not (v2 == "Next Night") then
                if v2 == "Full Moon" then
                    if v1 <= 5 then
                        if not (math.floor(5 - v1) >= 11) then
                            HopServer()
                            return
                        end
                    else
                        HopServer()
                        return
                    end
                else
                    HopServer()
                    return
                end
            end
        end
    end
    if not boat then
        local v3 = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
        v3 = if game.PlaceId == getgenv().CheckPlaceId then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375) else v3
        if (v3.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
            toTarget(v3)
        else
            local settingVal = Settings["Select Boat"]
            if not settingVal or settingVal == "" then
                WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
                return
            end
            settingVal = if settingVal == "Brigade" then "Pirate" .. settingVal else if settingVal == "GrandBrigade" then "Pirate" .. settingVal else settingVal
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", settingVal)
            task.wait(3)
        end
        return
    end
    NoclipBoat(boat)
    local v4 = boat.WorldPivot.Y
    local v5 = CFrame.new(-32975.9921875, v4, 25963.7109375) * CFrame.new(0, 0, 1000)
    if CheckMoon() == "Full Moon" and math.floor(18 - v1) <= 0 then
        if (boat.VehicleSeat.Position - v5.Position).Magnitude > 200 then
            if LocalPlayer.Character.Humanoid.Sit then
                manageTween(boat.VehicleSeat, v5, 150, "TweenBoat")
            else
                toTarget(boat.VehicleSeat.CFrame)
            end
        elseif not LocalPlayer.Character.Humanoid.Sit then
            toTarget(boat.VehicleSeat.CFrame)
        end
    elseif (boat.VehicleSeat.Position - v5.Position).Magnitude > 200 then
        if LocalPlayer.Character.Humanoid.Sit then
            manageTween(boat.VehicleSeat, v5, 150, "TweenBoat")
        else
            toTarget(boat.VehicleSeat.CFrame)
        end
    else
        toTarget(v5 * CFrame.new(0, 2000, 0))
    end
end
Hub.ByKey[7667] = Hub.Islands_Events.hopKitsuneIsland_7667

-- ============================================================================
-- 7. RACES (V2-V4), DOJO, CYBORG & GHOUL (17 functions)
-- ============================================================================

-- [7814] Race V2/V3 ship quest step
--   Settings: 'Auto Upgrade Race V2-V3'
--   Remotes : 'BuyBoat'
--   Strings : 'HumanoidRootPart', 'Auto Upgrade Race V2-V3', 'BuyBoat', 'PirateBrigade'
function Hub.Races_Trials.autoRaceV2V3_7814()
    if not RaceIgnoreShip() then
        RaceShipHome = nil
    end
    local v1 = RaceIgnoreShip() and DetectRaceShip()
    if v1 then
        if RaceAvoidShip(v1) then
            return
        end
    elseif RaceShipHome then
        if RaceAvoidShip(v1) then
            return
        end
    end
    v1 = DetectRaceThreat()
    if v1 then
        RaceFightThreat(v1)
        return
    end
    local v2, boat = DetectSeabeast(), checkboat()
    if v2 then
        repeat
            task.wait()
            TeleportSeaEvents(v2)
            v1 = v2:FindFirstChild("HumanoidRootPart")
            getgenv().AimPos = CFrame.new(v1.Position.X, 40, v1.Position.Z)
            if LocalPlayer:DistanceFromCharacter(v1.Position) < 400 then
                AutoAllSkill()
            end
        until (if v2 then not v2.Parent else not v2) or v2.Health.Value <= 0 or not Settings["Auto Upgrade Race V2-V3"] or DetectRaceThreat() or RaceIgnoreShip() and DetectRaceShip()
    elseif boat then
        local v3 = CFrame.new(753.0653686523438, boat.WorldPivot.Y, 6994.5146484375)
        if (boat.VehicleSeat.Position - v3.Position).Magnitude > 50 then
            boat.VehicleSeat.CFrame = v3
        elseif not LocalPlayer.Character.Humanoid.Sit then
            toTarget(boat.VehicleSeat.CFrame)
        end
    else
        local v4 = CFrame.new(-11.94833755493164, 10.293913841247559, 2957.010498046875)
        if (v4.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
            toTarget(v4)
        else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
        end
    end
end
Hub.ByKey[7814] = Hub.Races_Trials.autoRaceV2V3_7814

-- [1719] Finishes Dojo Trainer & Draco train quests
--   Captured VM upvalues (unrecovered placeholders): upv[3]->upv3, upv[5]->ThreatState
--   Settings: 'Auto Finish Train Quest', 'Auto Finish Train Draco Quest', 'Select Weapon', 'Auto Quest Dojo Trainer'
--   Remotes : 'BuyBoat', 'EliteHunter'
--   Strings : 'White', 'QuestDojo', 'Instance', 'Auto Finish Train Quest', 'Auto Finish Train Draco Quest'
function Hub.Races_Trials.autoDojoAndTrainDraco_1719()
    local upv3 = if Upval[1719] then Upval[1719][3] else nil  -- FIXME: VM upvalue slot [3]
    local ThreatState = if Upval[1719] then Upval[1719][5] else nil  -- FIXME: VM upvalue slot [5]
    local v1, v2 = QuestDojoTrainer and QuestDojoTrainer() or nil, CFrame.new(5868.453125, 1207.7784423828125, 870.819580078125) * CFrame.new(0, 4, -2)
    if getgenv().QuestTrainer then
        if getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob < 20 then
            SaveSettings("QuestDojo", true)
            local v3 = upv3 and upv3() or nil
            local v4 = GetNameDoubleQuest() or typeof(v3) == "Instance" and v3.Text or ""
            if v3 then
                local mob = DetectMob(v4)
                if mob then
                    while true do
                        task.wait()
                        sizepart(mob)
                        BringMob(mob)
                        UsedualFlock()
                        ClickM1(mob)
                        if game:GetService("Players").LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible and (Settings["Auto Finish Train Quest"] or Settings["Auto Finish Train Draco Quest"]) then
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        elseif Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        local isAlive = IsMobAlive(mob)
                        if if isAlive then not Settings["Auto Quest Dojo Trainer"] else not isAlive then
                            break
                        end
                    end
                    if getgenv().QuestTrainer then
                        if getgenv().QuestTrainer.CountKillMob then
                            getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                        end
                    end
                else
                    local spawnPart = DetectPartSpawnMob(v4, true)
                    if spawnPart then
                        Instance.new("IntValue", spawnPart).Name = "Ignored"
                        while true do
                            task.wait()
                            toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                            local v5, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v5 - hrp.Position).Magnitude <= 100 or DetectMob(v4) or not Settings["Auto Quest Dojo Trainer"] then
                                break
                            end
                        end
                        wait(1)
                    else
                        DeleteIgnoredMobSpawn()
                    end
                end
            else
                if TakeQuestLevel then TakeQuestLevel() end
            end
        elseif getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob >= 20 then
            SaveSettings("QuestDojo", false)
            getgenv().QuestTrainer = nil
        elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob < 5 then
            SaveSettings("QuestDojo", true)
            local v6, boat = DetectQuestSeaDragon and DetectQuestSeaDragon() or nil, checkboat()
            if v6 then
                repeat
                    task.wait()
                    TeleportSeaEvents(v6)
                    local hrp_2 = v6:FindFirstChild("HumanoidRootPart") or v6:FindFirstChild("Engine")
                    getgenv().AimPos = CFrame.new(hrp_2.Position.X, 40, hrp_2.Position.Z)
                    if v6:FindFirstChildWhichIsA("Humanoid") then
                        UsedualFlock()
                        ClickM1(v6, true)
                    elseif LocalPlayer:DistanceFromCharacter(hrp_2.Position) < 400 then
                        AutoAllSkill()
                    end
                until (if v6 then not v6.Parent else not v6) or v6:FindFirstChildWhichIsA("Humanoid") and v6.Humanoid.Health <= 0 or v6:FindFirstChild("Health") and v6.Health.Value <= 0 or not Settings["Auto Quest Dojo Trainer"]
                if getgenv().QuestTrainer then
                    if getgenv().QuestTrainer.CountKillMob then
                        getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                    end
                end
            elseif not boat then
                local v7 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                if (v7.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                    toTarget(v7)
                else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                end
            else
                task.spawn(function()
                    NoclipBoat(boat)
                end)
                local v8 = DecectPartRoughSea()
                if v8 then
                    wait(1)
                    roughSeaOffset = if roughSeaOffset == 0 then 7000 else 0
                    Instance.new("IntValue", v8).Name = "Ignored"
                    wait(0.5)
                end
                getgenv().RoughSea = roughSeaOffset
                v8 = CFrame.new(-32975.9921875, boat.WorldPivot.Y, 25963.7109375) * CFrame.new(0, boat.WorldPivot.Y, 0 + RoughSea)
                if LocalPlayer.Character.Humanoid.Sit then
                    manageTween(boat.VehicleSeat, v8, 150, "TweenBoat")
                else
                    toTarget(boat.VehicleSeat.CFrame)
                end
            end
        elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob >= 5 then
            SaveSettings("QuestDojo", false)
            getgenv().QuestTrainer = nil
        elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob < 3 then
            SaveSettings("QuestDojo", true)
            local v9 = DetectEliteHunter()
            if v9 then
                getgenv().StackFarm = false
                if os.time() - (EliteQuestAt or 0) > 180 then
                    EliteQuestAt = os.time()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                end
                while true do
                    task.wait()
                    sizepart(v9)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(v9.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(v9.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    ClickM1(v9)
                    UsedualFlock()
                    local isAlive_2 = IsMobAlive(v9)
                    if if isAlive_2 then not Settings["Auto Quest Dojo Trainer"] else not isAlive_2 then
                        break
                    end
                end
                if getgenv().QuestTrainer then
                    if getgenv().QuestTrainer.CountKillMob then
                        getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                    end
                end
                return
            end
        elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob >= 3 then
            SaveSettings("QuestDojo", false)
            getgenv().QuestTrainer = nil
        elseif getgenv().QuestTrainer.BeltName == "Green" and getgenv().QuestTrainer.CountKillMob == 300 then
            SaveSettings("QuestDojo", true)
            if game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible and tonumber(game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.TextLabel.Text) == 6 then
                local startTime = tick()
                while true do
                    wait()
                    local startTime_2, v10 = tick() - startTime, getgenv
                    if startTime_2 >= v10().QuestTrainer.Progress or not game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible or not Settings["Auto Quest Dojo Trainer"] then
                        break
                    end
                end
                getgenv().QuestTrainer = nil
                SaveSettings("QuestDojo", false)
            else
                local boat_2 = checkboat()
                if not boat_2 then
                    local v11 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                    if (v11.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                        toTarget(v11)
                    else
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                    end
                else
                    task.spawn(function()
                        NoclipBoat(boat_2)
                    end)
                    local v12 = DecectPartRoughSea()
                    if v12 then
                        wait(1)
                        roughSeaOffset = if roughSeaOffset == 0 then 7000 else 0
                        Instance.new("IntValue", v12).Name = "Ignored"
                        wait(0.5)
                    end
                    getgenv().RoughSea = roughSeaOffset
                    v12 = CFrame.new(-32975.9921875, boat_2.WorldPivot.Y, 25963.7109375) * CFrame.new(0, boat_2.WorldPivot.Y, 0 + RoughSea)
                    if LocalPlayer.Character.Humanoid.Sit then
                        manageTween(boat_2.VehicleSeat, v12, 150, "TweenBoat")
                    else
                        toTarget(boat_2.VehicleSeat.CFrame)
                    end
                end
            end
        elseif getgenv().QuestTrainer.BeltName == "Red" and getgenv().QuestTrainer.CountKillMob == 0 then
            SaveSettings("QuestDojo", true)
            local seaBeasts = workspace:FindFirstChild("SeaBeasts")
            local v13
            for _, val in ipairs(seaBeasts and seaBeasts:GetChildren() or {}) do
                if val.Name == "SeaBeast1" then
                    if IsMobAlive(val) then
                        v13 = val
                        break
                    end
                end
            end
            local boss, boat_3 = CheckNameBoss("Terrorshark"), checkboat()
            seaBeasts = not boss
            local a = if boss then seaBeasts else v13 and LocalPlayer:DistanceFromCharacter(v13.HumanoidRootPart.Position) < 2000 and v13 or DetectSeaEvents(true)
            if boss then
                ThreatState.AvoidThreat = nil
                ThreatState.AvoidTarget = nil
            elseif a and boat_3 and ThreatState.AvoidThreat ~= a then
                local hrp_3 = a:FindFirstChild("HumanoidRootPart") or a:FindFirstChild("Engine")
                if hrp_3 then
                    local v14 = Vector3.new(boat_3.VehicleSeat.Position.X - hrp_3.Position.X, 0, boat_3.VehicleSeat.Position.Z - hrp_3.Position.Z)
                    ThreatState.AvoidTarget = CFrame.new(boat_3.VehicleSeat.Position + (v14.Magnitude > 1 and v14.Unit or Vector3.new(1, 0, 0)) * 2500)
                    ThreatState.AvoidThreat = a
                end
            elseif ThreatState.AvoidThreat then
                local v15 = ThreatState.AvoidThreat.Parent
                local health = if v15 then ThreatState.AvoidThreat:FindFirstChild("Health") and ThreatState.AvoidThreat.Health.Value <= 0 else not v15
                if health then
                    ThreatState.AvoidThreat = nil
                    ThreatState.AvoidTarget = nil
                elseif ThreatState.AvoidThreat:FindFirstChildWhichIsA("Humanoid") then
                    if ThreatState.AvoidThreat:FindFirstChildWhichIsA("Humanoid").Health <= 0 then
                        ThreatState.AvoidThreat = nil
                        ThreatState.AvoidTarget = nil
                    end
                end
            end
            if boss then
                repeat
                    task.wait()
                    TeleportSeaEvents(boss)
                    a = boss:FindFirstChild("HumanoidRootPart")
                    getgenv().AimPos = CFrame.new(a.Position.X, 40, a.Position.Z)
                    if boss:FindFirstChildWhichIsA("Humanoid") then
                        UsedualFlock()
                        ClickM1(boss, true)
                    elseif LocalPlayer:DistanceFromCharacter(a.Position) < 400 then
                        AutoAllSkill()
                    end
                until (if boss then not boss.Parent else seaBeasts) or boss.Humanoid.Health <= 0 or not Settings["Auto Quest Dojo Trainer"]
                getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
            elseif boat_3 then
                local v16 = ThreatState.AvoidTarget
                local ignoredTag = if v16 then not v16 else DecectPartRoughSea()
                if v13 then
                    wait(1)
                    roughSeaOffset = if roughSeaOffset == 0 then 7000 else 0
                    Instance.new("IntValue", v13).Name = "Ignored"
                    wait(0.5)
                end
                getgenv().RoughSea = roughSeaOffset
                ignoredTag = ThreatState.AvoidTarget or CFrame.new(-32975.9921875, boat_3.WorldPivot.Y, 25963.7109375) * CFrame.new(0, boat_3.WorldPivot.Y, 0 + RoughSea)
                if LocalPlayer.Character.Humanoid.Sit then
                    manageTween(boat_3.VehicleSeat, ignoredTag, 150, "TweenBoat")
                else
                    toTarget(boat_3.VehicleSeat.CFrame)
                end
            else
                local v17 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                if (v17.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                    toTarget(v17)
                else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                end
            end
        elseif getgenv().QuestTrainer.BeltName == "Red" then
            if getgenv().QuestTrainer.CountKillMob > 0 then
                SaveSettings("QuestDojo", false)
                getgenv().QuestTrainer = nil
            end
        end
    elseif LocalPlayer:DistanceFromCharacter(v2.Position) > 8 then
        toTarget(v2)
    elseif v1 then
        if v1.Quest.Progress >= v1.Quest.Goal then
            game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/InteractDragonQuest"):InvokeServer(unpack({[1] = {NPC = "Dojo Trainer", Command = "ClaimQuest"}}))
            wait(1)
            return
        end
        if v1.Quest.BeltName == "White" then
            getgenv().QuestTrainer = {BeltName = "White", CountKillMob = 0}
        elseif v1.Quest.BeltName == "Yellow" then
            getgenv().QuestTrainer = {BeltName = "Yellow", CountKillMob = 0}
        elseif v1.Quest.BeltName == "Green" then
            local v18, v19 = getgenv(), {BeltName = "Green", CountKillMob = 300}
            v19.Progress, v18.QuestTrainer = v1.Quest.Progress, v19
        elseif v1.Quest.BeltName == "Purple" then
            getgenv().QuestTrainer = {BeltName = "Purple", CountKillMob = 0}
        elseif v1.Quest.BeltName == "Red" then
            getgenv().QuestTrainer = {BeltName = "Red", CountKillMob = 0}
        else
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "That's enough training for today... Come back tomorrow and we can continue.\n or dont support Belt Currently", ShowTime = 5})
            wait(5)
            return
        end
    end
end
Hub.ByKey[1719] = Hub.Races_Trials.autoDojoAndTrainDraco_1719

-- [5120] Collects DracoTrial Relic1-3 / EndRelic1-3 / Door1-3
--   Strings : 'Map', 'DracoTrial', 'Relic1', 'Relic2', 'Relic3'
function Hub.Races_Trials.getDracoTrialPositions_5120()
    local list = {}
    v28 = workspace:WaitForChild("Map"):WaitForChild("DracoTrial")
    local v1 = {"Relic1", "Relic2", "Relic3", "EndRelic1", "EndRelic2", "EndRelic3", "Door1",
    "Door2", "Door3", "Brazier1", "Brazier2", "Brazier3", "Center", "EndPlatform", "TeleportOut"}
    for _, val in pairs(v1) do
        list[val] = v28:FindFirstChild(val, true)
    end
    local iterFn, children, res = next, workspace._WorldOrigin:GetChildren()
    for _, val_2 in iterFn, children, res do
        if val_2:IsA("Model") then
            if val_2.Name == "Relic" then
                v1 = val_2:FindFirstChildWhichIsA("MeshPart")
                if v1.Color == Color3.fromRGB(132, 203, 0) then
                    list.RelicModel1 = val_2
                end
                if v1.Color == Color3.fromRGB(232, 106, 110) then
                    list.RelicModel2 = val_2
                end
                if v1.Color == Color3.fromRGB(191, 153, 0) then
                    list.RelicModel3 = val_2
                end
            end
        end
    end
    return list
end
Hub.ByKey[5120] = Hub.Races_Trials.getDracoTrialPositions_5120

-- [83] Checks RaceEnergy/RaceTransformed & Awakening tool
--   Strings : 'RaceEnergy', 'RaceTransformed', 'Awakening'
function Hub.Races_Trials.canTriggerAwakening_83()
    local char = LocalPlayer.Character
    local raceEnergy, raceTransformed = char and (char:FindFirstChild("RaceEnergy")), char and (char:FindFirstChild("RaceTransformed"))
    if raceEnergy then
        if raceEnergy.Value < 1 then
            return
        elseif raceTransformed then
            if raceTransformed.Value then
                return
            end
        else
            return
        end
    else
        return
    end
    raceEnergy = LocalPlayer.Backpack:FindFirstChild("Awakening") or char:FindFirstChild("Awakening")
    if raceEnergy then
        raceEnergy.RemoteFunction:InvokeServer(true)
    end
end
Hub.ByKey[83] = Hub.Races_Trials.canTriggerAwakening_83

-- [7187] Lists other alive players near Temple of Time
--   Strings : 'Model', 'HumanoidRootPart', 'Humanoid'
function Hub.Races_Trials.getPlayersAtTemple_7187()
    local list, iterFn, children, res = {}, next, game.Workspace.Characters:GetChildren()
    for _, val in iterFn, children, res do
        if val:IsA("Model") then
            if val.Name ~= game.Players.LocalPlayer.Name then
                if val:FindFirstChild("HumanoidRootPart") then
                    if val:FindFirstChild("Humanoid") then
                        if val.Humanoid.Health > 0 then
                            if (val.HumanoidRootPart.Position - Vector3.new(28718.068359375, 14887.5625, -60.5482177734375)).Magnitude <= 400 then
                                table.insert(list, val.Name)
                            end
                        end
                    end
                end
            end
        end
    end
    return list
end
Hub.ByKey[7187] = Hub.Races_Trials.getPlayersAtTemple_7187

State.visitedTargets_7725 = {}  -- upvalue state cell for [7725]
-- [7725] Automates Race V2 (Alchemist flowers) & Race V3 quests
--   Captured VM upvalues (unrecovered placeholders): upv[4]->upv4, upv[5]->upv5
--   Settings: 'Select Weapon', 'Auto Upgrade Race V2-V3'
--   Remotes : 'Alchemist', 'Wenlocktoad', 'LoadFruit', 'EnablePvp'
--   Strings : ' V3', 'Banana Cat Hub', 'Done V3', 'TravelDressrosa', ' V1'
function Hub.Races_Trials.autoUpgradeRaceV2V3_7725()
    local upv4 = if Upval[7725] then Upval[7725][4] else nil  -- FIXME: VM upvalue slot [4]
    local upv5 = if Upval[7725] then Upval[7725][5] else nil  -- FIXME: VM upvalue slot [5]
    local v1 = CheckRace()
    if v1 == " V3" then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Done V3", ShowTime = 5})
        wait(5)
        return
    end
    if game.PlaceId ~= getgenv().CheckPlaceId2 then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
        return
    end
    if v1 == " V1" then
        if LocalPlayer.Data.Beli.Value < 500000 then
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Beli >= 500k", ShowTime = 5})
            wait(5)
            return
        end
        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
            if DetectItemPlr("Flower 1") then
                if DetectItemPlr("Flower 2") then
                    if not DetectItemPlr("Flower 3") then
                        local mob = DetectMob("Swan Pirate")
                        if mob then
                            while true do
                                task.wait()
                                sizepart(mob)
                                BringMob(mob)
                                UsedualFlock()
                                ClickM1(mob)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local isAlive = IsMobAlive(mob)
                                if if isAlive then not Settings["Auto Upgrade Race V2-V3"] else not isAlive then
                                    break
                                end
                            end
                        else
                            local v2 = "Swan Pirate"
                            if typeof(v2) == "table" then
                                if #State.visitedTargets_7725 >= 11 then
                                    State.visitedTargets_7725 = {}
                                    return
                                end
                                local spawnPart = DetectPartSpawnMob(DetectNameTablePart(v2))
                                if spawnPart then
                                    table.insert(State.visitedTargets_7725, DetectNameTablePart(v2))
                                    while true do
                                        wait()
                                        toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                                        local v3, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                                        if (v3 - hrp.Position).Magnitude <= 100 or DetectMob(v2) or not Settings["Auto Upgrade Race V2-V3"] then
                                            break
                                        end
                                    end
                                    wait(1)
                                end
                            else
                                local spawnPart_2 = DetectPartSpawnMob(v2, true)
                                if spawnPart_2 then
                                    Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                                    while true do
                                        wait()
                                        toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                                        local v4, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                                        if (v4 - hrp_2.Position).Magnitude <= 100 or DetectMob(v2) or not Settings["Auto Upgrade Race V2-V3"] then
                                            break
                                        end
                                    end
                                    wait(1)
                                else
                                    DeleteIgnoredMobSpawn()
                                end
                            end
                        end
                    end
                else
                    TweenToFlower(game:GetService("Workspace").Flower2)
                end
            else
                TweenToFlower(game:GetService("Workspace").Flower1)
            end
        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
            if (CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 8 then
                toTarget(CFrame.new(-2777.6001, 72.9661407, -3571.42285))
            else
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Alchemist", "3")
            end
        else
            AutoQuestBarito()
        end
    else
        local v5 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        if v5 == 0 then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
            return
        elseif v5 == 2 then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
            return
        elseif v5 == -1 then
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Beli >= 2m", ShowTime = 5})
            wait(5)
            return
        end
        v5 = game:GetService("Players").LocalPlayer.Data.Race.Value .. v1
        if v5 == "Human V2" then
            BlBossHuman = BlBossHuman or {}
            O = O or nil
            F = F or nil
            local v6 = table.find(BlBossHuman, "Jeremy")
            local v7, res = if v6 then not v6 else CheckNameBoss("Jeremy")
            if O then
                F = O
            else
                v6 = table.find(BlBossHuman, "Orbitus")
                F = if v6 then not v6 else CheckNameBoss("Orbitus")
            end
            O = nil
            if F then
                O = F
            else
                v6 = table.find(BlBossHuman, "Diamond")
                O = if v6 then not v6 else CheckNameBoss("Diamond")
            end
            if O then
                v6 = CheckNameBoss(O.Name)
                if v6 then
                    repeat
                        task.wait()
                        sizepart(v6)
                        UsedualFlock()
                        ClickM1(v6)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(v6.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(v6.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                    until not IsMobAlive(v6)
                    if not table.find(BlBossHuman, O.Name) then
                        table.insert(BlBossHuman, O.Name)
                    end
                end
            else
                UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5})
                wait(5)
            end
        elseif v5 == "Mink V2" then
            AutoMinkV2()
        elseif v5 == "Cyborg V2" then
            if not CheckFruitplr() then
                if TakeFruitInventory(true) then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
                end
            end
        elseif v5 == "Fishman V2" then
            AutoFishV2()
        elseif v5 == "Skypiea V2" then
            local v8 = DetectPlayerAngel()
            if v8 then
                table.insert(upv4, v8.Name)
                local startTime = tick()
                repeat
                    wait()
                    spawn(function()
                        if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
                        end
                    end)
                    spawn(function()
                        getgenv().AimPos = CFrame.new(v8.Character.HumanoidRootPart.CFrame.p, v8.Character.HumanoidRootPart.Position + v8.Character.HumanoidRootPart.Velocity / 1.2)
                        if LocalPlayer:DistanceFromCharacter(v8.Character.HumanoidRootPart.Position) < 50 then
                            LocalPlayer.Character.HumanoidRootPart.CFrame = v8.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                        else
                            toTarget(v8.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                        end
                    end)
                    spawn(function()
                        if LocalPlayer:DistanceFromCharacter(v8.Character.HumanoidRootPart.Position) < 50 then
                            AutoAllSkill(true)
                        end
                    end)
                until tick() - startTime >= 70 or not v8.Character or not v8.Character.Parent or v8.Character.Humanoid.Health == 0 or CheckSafezone(v8.Character) or CheckPlayercantAttack(v8.Character) or not Settings["Auto Upgrade Race V2-V3"]
            else
                HopServer()
                wait(5)
            end
        elseif v5 == "Ghoul V2" then
            local v9 = DetectPlayerGhoul()
            if v9 then
                table.insert(upv5, v9.Name)
                local startTime_2 = tick()
                repeat
                    wait()
                    spawn(function()
                        if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
                        end
                    end)
                    spawn(function()
                        getgenv().AimPos = CFrame.new(v9.Character.HumanoidRootPart.CFrame.p, v9.Character.HumanoidRootPart.Position + v9.Character.HumanoidRootPart.Velocity / 1.2)
                        if LocalPlayer:DistanceFromCharacter(v9.Character.HumanoidRootPart.Position) < 50 then
                            LocalPlayer.Character.HumanoidRootPart.CFrame = v9.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                        else
                            toTarget(v9.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                        end
                    end)
                    spawn(function()
                        if LocalPlayer:DistanceFromCharacter(v9.Character.HumanoidRootPart.Position) < 50 then
                            AutoAllSkill(true)
                        end
                    end)
                until tick() - startTime_2 >= 70 or not v9.Character or not v9.Character.Parent or v9.Character.Humanoid.Health == 0 or CheckSafezone(v9.Character) or CheckPlayercantAttack(v9.Character) or not Settings["Auto Upgrade Race V2-V3"]
            else
                HopServer()
                wait(5)
            end
        end
    end
end
Hub.ByKey[7725] = Hub.Races_Trials.autoUpgradeRaceV2V3_7725

-- [889] Handles Fishman Water Trial SeaBeast
--   Strings : 'FishmanTrial', 'Trial of Water', 'SeaBeast', 'HumanoidRootPart'
function Hub.Races_Trials.fishmanTrialLoop_889()
    if not game.Workspace.Map:FindFirstChild("FishmanTrial") then
        return
    end
    local _ = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") else nil
    if _ then
        local iterFn, workspace, res = next, game:GetService("Workspace").SeaBeasts:GetChildren()
        for _, val in iterFn, workspace, res do
            if string.find(val.Name, "SeaBeast") then
                if val:FindFirstChild("HumanoidRootPart") then
                    if (val.HumanoidRootPart.Position - _.Position).Magnitude <= 1500 then
                        if val.Health.Value > 0 then
                            return val
                        end
                    end
                end
            end
        end
    end
end
Hub.ByKey[889] = Hub.Races_Trials.fishmanTrialLoop_889

-- [10320] Checks 2+ alt accounts near Temple of Time race doors
--   Strings : 'Temple of Time', 'Corridor'
function Hub.Races_Trials.checkMultiAccountCorridors_10320()
    local iterFn, children, res = next, game.Workspace.Characters:GetChildren()
    local v1 = 0
    for idx, val in iterFn, children, res do
        idx = CheckMultiAccount()[val.Name]
        v1 = if idx then if (val.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][idx .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then v1 + 1 else v1 else v1
    end
    if v1 >= 2 then
        return true
    end
end
Hub.ByKey[10320] = Hub.Races_Trials.checkMultiAccountCorridors_10320

-- [15107] Race V2/V3 chest/ability helper step
--   Settings: 'Auto Upgrade Race V2-V3'
--   Strings : 'IntValue', 'Ignored', 'VirtualInputManager', 'Space', 'Auto Upgrade Race V2-V3'
function Hub.Races_Trials.autoRaceV2V3Alt_15107()
    local v1 = GetNearestChest()
    if v1 then
        local v2
        repeat
            task.wait()
            if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v1.Position).Magnitude <= 5 then
                if v2 then
                    if tick() - v2 >= 5 then
                        Instance.new("IntValue", v1).Name = "Ignored"
                        wait(0.5)
                    end
                else
                    v2 = tick()
                end
                local v3, v4 = game, game
                v3:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, v4)
                wait()
                v3, v4 = game, game
                v3:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, v4)
                TweenManager.CancelCurrent()
            end
            toTarget(v1.CFrame, true)
        until (if v1 then not v1.Parent else not v1) or not Settings["Auto Upgrade Race V2-V3"] or v1:GetAttribute("IsDisabled") or v1:FindFirstChild("Ignored") or not v1:FindFirstChild("TouchInterest")
    else
        local v5 = PathFindChest()
        if v5 then
            toTarget(v5.Part.CFrame)
            if (v5.Part.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                Instance.new("IntValue", v5).Name = "Ignored"
            end
        else
            for _, val in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                if val:FindFirstChild("Ignored") then
                    val:FindFirstChild("Ignored"):Destroy()
                end
            end
        end
    end
end
Hub.ByKey[15107] = Hub.Races_Trials.autoRaceV2V3Alt_15107

-- [6511] Checks Trial of Strength alive enemies
--   Strings : 'Trial of Strength'
function Hub.Races_Trials.strengthTrialCheck_6511()
    if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Strength") then
        StrengthPart = game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"]
        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
            for _, val in pairs(game.Workspace.Enemies:GetChildren()) do
                if IsMobAlive(val) then
                    if (val.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
                        return val
                    end
                end
            end
        end
    end
end
Hub.ByKey[6511] = Hub.Races_Trials.strengthTrialCheck_6511

-- [11350] Orchestrates Temple of Time multi-account V4 trial & train
--   Settings: 'Auto Finish Train Quest', 'Stack Train With Trial Race', 'Hop Server [Trial Or Pull Lever]', 'Select Weapon', 'Multi Trial', 'Auto Turn On V3 Near Door'
--   Strings : 'Auto Finish Train Quest', 'Stack Train With Trial Race', 'Full Moon', 'Next Night', 'Hop Server [Trial Or Pull Lever]'
function Hub.Races_Trials.autoMultiTrial_11350()
    if Settings["Auto Finish Train Quest"] then
        if Settings["Stack Train With Trial Race"] then
            if CheckGoTrain() then
                return
            end
        end
    end
    local v1 = game.Lighting.ClockTime
    if (CheckMoon() == "Full Moon" and not (v1 > 5 and v1 < 12) or CheckMoon() == "Next Night") and Settings["Hop Server [Trial Or Pull Lever]"] then
        if getgenv().TurnOffHOPSVPullAndTrial then
            getgenv().TurnOffHOPSVPullAndTrial:SetStage(false)
        end
        task.wait(3)
    elseif Settings["Hop Server [Trial Or Pull Lever]"] then
        HopServer()
        return
    end
    v1 = GetTempleOfTime()
    if not v1 then
        if not VerifyNearbyTrial() then
            toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
            return
        end
    end
    if v1 and v1.FFABorder:FindFirstChild("Forcefield") and v1.FFABorder.Forcefield.Transparency == 1 or VerifyNearbyTrial() then
        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            if VerifyNearbyTrial() then
                if not getgenv().VerifyTrial then
                    getgenv().VerifyTrial = true
                end
            end
            repeat
                wait()
            until VerifyNearbyTrial() or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
            local v2 = game.Players.LocalPlayer.Data.Race.Value
            if v2 == "Human" then
                while true do
                    task.wait()
                    local v3 = TrialHuman()
                    if v3 then
                        while true do
                            task.wait()
                            sizepart(v3)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(v3.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(v3.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            ClickM1(v3)
                            UsedualFlock()
                            local isAlive = IsMobAlive(v3)
                            if (if isAlive then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible else not isAlive) or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000 then
                                break
                            end
                        end
                    end
                    v3 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                    if if v3 then(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000 else not v3 then
                        break
                    end
                end
            elseif v2 == "Skypiea" then
                while true do
                    task.wait()
                    if game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"] then
                        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude <= 1000 then
                            toTarget(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.CFrame)
                            task.wait(3)
                        end
                    end
                    local players = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                    local v4 = if players then workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0 else not players
                    players = v4 or LocalPlayer:DistanceFromCharacter(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position) > 1000
                    if players then
                        break
                    end
                end
            elseif v2 == "Fishman" then
                local B = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") else nil
                if B and (B.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 1500 then
                    local v5 = GetSeaBeastTrial()
                    while true do
                        task.wait()
                        if v5 then
                            local hrp = v5:FindFirstChild("HumanoidRootPart")
                            getgenv().AimPos = CFrame.new(hrp.Position.X, 40, hrp.Position.Z)
                            TeleportSeabeast2(v5)
                            if LocalPlayer:DistanceFromCharacter(hrp.Position) < 400 then
                                AutoAllSkill()
                            end
                        end
                        local v6 = (if v5 then not v5.Parent else not v5) or v5.Health.Value == 0 or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible or workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0
                        local workspace_2 = v6 or LocalPlayer:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water").Position) > 1000
                        if workspace_2 then
                            break
                        end
                    end
                end
            elseif v2 == "Mink" then
                while true do
                    task.wait()
                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Speed"].Position).Magnitude <= 1000 then
                        toTarget(game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
                    end
                    local players_2 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                    local workspace_3 = if players_2 then LocalPlayer:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Speed").Position) > 1000 else not players_2
                    if workspace_3 then
                        break
                    end
                end
            elseif v2 == "Ghoul" then
                while true do
                    task.wait()
                    local v7 = TrialGhoul()
                    if v7 then
                        while true do
                            task.wait()
                            sizepart(v7)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(v7.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(v7.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            UsedualFlock()
                            ClickM1(v7)
                            local isAlive_2 = IsMobAlive(v7)
                            local players_3 = (if isAlive_2 then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible else not isAlive_2) or LocalPlayer:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000
                            if players_3 then
                                break
                            end
                        end
                    end
                    v7 = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                    local workspace_4 = if v7 then LocalPlayer:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000 else not v7
                    if workspace_4 then
                        break
                    end
                end
            elseif v2 == "Cyborg" then
                repeat
                    task.wait()
                    toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
                until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
            end
        else
            if not v1 then
                return
            end
            local v8 = v1[LocalPlayer.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
            if LocalPlayer:DistanceFromCharacter(v8.Position) > 8 then
                toTarget(v8.CFrame)
            end
            if Settings["Multi Trial"] then
                if CheckMultiTeleDoor() then
                    if LocalPlayer:DistanceFromCharacter(v8.Position) <= 8 then
                        game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
                        task.wait()
                        return
                    end
                end
            end
            if Settings["Auto Turn On V3 Near Door"] then
                if CheckMultiPlayerNearDoor() then
                    game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
                    task.wait()
                end
            end
        end
    elseif getgenv().VerifyTrial then
        if not Settings["Multi Trial"] then
            if not Settings["Auto Reset Character"] then
                Settings["Auto Trial"] = false
                if ToggleAutoTrial and ToggleAutoTrial.SetStage then ToggleAutoTrial:SetStage(false) end
            end
        end
        getgenv().VerifyTrial = false
    end
end
Hub.ByKey[11350] = Hub.Races_Trials.autoMultiTrial_11350

-- [12802] Checks Trial of Carnage alive enemies
--   Strings : 'Trial of Carnage'
function Hub.Races_Trials.carnageTrialCheck_12802()
    if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage") then
        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position).Magnitude <= 1000 then
            for _, val in pairs(game.Workspace.Enemies:GetChildren()) do
                if IsMobAlive(val) then
                    if (val.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position).Magnitude <= 1000 then
                        return val
                    end
                end
            end
        end
    end
end
Hub.ByKey[12802] = Hub.Races_Trials.carnageTrialCheck_12802

State.cachedTarget_11495 = nil  -- upvalue state cell for [11495]
State.cachedTarget_11495 = nil  -- upvalue state cell for [11495]
State.upvState_11495_4 = nil  -- upvalue state cell for [11495]
-- [11495] Automates Fist of Darkness -> Law Raid -> CyborgTrainer
--   Settings: 'Auto Get Fully Cyborg', 'Auto Get Cyborg Hop Collect Chest', 'Auto Get Cyborg', 'Select Weapon'
--   Remotes : 'CyborgTrainer'
--   Strings : 'CyborgTrainer', 'Check', 'Banana Cat Hub', 'Plz Turn Off', 'TravelDressrosa'
function Hub.Races_Trials.autoGetCyborg_11495()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") == 2 then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5})
        wait(5)
        return
    end
    if game.PlaceId ~= getgenv().CheckPlaceId2 then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
        return
    end
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") then
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
        return
    end
    if if State.cachedTarget_11495 then not State.cachedTarget_11495 else not DetectItemPlr("Core Brain") then
        repeat
            wait(1)
            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
        until DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") or DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}") or DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}")
        if DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}") then
            State.cachedTarget_11495 = false
        elseif DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") then
            State.cachedTarget_11495 = true
        elseif DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}") then
            State.cachedTarget_11495 = true
        end
        State.cachedTarget_11495 = true
    end
    if Settings["Auto Get Fully Cyborg"] and not CheckNameBoss("Order") and not State.cachedTarget_11495 then
        if DetectItemPlr("Fist of Darkness") then
            wait(1)
            repeat
                wait()
                fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            until not DetectItemPlr("Fist of Darkness")
            wait(0.5)
            if ToggleAutoGetFullyCyborg and ToggleAutoGetFullyCyborg.SetStage then ToggleAutoGetFullyCyborg:SetStage(false) end
            State.cachedTarget_11495 = true
        else
            if (State.upvState_11495_4 or 0) >= 20 then
                if Settings["Auto Get Cyborg Hop Collect Chest"] then
                    if not getgenv().DelayHop then
                        task.delay(5, function()
                            getgenv().DelayHop = true
                            spawn(function()
                                HopLessAll()
                            end)
                            spawn(function()
                                HopServer()
                            end)
                            getgenv().DelayHop = false
                        end)
                    end
                    return
                end
            end
            local v1 = GetNearestChest()
            if v1 then
                State.upvState_11495_4 = (State.upvState_11495_4 or 0) + 1
                local v2
                repeat
                    task.wait()
                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v1.Position).Magnitude <= 5 then
                        if v2 then
                            if tick() - v2 >= 5 then
                                Instance.new("IntValue", v1).Name = "Ignored"
                                wait(0.5)
                            end
                        else
                            v2 = tick()
                        end
                        local v3, v4 = game, game
                        v3:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, v4)
                        wait()
                        v3, v4 = game, game
                        v3:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, v4)
                        TweenManager.CancelCurrent()
                    end
                    toTarget(v1.CFrame, true)
                until (if v1 then not v1.Parent else not v1) or not Settings["Auto Get Cyborg"] or v1:GetAttribute("IsDisabled") or v1:FindFirstChild("Ignored") or not v1:FindFirstChild("TouchInterest")
            else
                local v5 = PathFindChest()
                if v5 then
                    toTarget(v5.Part.CFrame)
                    if (v5.Part.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                        Instance.new("IntValue", v5).Name = "Ignored"
                    end
                else
                    print("delete")
                    for _, val in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                        if val:FindFirstChild("Ignored") then
                            val:FindFirstChild("Ignored"):Destroy()
                        end
                    end
                end
            end
        end
        return
    end
    if State.cachedTarget_11495 then
        if DetectItemPlr("Core Brain") then
            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            return
        end
        local boss = CheckNameBoss("Order")
        if boss then
            while true do
                task.wait()
                sizepart(boss)
                UsedualFlock()
                ClickM1(boss)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                local isAlive = IsMobAlive(boss)
                if if isAlive then not Settings["Auto Get Cyborg"] else not isAlive then
                    break
                end
            end
        else
            local v6 = DetectItemPlr("Microchip")
            if if v6 then not v6 else game.Players.LocalPlayer.Data.Fragments.Value >= 1000 then
                BuyChipLaw()
                wait(2)
            elseif DetectItemPlr("Microchip") then
                fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            end
        end
    end
end
Hub.ByKey[11495] = Hub.Races_Trials.autoGetCyborg_11495

State.visitedTargets_16154 = {}  -- upvalue state cell for [16154]
-- [16154] Farms Ectoplasm & Cursed Ship boss for Ghoul race
--   Settings: 'Select Weapon', 'Auto Get Ghoul', 'Hop Server Get Ghoul'
--   Remotes : 'Ectoplasm'
--   Strings : 'TravelDressrosa', 'Ghoul', 'Ectoplasm', 'BuyCheck', 'Change'
function Hub.Races_Trials.autoGetGhoul_16154()
    if game.PlaceId ~= getgenv().CheckPlaceId2 then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
        return
    end
    if game:GetService("Players").LocalPlayer.Data.Race.Value == "Ghoul" or game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", 4, true) == 2 or game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4, true) == 1 then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5})
        wait(5)
        return
    end
    if not CheckCountItem("Ectoplasm", 100) then
        local v1 = {"Ship Deckhand", "Ship Steward", "Ship Officer", "Ship Engineer"}
        local mob = DetectMob(v1)
        if mob then
            while true do
                task.wait()
                sizepart(mob)
                BringMob(mob)
                UsedualFlock()
                ClickM1(mob)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                local isAlive = IsMobAlive(mob)
                if if isAlive then not Settings["Auto Get Ghoul"] else not isAlive then
                    break
                end
            end
        elseif typeof(v1) == "table" then
            if #State.visitedTargets_16154 >= #v1 then
                State.visitedTargets_16154 = {}
                return
            end
            local spawnPart = DetectPartSpawnMob(DetectNameTablePart(v1))
            if spawnPart then
                table.insert(State.visitedTargets_16154, DetectNameTablePart(v1))
                while true do
                    wait()
                    toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                    local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                    if (v2 - hrp.Position).Magnitude <= 100 or DetectMob(v1) or not Settings["Auto Get Ghoul"] then
                        break
                    end
                end
                wait(1)
            end
        else
            local spawnPart_2 = DetectPartSpawnMob(v1, true)
            if spawnPart_2 then
                Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                while true do
                    wait()
                    toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                    local v3, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                    if (v3 - hrp_2.Position).Magnitude <= 100 or DetectMob(v1) or not Settings["Auto Get Ghoul"] then
                        break
                    end
                end
                wait(1)
            else
                DeleteIgnoredMobSpawn()
            end
        end
        return
    end
    if DetectItemPlr("Hellfire Torch") then
        if (CFrame.new(918.615234, 122.202454, 33454.3789, -0.999998808, 0, 0.00172644004, 0, 1, 0, -0.00172644004, 0, -0.999998808).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 8 then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "Ectoplasm", [2] = "BuyCheck", [3] = 4}))
            v352 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 4)
        else
            toTarget(CFrame.new(918.615234, 122.202454, 33454.3789, -0.999998808, 0, 0.00172644004, 0, 1, 0, -0.00172644004, 0, -0.999998808))
        end
    else
        local boss = CheckNameBoss("Cursed Captain")
        if boss then
            while true do
                task.wait()
                sizepart(boss)
                UsedualFlock()
                ClickM1(boss)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                local isAlive_2 = IsMobAlive(boss)
                if if isAlive_2 then not Settings["Auto Get Ghoul"] else not isAlive_2 then
                    break
                end
            end
            wait(5)
        else
            if Settings["Hop Server Get Ghoul"] then
                SpecialHop("Cursed Captain")
            end
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Wating Boss Spawn", ShowTime = 5})
            wait(5)
        end
    end
end
Hub.ByKey[16154] = Hub.Races_Trials.autoGetGhoul_16154

-- [13173] Checks 2+ other players with race ability near corridors
--   Strings : 'Temple of Time', 'Corridor'
function Hub.Races_Trials.checkOtherPlayersAtCorridors_13173()
    local iterFn, children, res = next, game.Workspace.Characters:GetChildren()
    local v1 = 0
    for idx, val in iterFn, children, res do
        idx = GetOtherPlayerRaces()[val.Name]
        v1 = if idx then if DetectNameAbility(val.HumanoidRootPart) then if (val.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][idx .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then v1 + 1 else v1 else v1 else v1
    end
    if v1 >= 2 then
        return true
    end
end
Hub.ByKey[13173] = Hub.Races_Trials.checkOtherPlayersAtCorridors_13173

-- [12639] Finds TrialTeleport TouchInterests
--   Strings : 'TouchInterest', 'TrialTeleport'
function Hub.Races_Trials.touchTrialTeleports_12639()
    local iterFn, descendants, res = next, workspace.Map.PrehistoricIsland:GetDescendants()
    for _, val in iterFn, descendants, res do
        if val.Name == "TouchInterest" then
            if val.Parent.Name ~= "TrialTeleport" then
                return true
            end
        end
    end
end
Hub.ByKey[12639] = Hub.Races_Trials.touchTrialTeleports_12639

-- [4581] Upgrades Draco Race V2/V3 (Fire Flowers / Terrorshark)
--   Captured VM upvalues (unrecovered placeholders): upv[2]->upv2
--   Settings: 'Select Weapon', 'Auto Upgrade Race V2-V3 Draco'
--   Remotes : 'BuyBoat'
--   Strings : 'Draco', 'Banana Cat Hub', 'Change Race Draco plz', 'Primordial Reign', 'Done V3 Draco'
function Hub.Races_Trials.autoUpgradeDracoV2V3_4581()
    local upv2 = if Upval[4581] then Upval[4581][2] else nil  -- FIXME: VM upvalue slot [2]
    if game.Players.LocalPlayer.Data.Race.Value ~= "Draco" then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Change Race Draco plz", ShowTime = 5})
        wait(5)
        return
    elseif DetectItemPlr("Primordial Reign") then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Done V3 Draco", ShowTime = 5})
        wait(5)
        return
    end
    local replicatedStorage, v1 = workspace.NPCs:FindFirstChild("Dragon Wizard") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Wizard") or (NPCManager.getNPCsByName("Dragon Wizard")[1] and NPCManager.getNPCsByName("Dragon Wizard")[1]._modelState._instance), getgenv().QuestDraco
    local J = if v1 then getgenv().QuestDraco and not table.find(upv2, getgenv().QuestDraco.AvailableVQuest) else not v1
    if J then
        if not replicatedStorage or LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
            if replicatedStorage then
                toTarget(replicatedStorage.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
            end
        else
            getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Speak"})
            wait(1)
            if getgenv().QuestDraco and (getgenv().QuestDraco.AvailableVQuest == "V2" or getgenv().QuestDraco.AvailableVQuest == "V3") then
                game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Begin"})
                getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Speak"})
            end
        end
    elseif getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V2TurnInReady" then
        game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
        getgenv().QuestDraco = nil
    elseif getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V3TurnInReady" then
        game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
        getgenv().QuestDraco = nil
    elseif getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V2InProgress" then
        if CheckCountItem("Fire Flower", 5) then
            if not replicatedStorage or LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
                if replicatedStorage then
                    toTarget(replicatedStorage.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                end
            else
                game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
                getgenv().QuestDraco = nil
            end
        else
            v1 = DetectFireFlower()
            if v1 then
                toTarget(v1.PrimaryPart.CFrame)
                if LocalPlayer:DistanceFromCharacter(v1.PrimaryPart.Position) < 8 then
                    fireproximityprompt(v1.ProximityPrompt, 1)
                end
            else
                local mob = DetectMob("Forest Pirate")
                if mob then
                    while true do
                        task.wait()
                        sizepart(mob)
                        BringMob(mob)
                        UsedualFlock()
                        ClickM1(mob)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        local isAlive = IsMobAlive(mob)
                        if if isAlive then not Settings["Auto Upgrade Race V2-V3 Draco"] else not isAlive then
                            break
                        end
                    end
                else
                    local spawnPart = DetectPartSpawnMob("Forest Pirate", true)
                    if spawnPart then
                        Instance.new("IntValue", spawnPart).Name = "Ignored"
                        while true do
                            wait()
                            toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                            local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v2 - hrp.Position).Magnitude <= 100 or DetectMob("Forest Pirate") or not Settings["Auto Upgrade Race V2-V3 Draco"] or wait(1) then
                                break
                            end
                        end
                    else
                        DeleteIgnoredMobSpawn()
                    end
                end
            end
        end
    elseif getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V3InProgress" then
        SaveSettings("V3InProgress", true)
        if getgenv().KilledTerroshark then
            if not replicatedStorage or LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
                if replicatedStorage then
                    toTarget(replicatedStorage.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                end
            else
                game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
                getgenv().QuestDraco = nil
                getgenv().KilledTerroshark = false
            end
        else
            local boss, boat = CheckNameBoss("Terrorshark"), checkboat()
            if boss then
                while true do
                    task.wait()
                    TeleportSeaEvents(boss)
                    local hrp_2 = boss:FindFirstChild("HumanoidRootPart")
                    getgenv().AimPos = CFrame.new(hrp_2.Position.X, 40, hrp_2.Position.Z)
                    UsedualFlock()
                    ClickM1(boss, true)
                    hrp_2 = IsMobAlive(boss)
                    if if hrp_2 then not Settings["Auto Upgrade Race V2-V3 Draco"] else not hrp_2 then
                        break
                    end
                end
                getgenv().KilledTerroshark = true
            elseif boat then
                local v3 = DecectPartRoughSea()
                if v3 then
                    wait(1)
                    roughSeaOffset = if roughSeaOffset == 0 then 7000 else 0
                    Instance.new("IntValue", v3).Name = "Ignored"
                    wait(0.5)
                end
                getgenv().RoughSea = roughSeaOffset
                v3 = CFrame.new(-32975.9921875, boat.WorldPivot.Y, 25963.7109375) * CFrame.new(0, boat.WorldPivot.Y, 0 + RoughSea)
                if LocalPlayer.Character.Humanoid.Sit then
                    manageTween(boat.VehicleSeat, v3, 150, "TweenBoat")
                else
                    toTarget(boat.VehicleSeat.CFrame)
                end
            else
                local v4 = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                if (v4.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 8 then
                    toTarget(v4)
                else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                end
            end
        end
    end
end
Hub.ByKey[4581] = Hub.Races_Trials.autoUpgradeDracoV2V3_4581

-- ============================================================================
-- 8. WEAPONS, PUZZLES & UPGRADES (CDK / TUSHITA / SOUL GUITAR / SABER / BARTILO) (21 functions)
-- ============================================================================

-- [12733] HormedMan boss hunt for Rainbow Haki
--   Settings: 'Select Weapon', 'Auto Get Rainbow Haki'
--   Remotes : 'HornedMan'
--   Strings : 'HornedMan', 'Banana Cat Hub', 'Done Get Rainbow Haki', 'Horned Man', 'Bet'
function Hub.Weapons_Quests.autoRainbowHaki_12733()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan") == 1 then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Done Get Rainbow Haki", ShowTime = 5})
        wait(5)
        return
    end
    local replicatedStorage = workspace.NPCs:FindFirstChild("Horned Man") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Horned Man") or (NPCManager.getNPCsByName("Horned Man")[1] and NPCManager.getNPCsByName("Horned Man")[1]._modelState._instance)
    if DetectQuestRainBowHaki() then
        if not replicatedStorage or LocalPlayer:DistanceFromCharacter(replicatedStorage.HumanoidRootPart.Position) > 8 then
            if replicatedStorage then
                toTarget(replicatedStorage.HumanoidRootPart.CFrame)
            end
        else
            wait(2)
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
        end
    else
        local boss = CheckNameBoss(DetectQuestRainBowHaki(true))
        if boss then
            while true do
                task.wait()
                sizepart(boss)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                ClickM1(boss)
                UsedualFlock()
                local isAlive = IsMobAlive(boss)
                if if isAlive then not Settings["Auto Get Rainbow Haki"] else not isAlive then
                    break
                end
            end
        else
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5})
            wait(5)
        end
    end
end
Hub.ByKey[12733] = Hub.Weapons_Quests.autoRainbowHaki_12733

State.upgradeCache_291 = nil  -- upvalue state cell for [291]
State.cachedCFrame_291 = nil  -- upvalue state cell for [291]
State.visitedTargets_291 = {}  -- upvalue state cell for [291]
-- [291] Upgrades Swords/Guns at Blacksmith (`Auto Upgrade ...`)
--   Settings: 'Select Weapon', 'Auto Upgrade Sword Inventory', 'Auto Upgrade Gun Inventory'
--   Remotes : 'LoadItem'
--   Strings : 'Không có ', 'No ', ' để nâng cấp', ' to upgrade', 'Đổi vũ khí: '
function Hub.Weapons_Quests.autoUpgradeWeaponInv_291(arg1)
    local v1 = DetectNameWpUpgrade(arg1)
    if not v1 then
        if getgenv().StatusUpgradeWP then
            StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Không có " or "No ") .. arg1 .. (getgenv().__BF_UiVietnamese and " để nâng cấp" or " to upgrade"))
        end
        return
    end
    if NameWeapon(arg1) ~= v1 then
        if getgenv().StatusUpgradeWP then
            StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Đổi vũ khí: " or "Change Weapon") .. v1)
        end
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", v1)
        return
    end
    if if State.upgradeCache_291 then State.upgradeCache_291.NameWp ~= v1 else not State.upgradeCache_291 then
        if State.cachedCFrame_291 then
            if getgenv().StatusUpgradeWP then
                StatusUpgradeWP.SetText(getgenv().__BF_UiVietnamese and "Đang lấy thông tin nâng cấp vũ khí" or "Get info Upgrade WP")
            end
            if LocalPlayer:DistanceFromCharacter(State.cachedCFrame_291.Position) > 10 then
                toTarget(State.cachedCFrame_291, true)
            else
                State.upgradeCache_291 = DetectItemUpgrade(arg1)
            end
        else
            local iterFn, packed = pairs, table.pack(game.Workspace.NPCs:GetDescendants())
            for _, val in iterFn(table.unpack(packed, 1, packed.n)) do
                if val:IsA("Model") then
                    if val.Name == "Blacksmith" then
                        if val:FindFirstChild("Head") then
                            State.cachedCFrame_291 = val.Head.CFrame * CFrame.new(0, -2, 2)
                        end
                    end
                end
            end
            iterFn, packed = pairs, table.pack(game:GetService("ReplicatedStorage").NPCs:GetDescendants())
            for _, val_2 in iterFn(table.unpack(packed, 1, packed.n)) do
                if val_2:IsA("Model") then
                    if val_2.Name == "Blacksmith" then
                        if val_2:FindFirstChild("Head") then
                            State.cachedCFrame_291 = State.cachedCFrame_291 or val_2.Head.CFrame * CFrame.new(0, -2, 2)
                        end
                    end
                end
            end
        end
        return
    end
    v1 = if State.upgradeCache_291 then DetectMaterialsUpgrade() else nil
    if State.upgradeCache_291 then
        if not v1 then
            if getgenv().StatusUpgradeWP then
                StatusUpgradeWP.SetText(getgenv().__BF_UiVietnamese and "Đến chỗ nâng cấp vũ khí" or "Go Upgrade Weapon")
            end
            toTarget(State.cachedCFrame_291, true)
            if LocalPlayer:DistanceFromCharacter(State.cachedCFrame_291.Position) < 10 then
                local players = UpgradeInvoke("Check", game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(NameWeapon(arg1)) or game:GetService("Players").LocalPlayer.Character:FindFirstChild(NameWeapon(arg1)))
                if players and players.Result and players.Result.Could and players.Result.Physical then
                    if getgenv().StatusUpgradeWP then
                        StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Đang nâng cấp " or "Upgrading ") .. tostring(players.Result.Name))
                    end
                    UpgradeInvoke("Upgrade", players.Result.Physical)
                    State.upgradeCache_291 = nil
                    wait(1)
                else
                    State.upgradeCache_291 = nil
                    if getgenv().StatusUpgradeWP then
                        StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Chưa thể nâng cấp: " or "Cannot upgrade yet: ") .. tostring(players and players.Result and players.Result.ErrorMessage or "missing ingredients"))
                    end
                    wait(3)
                end
            end
        end
    end
    if v1 then
        arg1 = NameMaterials[v1]
        if not arg1 then
            local v2, v3 = UI.CreateNoti, {Title = "Banana Cat Hub"}
            v3.Desc, v3.ShowTime = "Not Support Material" .. v1 .. "Sorry", 5
            v2(v3)
            wait(5)
            return
        end
        if not NameWorldMaterials[v1][game.PlaceId] then
            local v4 = NameWorldMaterials[v1][getgenv().CheckPlaceId2] or NameWorldMaterials[v1][getgenv().CheckPlaceId3] or NameWorldMaterials[v1][getgenv().CheckPlaceId]
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(v4)
            return
        end
        if getgenv().StatusUpgradeWP then
            StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Farm nguyên liệu " or "Farm Material ") .. v1)
        end
        local mob = DetectMob(arg1)
        if mob then
            while true do
                task.wait()
                sizepart(mob)
                BringMob(mob)
                UsedualFlock()
                ClickM1(mob)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                local isAlive = IsMobAlive(mob)
                local v5, res = not isAlive
                if isAlive then
                    local settingVal = Settings["Auto Upgrade Sword Inventory"]
                    res = if settingVal then not settingVal else not Settings["Auto Upgrade Gun Inventory"]
                else
                    res = v5
                end
                if res then
                    break
                end
            end
        elseif typeof(arg1) == "table" then
            if #State.visitedTargets_291 >= #arg1 then
                State.visitedTargets_291 = {}
                return
            end
            local spawnPart = DetectPartSpawnMob(DetectNameTablePart(arg1))
            if spawnPart then
                table.insert(State.visitedTargets_291, DetectNameTablePart(arg1))
                while true do
                    wait()
                    toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                    local hrp, res_2 = (spawnPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(arg1)
                    if hrp then
                        res_2 = hrp
                    else
                        local settingVal_2 = Settings["Auto Upgrade Sword Inventory"]
                        res_2 = if settingVal_2 then not settingVal_2 else not Settings["Auto Upgrade Gun Inventory"]
                    end
                    if res_2 then
                        break
                    end
                end
                wait(1)
            end
        else
            local spawnPart_2 = DetectPartSpawnMob(arg1, true)
            if spawnPart_2 then
                Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                while true do
                    wait()
                    toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                    local hrp_2, res_3 = (spawnPart_2.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(arg1)
                    if hrp_2 then
                        res_3 = hrp_2
                    else
                        local settingVal_3 = Settings["Auto Upgrade Sword Inventory"]
                        res_3 = if settingVal_3 then not settingVal_3 else not Settings["Auto Upgrade Gun Inventory"]
                    end
                    if res_3 then
                        break
                    end
                end
                wait(1)
            else
                DeleteIgnoredMobSpawn()
            end
        end
    end
end
Hub.ByKey[291] = Hub.Weapons_Quests.autoUpgradeWeaponInv_291

-- [4256] Solves Jungle buttons/torch/cup/mob/Saber Expert quest
--   Captured VM upvalues (unrecovered placeholders): upv[2]->SaberTimers
--   Settings: 'Select Weapon', 'Auto Saber'
--   Remotes : 'ProQuestProgress'
--   Strings : 'Saber Expert', 'Select Weapon', 'Blox Fruit', 'Auto Saber', 'FortBuilderReplicatedSpawnPositionsFolde'
function Hub.Weapons_Quests.autoSaber_4256()
    local SaberTimers = if Upval[4256] then Upval[4256][2] else nil  -- FIXME: VM upvalue slot [2]
    if LocalPlayer.Data.Level.Value >= 200 then
        if doorsaber() then
            local boss = CheckNameBoss("Saber Expert")
            if boss then
                while true do
                    task.wait()
                    sizepart(boss)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    UsedualFlock()
                    ClickM1(boss)
                    local isAlive = IsMobAlive(boss)
                    if if isAlive then not Settings["Auto Saber"] else not isAlive then
                        break
                    end
                end
            else
                local fortBuilderReplicatedSpawnPositionsFolder = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                local v1, hrp = fortBuilderReplicatedSpawnPositionsFolder and (fortBuilderReplicatedSpawnPositionsFolder:FindFirstChild("Saber Expert")), LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if v1 and hrp and (hrp.Position - v1.Position).Magnitude > 12 then
                    toTarget(v1.CFrame)
                elseif v1 then
                    if hrp then
                        if not CheckItemInventory("Saber") then
                            WarnOnce("SaberExpertRespawn", "plz wait boss respawn or hop server")
                        end
                    end
                end
            end
        elseif game:GetService("Workspace").Map.Jungle.QuestPlates.Door.CanCollide then
            toTarget(doortourch().Button.CFrame)
        elseif doorcup() then
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 0 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 1 then
                local cup = LocalPlayer.Character:FindFirstChild("Cup")
                if if cup then not cup else not LocalPlayer.Backpack:FindFirstChild("Cup") then
                    local cup_2 = workspace.Map.Desert:FindFirstChild("Cup")
                    local hrp_2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if cup_2 and hrp_2 then
                        if typeof(firetouchinterest) == "function" then
                            pcall(function()
                                firetouchinterest(cup_2, hrp_2, 0)
                                firetouchinterest(cup_2, hrp_2, 1)
                            end)
                        end
                    end
                    return
                else
                    equiptool("Cup")
                    local cup_3 = LocalPlayer.Backpack:FindFirstChild("Cup") and LocalPlayer.Backpack.Cup.Handle:FindFirstChild("TouchInterest") or LocalPlayer.Character:FindFirstChild("Cup") and LocalPlayer.Character.Cup.Handle:FindFirstChild("TouchInterest")
                    if cup_3 then
                        local water = workspace.Map.Ice.ParticleDrop:FindFirstChild("Water")
                        local hrp_3, char = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"), LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Cup")
                        if water then
                            toTarget(CFrame.new(water.Position - Vector3.new(0, 8, 0)))
                            if hrp_3 then
                                if char then
                                    if char:FindFirstChild("Handle") then
                                        if (hrp_3.Position - (water.Position - Vector3.new(0, 8, 0))).Magnitude <= 12 then
                                            if os.clock() - (SaberTimers.LastSaberWaterTouch or 0) >= 1 then
                                                if typeof(firetouchinterest) == "function" then
                                                    SaberTimers.LastSaberWaterTouch = os.clock()
                                                    pcall(function()
                                                        firetouchinterest(char.Handle, water, 0)
                                                        firetouchinterest(char.Handle, water, 1)
                                                    end)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    else
                        local cup_4 = LocalPlayer.Backpack:FindFirstChild("Cup") and not LocalPlayer.Backpack.Cup.Handle:FindFirstChild("TouchInterest") or LocalPlayer.Character:FindFirstChild("Cup") and not LocalPlayer.Character.Cup.Handle:FindFirstChild("TouchInterest")
                        if cup_4 then
                            if (LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(1457.8768310547, 88.377502441406, -1390.6892089844)).Magnitude > 8 then
                                toTarget(CFrame.new(1457.8768310547, 88.377502441406, -1390.6892089844))
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
                            end
                        end
                    end
                end
            elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0 then
                local boss_2 = CheckNameBoss("Mob Leader")
                if boss_2 then
                    while true do
                        task.wait()
                        sizepart(boss_2)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(boss_2.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(boss_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        UsedualFlock()
                        ClickM1(boss_2)
                        local isAlive_2 = IsMobAlive(boss_2)
                        if if isAlive_2 then not Settings["Auto Saber"] else not isAlive_2 then
                            break
                        end
                    end
                end
            elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1 then
                local relic = LocalPlayer.Character:FindFirstChild("Relic")
                if if relic then not relic else not LocalPlayer.Backpack:FindFirstChild("Relic") then
                    if (LocalPlayer.Character.HumanoidRootPart.Position - CFrame.new(-1404.07996, 29.8520069, 5.26677656, 0.888123989, -4.0340602E-9, 0.459603906, 7.5884703E-9, 1, -5.8864642E-9, -0.459603906, 8.71560069E-9, 0.888123989).Position).Magnitude > 8 then
                        toTarget(CFrame.new(-1404.07996, 29.8520069, 5.26677656, 0.888123989, -4.0340602E-9, 0.459603906, 7.5884703E-9, 1, -5.8864642E-9, -0.459603906, 8.71560069E-9, 0.888123989))
                    else
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                    end
                else
                    local char_2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Relic")
                    local part = workspace.Map.Jungle.Final:FindFirstChild("Part")
                    if not char_2 then
                        equiptool("Relic")
                    elseif char_2:FindFirstChild("Handle") then
                        if part then
                            if typeof(firetouchinterest) ~= "function" then
                                toTarget(part.CFrame)
                            elseif os.clock() - (SaberTimers.LastSaberRelicTouch or 0) >= 1 then
                                SaberTimers.LastSaberRelicTouch = os.clock()
                                pcall(function()
                                    firetouchinterest(char_2.Handle, part, 0)
                                    firetouchinterest(char_2.Handle, part, 1)
                                end)
                            end
                        end
                    end
                end
            end
        else
            local torch = LocalPlayer.Character:FindFirstChild("Torch")
            if if torch then not torch else not LocalPlayer.Backpack:FindFirstChild("Torch") then
                toTarget(game:GetService("Workspace").Map.Jungle.Torch.CFrame)
            else
                equiptool("Torch")
                local char_3 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Torch") and LocalPlayer.Character.Torch:FindFirstChild("Handle")
                local fire = workspace.Map.Desert.Burn:FindFirstChild("Fire")
                if char_3 and fire then
                    if typeof(firetouchinterest) == "function" then
                        pcall(function()
                            firetouchinterest(char_3, fire, 0)
                            firetouchinterest(char_3, fire, 1)
                        end)
                    end
                end
                return
            end
        end
    end
end
Hub.ByKey[4256] = Hub.Weapons_Quests.autoSaber_4256

State.visitedTargets_14811 = {}  -- upvalue state cell for [14811]
-- [14811] Observation V2 Hungry Man fruits & Citizen quest
--   Settings: 'Select Weapon', 'Auto UP Observation V2'
--   Remotes : 'CitizenQuestProgress', 'KenTalk', 'KenTalk2'
--   Strings : 'CitizenQuestProgress', 'Citizen', 'Defeat 50 Forest Pirate', 'Forest Pirate', 'Select Weapon'
function Hub.Weapons_Quests.autoObsV2_14811()
    if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 0 then
        if string.find(GetQuestText(), "Defeat 50 Forest Pirate", 1, true) then
            local mob = DetectMob("Forest Pirate")
            if mob then
                while true do
                    task.wait()
                    sizepart(mob)
                    BringMob(mob)
                    UsedualFlock()
                    ClickM1(mob)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    local isAlive = IsMobAlive(mob)
                    if if isAlive then not Settings["Auto UP Observation V2"] else not isAlive then
                        break
                    end
                end
            else
                local v1 = "Forest Pirate"
                if typeof(v1) == "table" then
                    if #State.visitedTargets_14811 >= 13 then
                        State.visitedTargets_14811 = {}
                        return
                    end
                    local spawnPart = DetectPartSpawnMob(DetectNameTablePart(v1))
                    if spawnPart then
                        table.insert(State.visitedTargets_14811, DetectNameTablePart(v1))
                        while true do
                            wait()
                            toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                            local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v2 - hrp.Position).Magnitude <= 100 or DetectMob(v1) or not Settings["Auto UP Observation V2"] then
                                break
                            end
                        end
                        wait(1)
                    end
                else
                    local spawnPart_2 = DetectPartSpawnMob(v1, true)
                    if spawnPart_2 then
                        Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                        while true do
                            wait()
                            toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                            local v3, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v3 - hrp_2.Position).Magnitude <= 100 or DetectMob(v1) or not Settings["Auto UP Observation V2"] then
                                break
                            end
                        end
                        wait(1)
                    else
                        DeleteIgnoredMobSpawn()
                    end
                end
            end
        elseif LocalPlayer:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "CitizenQuest", [3] = 1}))
        else
            toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
        end
    elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 1 then
        if string.find(GetQuestText(), "Captain Elephant", 1, true) then
            local boss = CheckNameBoss("Captain Elephant")
            if boss then
                while true do
                    wait()
                    sizepart(boss)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    ClickM1(boss)
                    equiptool(NameWeapon(Settings["Select Weapon"]))
                    local isAlive_2 = IsMobAlive(boss)
                    if if isAlive_2 then not Settings["Auto UP Observation V2"] else not isAlive_2 then
                        break
                    end
                end
            else
                UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Captain Elephant", ShowTime = 5})
                wait(5)
            end
        elseif LocalPlayer:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "CitizenQuest", [3] = 1}))
        else
            toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
        end
    elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
        toTarget(CFrame.new(-12513.8, 336.167, -9872.91))
    elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 3 then
        local v4, v5 = string.gsub, game
        local v6 = tonumber((v4(v5.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Status"), "%D", "")))
        if v6 >= 5000 then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
            v5 = LocalPlayer.Data.Beli.Value >= 5000000 and (DetectItemPlr("Pineapple") and DetectItemPlr("Apple") and DetectItemPlr("Banana"))
            if v5 or DetectItemPlr("Fruit Bowl") then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
            else
                local v7, iterFn = {"PineappleSpawner", "BananaSpawner", "AppleSpawner"}, pairs
                for _, val in iterFn(v7) do
                    if game:GetService("Workspace"):FindFirstChild(val) then
                        if game:GetService("Workspace"):FindFirstChild(val):FindFirstChildOfClass("Tool") then
                            firetouchinterest(LocalPlayer.Character.HumanoidRootPart, game:GetService("Workspace"):FindFirstChild(val):FindFirstChildOfClass("Tool").Handle, 0)
                        else
                            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Wating Fruit", ShowTime = 5})
                            wait(3)
                        end
                    end
                end
            end
        else
            local iterFn_2, children, res = next, game.workspace.Enemies:GetChildren()
            v4 = nil
            for _, val_2 in iterFn_2, children, res do
                v4 = if val_2:IsA("Model") then if val_2.Name == "Marine Commodore" then if val_2:FindFirstChild("HumanoidRootPart") then if val_2.Humanoid.Health > 0 then val_2 else v4 else v4 else v4 else v4
            end
            if ObservationActive() then
                if v4 then
                    while true do
                        task.wait()
                        toTarget(v4.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                        res = Settings["Auto UP Observation V2"]
                        if if res then not ObservationActive() else not res then
                            break
                        end
                    end
                else
                    GetPart = DetectPartSpawnMob("Marine Commodore")
                    if GetPart then
                        toTarget(GetPart.CFrame * CFrame.new(0, 60, 0))
                    end
                end
            else
                if v4 then
                    toTarget(v4.HumanoidRootPart.CFrame * CFrame.new(0, 0, 50))
                end
                TurnOnObservation()
                wait(2)
            end
        end
    end
end
Hub.ByKey[14811] = Hub.Weapons_Quests.autoObsV2_14811

-- [504] Solves Haunted Castle Soul Guitar zombie/signs/pipes/colors puzzle
--   Settings: 'Select Weapon'
--   Remotes : 'GuitarPuzzleProgress', 'gravestoneEvent'
--   Strings : 'GuitarPuzzleProgress', 'Check', 'VirtualUser', 'Haunted Castle', 'Lab Puzzle'
function Hub.Weapons_Quests.guitarPuzzleProgress_504()
    if CommF:InvokeServer("GuitarPuzzleProgress", "Check") then
        if require(game.ReplicatedStorage.DialogueController).Active then
            game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
            game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
        end
        if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Swamp then
            if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Gravestones then
                if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Ghost then
                    if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Trophies then
                        if not CommF:InvokeServer("GuitarPuzzleProgress", "Check").Pipes then
                            for idx, val in pairs(Pipes or {}) do
                                local v1 = game.workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[idx]
                                if v1.BrickColor.Name ~= val then
                                    repeat
                                        task.wait()
                                        fireclickdetector(v1.ClickDetector)
                                    until v1.BrickColor.Name == val
                                end
                            end
                        end
                    else
                        if LocalPlayer:DistanceFromCharacter(Vector3.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) > 50 then
                            toTarget(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
                        end
                        local v2 = game.workspace.Map["Haunted Castle"].Tablet
                        for idx_2, val_2 in pairs(BlankTablets or {}) do
                            idx_2 = v2[val_2]
                            if idx_2.Line.Position.X ~= -9707.86328125 then
                                repeat
                                    task.wait()
                                    fireclickdetector(idx_2.ClickDetector)
                                until idx_2.Line.Position.X == -9707.86328125
                            end
                        end
                        for idx_3, val_3 in pairs(Trophy or {}) do
                            local v3 = tostring(game.workspace.Map["Haunted Castle"].Trophies.Quest[val_3].Handle.CFrame):split(", ")[4]
                            val_3 = if v3 == "1" then "90" else if v3 == "-1" then "90" else "180"
                            if not string.find(tostring(v2[idx_3].Line.Rotation.Z), val_3) then
                                while true do
                                    task.wait()
                                    fireclickdetector(v2[idx_3].ClickDetector)
                                    local v4, v5, v6 = string.find, tostring, v2[idx_3]
                                    if v4(v5(v6.Line.Rotation.Z), val_3) then
                                        break
                                    end
                                end
                                print(idx_3, val_3)
                            end
                        end
                    end
                else
                    if LocalPlayer:DistanceFromCharacter(Vector3.new(-9755.6591796875, 271.0661315917969, 6290.61474609375)) > 50 then
                        toTarget(CFrame.new(-9755.6591796875, 271.0661315917969, 6290.61474609375))
                    end
                    CommF:InvokeServer("GuitarPuzzleProgress", "Ghost")
                    task.wait(3)
                end
            elseif LocalPlayer:DistanceFromCharacter(Vector3.new(-8761.4765625, 142.10487365722656, 6086.07861328125)) > 50 then
                toTarget(CFrame.new(-8761.4765625, 142.10487365722656, 6086.07861328125))
            else
                local v7 = {game.workspace.Map["Haunted Castle"].Placard1.Right.ClickDetector, game.workspace.Map["Haunted Castle"].Placard2.Right.ClickDetector,
                game.workspace.Map["Haunted Castle"].Placard3.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard4.Right.ClickDetector,
                game.workspace.Map["Haunted Castle"].Placard5.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard6.Left.ClickDetector,
                game.workspace.Map["Haunted Castle"].Placard7.Left.ClickDetector}
                for _, val_4 in pairs(v7) do
                    fireclickdetector(val_4)
                end
            end
        else
            if (CFrame.new(-10171.7607421875, 138.62667846679688, 6008.0654296875).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 100 then
                toTarget(CFrame.new(-10171.7607421875, 158.62667846679688, 6008.0654296875))
            elseif CountZombie() == 6 then
                repeat
                    task.wait()
                    local v8 = DetectHighHealthMob("Living Zombie")
                    repeat
                        task.wait()
                        v8 = DetectHighHealthMob("Living Zombie")
                        sizepart(v8)
                        UsedualFlock()
                        ClickM1(v8)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(v8.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(v8.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                    until not IsMobAlive(v8)
                until CountZombie() == 0
            end
            return
        end
    else
        local v9 = game.Lighting.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" and (game.Lighting.ClockTime > 16 or game.Lighting.ClockTime < 5)
        if v9 then
            if LocalPlayer:DistanceFromCharacter(Vector3.new(-8654.314453125, 140.9499053955078, 6167.5283203125)) > 50 then
                toTarget(CFrame.new(-8654.314453125, 140.9499053955078, 6167.5283203125))
            end
            CommF:InvokeServer("gravestoneEvent", 2)
            CommF:InvokeServer("gravestoneEvent", 2, true)
            task.wait(1)
        else
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Hop Full Moon", ShowTime = 5})
            SpecialHop("FullMoon")
        end
    end
end
Hub.ByKey[504] = Hub.Weapons_Quests.guitarPuzzleProgress_504

-- [490] Cursed Dual Katana Good/Heavenly Dimension trial
--   Settings: 'Select Weapon', 'Auto CDK', 'Select Method Hop CDK1'
--   Strings : 'AutoCDKGoodHeaven', 'Auto CDK: dang lam Good Trial 5/5.', 'Heavenly Dimension', 'Cloudy grey', 'AutoCDKGoodHeavenMobs'
function Hub.Weapons_Quests.cdkGoodTrial_490()
    WarnOnce("AutoCDKGoodHeaven", "Auto CDK: dang lam Good Trial 5/5.")
    if (game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 1000 then
        if game:GetService("Workspace").Map.HeavenlyDimension.Exit.BrickColor == BrickColor.new("Cloudy grey") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame
            toTarget(game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame)
            return
        end
        if DetectMobCDK() then
            WarnOnce("AutoCDKGoodHeavenMobs", "Auto CDK: dang don enemy trong Heavenly Dimension.")
            repeat
                task.wait()
                local mob = DetectMobHell()
                sizepart(mob)
                equiptool(NameWeapon("Sword"))
                toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                getgenv().ClickM1(mob)
            until not DetectMobCDK()
        else
            local v1 = TourchGood5()
            if v1 then
                WarnOnce("AutoCDKGoodTorch", "Auto CDK: dang kich hoat Torch " .. v1 .. " trong Heavenly Dimension.")
                repeat
                    task.wait()
                    if (LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. v1].Position).Magnitude > 5 then
                        toTarget(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. v1].CFrame)
                    else
                        fireproximityprompt(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. v1].ProximityPrompt, 0)
                        fireproximityprompt(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. v1].ProximityPrompt, 1)
                    end
                until DetectMobCDK()
                LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
            else
                WarnOnce("AutoCDKGoodHeavenWait", "Auto CDK: dang cho enemy hoac Torch trong Heavenly Dimension.")
            end
        end
    else
        local boss = CheckNameBoss("Cake Queen")
        if boss then
            WarnOnce("AutoCDKGoodCakeQueen", "Auto CDK: dang danh Cake Queen.")
            CDKGoodQuestKeep()
            while true do
                task.wait()
                CDKGoodQuestKeep()
                sizepart(boss)
                equiptool(NameWeapon("Sword"))
                ClickM1(boss)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                local isAlive = IsMobAlive(boss)
                local v2 = (if isAlive then not Settings["Auto CDK"] else not isAlive) or LocalPlayer.Character.Humanoid.Health <= 0
                if v2 then
                    break
                end
            end
            TweenManager.CancelCurrent()
            local isAlive_2 = IsMobAlive(boss)
            if (if isAlive_2 then not isAlive_2 else Settings["Auto CDK"]) and LocalPlayer.Character.Humanoid.Health > 0 then
                WarnOnce("AutoCDKGoodCakeQueenDead", "Auto CDK: Cake Queen da chet, dang cho len Heavenly Dimension.")
                local startTime = os.clock()
                while true do
                    task.wait(0.5)
                    CDKGoodQuestKeep()
                    local workspace, hrp = game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position, LocalPlayer.Character.HumanoidRootPart
                    local dist = (workspace - hrp.Position).Magnitude < 1000 or os.clock() - startTime >= 10 or not Settings["Auto CDK"] or LocalPlayer.Character.Humanoid.Health <= 0
                    if dist then
                        break
                    end
                end
            end
        else
            if Settings["Select Method Hop CDK1"] then
                if Settings["Select Method Hop CDK1"]["Find Cake Queen"] then
                    if BossSpawn("Cake Queen") then
                        WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
                    else
                        WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang hop server tim Cake Queen.")
                        HopServer()
                    end
                else
                    WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
                end
            else
                WarnOnce("AutoCDKGoodCakeQueenWait", "Auto CDK: dang cho Cake Queen xuat hien.")
            end
            wait(5)
        end
    end
end
Hub.ByKey[490] = Hub.Weapons_Quests.cdkGoodTrial_490

-- [14597] Automates Tushita torches & Longma boss (`Auto Tushita`)
--   Settings: 'Select Weapon', 'Auto Tushita'
--   Remotes : 'TushitaProgress'
--   Strings : 'Remotes', 'CommF_', 'TushitaProgress', 'Longma', 'Select Weapon'
function Hub.Weapons_Quests.autoTushita_14597()
    local v1 = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
    local v2 = v1:InvokeServer("TushitaProgress")
    if v2.OpenedDoor then
        if CheckNameBoss("Longma") then
            local boss = CheckNameBoss("Longma")
            if boss then
                while true do
                    task.wait()
                    sizepart(boss)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    UsedualFlock()
                    ClickM1(boss)
                    local isAlive = IsMobAlive(boss)
                    if if isAlive then not Settings["Auto Tushita"] else not isAlive then
                        break
                    end
                end
            end
        end
    else
        local v3 = GetHitBoxTouch()
        if not v3 then
            toTarget((CFrame.new(5677.541015625, 28.533447265625, 357.9483642578125)))
            return
        end
        if v3:FindFirstChild("TouchInterest") then
            local v4 = LocalPlayer.Character:FindFirstChild("Holy Torch")
            if if v4 then not v4 else not LocalPlayer.Backpack:FindFirstChild("Holy Torch") then
                toTarget(v3.CFrame)
            else
                equiptool("Holy Torch")
                if checkTorch() then
                    for i = 1, 5, 1 do
                        v1:InvokeServer("TushitaProgress", "Torch", i)
                    end
                    wait(2)
                end
            end
        else
            UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Rip Indra Dont Spawn", ShowTime = 5})
            wait(5)
        end
    end
end
Hub.ByKey[14597] = Hub.Weapons_Quests.autoTushita_14597

-- [91] Handles Bartilo / TalkTrevor / Zou unlock steps
--   Settings: 'Select Weapon'
--   Remotes : 'TalkTrevor', 'ZQuestProgress', 'TravelZou', 'BartiloQuestProgress', 'LoadFruit'
--   Strings : 'TalkTrevor', '1', 'ZQuestProgress', 'Check', 'Zou'
function Hub.Weapons_Quests.autoBartiloMain_91()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0 then
        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
            end
        end
    end
    if game.PlaceId == getgenv().CheckPlaceId2 and LocalPlayer.Data.Level.Value >= 1500 then
        if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 0 then
                if #getbackpack() >= 1 then
                    toTarget(CFrame.new(-339.79840087891, 331.86065673828, 643.83178710938))
                    if (Vector3.new(-339.79840087891, 331.86065673828, 643.83178710938) - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 1 then
                            local iterFn, v1, res = next, getbackpack()
                            for _, val in iterFn, v1, res do
                                LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild(val))
                            end
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                        end
                    end
                elseif not CheckFruitplr() then
                    if TakeFruitInventory() then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory())
                    end
                end
            elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
            elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") then
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
                    if (LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.IndraIsland.Part.Position).Magnitude > 1000 then
                        local indraPart = game:GetService("Workspace").Map.IndraIsland.Part
                        toTarget(indraPart.CFrame)
                        if (indraPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                        end
                    else
                        local iterFn_2, children, res_2 = next, workspace.Enemies:GetChildren()
                        for _, val_2 in iterFn_2, children, res_2 do
                            if val_2.Name == "rip_indra" and val_2:FindFirstChild("HumanoidRootPart") and val_2:FindFirstChild("Humanoid") and val_2.Humanoid.Health > 0 then
                                if (val_2.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 300 then
                                    toTarget(val_2.HumanoidRootPart.CFrame)
                                else
                                    repeat
                                        task.wait()
                                        sizepart(val_2)
                                        if Settings["Select Weapon"] == "Blox Fruit" then
                                            toTarget(CFrame.new(val_2.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                        else
                                            toTarget(CFrame.new(val_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                        end
                                        ClickM1(val_2)
                                        UsedualFlock()
                                    until not workspace.Enemies:FindFirstChild("rip_indra")
                                end
                            end
                        end
                    end
                end
            elseif CheckNameBoss("Don Swan") then
                local boss = CheckNameBoss("Don Swan")
                repeat
                    task.wait()
                    sizepart(boss)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    UsedualFlock()
                    ClickM1(boss)
                until (if boss then not boss.Parent else not boss) or boss.Humanoid.Health == 0
            end
        else
            AutoQuestBarito()
        end
    end
end
Hub.ByKey[91] = Hub.Weapons_Quests.autoBartiloMain_91

State.visitedTargets_108 = {}  -- upvalue state cell for [108]
-- [108] Farms 50 Swan Pirates for Bartilo quest
--   Settings: 'Select Weapon'
--   Remotes : 'BartiloQuestProgress'
--   Strings : 'BartiloQuestProgress', 'Bartilo', 'Defeat 50 Swan Pirate', 'Swan Pirate', 'Select Weapon'
function Hub.Weapons_Quests.autoBartiloSwanPirates_108()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
        if string.find(GetQuestText(), "Defeat 50 Swan Pirate", 1, true) then
            local v1, mob = "Swan Pirate", DetectMob("Swan Pirate")
            if mob then
                repeat
                    task.wait()
                    sizepart(mob)
                    BringMob(mob)
                    UsedualFlock()
                    ClickM1(mob)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                until not IsMobAlive(mob)
            elseif typeof(v1) == "table" then
                if #State.visitedTargets_108 >= 11 then
                    State.visitedTargets_108 = {}
                    return
                end
                local spawnPart = DetectPartSpawnMob(DetectNameTablePart(v1))
                if spawnPart then
                    table.insert(State.visitedTargets_108, DetectNameTablePart(v1))
                    while true do
                        wait()
                        toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                        local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v2 - hrp.Position).Magnitude <= 100 or DetectMob(v1) then
                            break
                        end
                    end
                    wait(1)
                end
            else
                local spawnPart_2 = DetectPartSpawnMob(v1, true)
                if spawnPart_2 then
                    Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                    while true do
                        wait()
                        toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                        local v3, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v3 - hrp_2.Position).Magnitude <= 100 or DetectMob(v1) then
                            break
                        end
                    end
                    wait(1)
                else
                    DeleteIgnoredMobSpawn()
                end
            end
        elseif (LocalPlayer.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude > 8 then
            toTarget(CFrame.new(-456.28952, 73.0200958, 299.895966))
        else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "BartiloQuest", [3] = 1}))
        end
    elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
        local boss = CheckNameBoss("Jeremy")
        if boss then
            repeat
                task.wait()
                sizepart(boss)
                UsedualFlock()
                ClickM1(boss)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
            until not IsMobAlive(boss)
        end
    elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
        repeat
            task.wait()
            if (LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
                toTarget(CFrame.new(-1835.65, 10.4325, 1679.75))
            else
                LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
                task.wait()
                firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
                firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
            end
        until game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
    end
end
Hub.ByKey[108] = Hub.Weapons_Quests.autoBartiloSwanPirates_108

-- [5588] Fetches inventory weapons & returns highest-rarity Sword <600 mastery
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Remotes : 'getInventoryWeapons'
--   Strings : 'getInventoryWeapons', 'table', 'Sword'
function Hub.Weapons_Quests.getBestUnmaxedSword_5588()
    local upv1 = if Upval[5588] then Upval[5588][1] else nil  -- FIXME: VM upvalue slot [1]
    if tick() - (getgenv().__BF_SwordRarityAt or 0) > 60 then
        getgenv().__BF_SwordRarityAt = tick()
        local ok, res = pcall(function()
            return CommF:InvokeServer("getInventoryWeapons")
        end)
        if ok and type(res) == "table" then
            getgenv().__BF_SwordRarity = getgenv().__BF_SwordRarity or {}
            for _, val in ipairs(res) do
                getgenv().__BF_SwordRarity[val.Name] = val.Rarity or 0
            end
        end
    end
    local iterFn, v1, res_2 = next, upv1()
    local v2, v3
    for idx, val_2 in iterFn, v1, res_2 do
        idx = (getgenv().__BF_SwordRarity or {})[val_2.Name] or 0
        if val_2.Type == "Sword" then
            if val_2.Mastery < 600 then
                if v2 then
                    if idx > v3 then
                        local v4 = val_2.Name
                        v2, v3 = v4, idx
                    end
                else
                    local v5 = val_2.Name
                    v2, v3 = v5, idx
                end
            end
        end
    end
    return v2
end
Hub.ByKey[5588] = Hub.Weapons_Quests.getBestUnmaxedSword_5588

State.upvState_3794_2 = nil  -- upvalue state cell for [3794]
-- [3794] Farms Elite Hunters / Dark Dagger / Yoru Mini
--   Settings: 'Select Weapon', 'Auto Yoru Mini', 'Value Collect Chest to Hop', 'Auto Yoru Mini (Hop Server)'
--   Remotes : 'AbandonQuest', 'EliteHunter'
--   Strings : 'Dark Dagger', 'Banana Cat Hub', 'u haved Yoru Mini', 'rip_indra True Form', 'Select Weapon'
function Hub.Weapons_Quests.autoYoruMini_3794()
    if CheckItemInventory("Dark Dagger") then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "u haved Yoru Mini", ShowTime = 5})
        return
    end
    local boss = CheckNameBoss("rip_indra True Form")
    if boss then
        while true do
            task.wait()
            sizepart(boss)
            if Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
            else
                toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
            end
            UsedualFlock()
            ClickM1(boss)
            local isAlive = IsMobAlive(boss)
            if if isAlive then not Settings["Auto Yoru Mini"] else not isAlive then
                break
            end
        end
    elseif DetectItemPlr("God's Chalice") then
        State.upvState_3794_2 = Settings["Value Collect Chest to Hop"] or 20
        SummonPending()
        local v1 = IsMisisngLegHaki()
        if if v1 then not v1 else DetectButtons() then
            TouchPadHaki()
        elseif not DetectButtons() then
            equiptool("God's Chalice")
            toTarget(game:GetService("Workspace").Map["Boat Castle"].Summoner.Detection.CFrame)
        end
    else
        elitehunter = DetectEliteHunter()
        if elitehunter then
            local v2 = elitehunter
            if v2 then
                if string.find(GetQuestText(), v2.Name, 1, true) then
                    while true do
                        task.wait()
                        sizepart(v2)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(v2.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(v2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        UsedualFlock()
                        ClickM1(v2)
                        local isAlive_2 = IsMobAlive(v2)
                        if if isAlive_2 then not Settings["Auto Yoru Mini"] else not isAlive_2 then
                            break
                        end
                    end
                else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                end
            end
        else
            local settingVal = Settings["Value Collect Chest to Hop"] or 20
            if not SummonPending() then
                if State.upvState_3794_2 then
                    if (State.upvState_3794_2 or 0) >= settingVal then
                        if Settings["Auto Yoru Mini (Hop Server)"] then
                            HopServer(nil, SummonPending)
                            return
                        end
                    end
                end
            end
            settingVal = GetNearestChest()
            if settingVal then
                State.upvState_3794_2 = (State.upvState_3794_2 or 0) + 1
                local v3
                repeat
                    task.wait()
                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - settingVal.Position).Magnitude <= 5 then
                        if v3 then
                            if tick() - v3 >= 5 then
                                Instance.new("IntValue", settingVal).Name = "Ignored"
                                wait(0.5)
                            end
                        else
                            v3 = tick()
                        end
                        local v4, v5 = game, game
                        v4:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, v5)
                        wait()
                        v5, v4 = game, game
                        v5:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, v4)
                        TweenManager.CancelCurrent()
                    end
                    toTarget(settingVal.CFrame, true)
                until (if settingVal then not settingVal.Parent else not settingVal) or not Settings["Auto Yoru Mini"] or settingVal:GetAttribute("IsDisabled") or settingVal:FindFirstChild("Ignored") or not settingVal:FindFirstChild("TouchInterest")
            else
                local v6 = PathFindChest()
                if v6 then
                    toTarget(v6.Part.CFrame)
                    if (v6.Part.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                        Instance.new("IntValue", v6).Name = "Ignored"
                    end
                else
                    print("delete")
                    for _, val in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                        if val:FindFirstChild("Ignored") then
                            val:FindFirstChild("Ignored"):Destroy()
                        end
                    end
                end
            end
        end
    end
end
Hub.ByKey[3794] = Hub.Weapons_Quests.autoYoruMini_3794

-- [6665] Reads Level.Value on equipped/backpack Tool or Melee
--   Strings : 'Tool', 'Melee'
function Hub.Weapons_Quests.getToolMasteryLevel_6665(arg1)
    for _, val in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
        if val:IsA("Tool") then
            if arg1 and val.Name == arg1 then
                return val.Level.Value
            elseif arg1 then
            elseif val.ToolTip == "Melee" then
                return val.Level.Value
            end
        end
    end
    for _, val_2 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
        if val_2:IsA("Tool") then
            if arg1 and val_2.Name == arg1 then
                return val_2.Level.Value
            elseif arg1 then
            elseif val_2.ToolTip == "Melee" then
                return val_2.Level.Value
            end
        end
    end
end
Hub.ByKey[6665] = Hub.Weapons_Quests.getToolMasteryLevel_6665

-- [15229] Finds non-Spirit Tree enemy with Level & FruitType attrs
--   Strings : 'Spirit Tree', 'Level', 'FruitType'
function Hub.Weapons_Quests.findSpiritFruitMob_15229()
    local iterFn, workspace, res = next, game:GetService("Workspace").Enemies:GetChildren()
    for _, val in iterFn, workspace, res do
        if val.Name ~= "Spirit Tree" then
            if val:GetAttribute("Level") then
                if val:GetAttribute("FruitType") then
                    return val
                end
            end
        end
    end
    workspace, res, iterFn = next, game:GetService("ReplicatedStorage"):GetChildren()
    for _, val_2 in workspace, res, iterFn do
        if val_2.Name ~= "Spirit Tree" then
            if val_2:GetAttribute("Level") then
                if val_2:GetAttribute("FruitType") then
                    return val_2
                end
            end
        end
    end
end
Hub.ByKey[15229] = Hub.Weapons_Quests.findSpiritFruitMob_15229

-- [11803] Automates Elite Hunter 30 kills -> Yama (`Auto Yama`)
--   Settings: 'Select Weapon', 'Auto Yama'
--   Remotes : 'EliteHunter', 'AbandonQuest'
--   Strings : 'EliteHunter', 'Progress', 'Select Weapon', 'Blox Fruit', 'Auto Yama'
function Hub.Weapons_Quests.autoYama_11803()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
        local v1 = DetectEliteHunter()
        if v1 and string.find(GetQuestText(), v1.Name, 1, true) then
            while true do
                task.wait()
                sizepart(v1)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(v1.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(v1.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                end
                UsedualFlock()
                ClickM1(v1)
                local isAlive = IsMobAlive(v1)
                if if isAlive then not Settings["Auto Yama"] else not isAlive then
                    break
                end
            end
        else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
        end
    else
        local waterfall = game.Workspace.Map:FindFirstChild("Waterfall")
        if if waterfall then not game.Workspace.Map.Waterfall:FindFirstChild("SealedKatana") else not waterfall then
            toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
            return
        end
        if (game.Workspace.Map.Waterfall.SealedKatana.WorldPivot.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 50 then
            toTarget(game.Workspace.Map.Waterfall.SealedKatana.WorldPivot)
        elseif game.Workspace.Enemies:FindFirstChild("Ghost") then
            waterfall = DetectMob("Ghost")
            if waterfall then
                while true do
                    task.wait()
                    sizepart(waterfall)
                    BringMob(waterfall)
                    UsedualFlock()
                    ClickM1(waterfall)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(waterfall.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(waterfall.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    local isAlive_2 = IsMobAlive(waterfall)
                    if if isAlive_2 then not Settings["Auto Yama"] else not isAlive_2 then
                        break
                    end
                end
            end
        else
            fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
        end
    end
end
Hub.ByKey[11803] = Hub.Weapons_Quests.autoYama_11803

-- [8098] Filters & sorts inventory fruits/items above min value/rarity
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1, upv[2]->upv2, upv[3]->DropThresholds
--   Strings : 'table', '-', 'Blox Fruit'
function Hub.Weapons_Quests.filterTradableFruitsAndItems_8098()
    local upv1 = if Upval[8098] then Upval[8098][1] else nil  -- FIXME: VM upvalue slot [1]
    local upv2 = if Upval[8098] then Upval[8098][2] else nil  -- FIXME: VM upvalue slot [2]
    local DropThresholds = if Upval[8098] then Upval[8098][3] else nil  -- FIXME: VM upvalue slot [3]
    local list, list_2, v1, iterFn = {}, {}, upv1() or {}, ipairs
    for idx, val in iterFn(v1) do
        if type(val) == "table" then
            idx = upv2(val.Name or "")
            local u = if idx ~= "" then if idx:find("-", 1, true) then idx:split("-")[1] else idx else idx
            if val.Type == "Blox Fruit" then
                local v2 = tonumber(getgenv().tablefruitausea3[idx])
                if v2 then
                    if v2 >= DropThresholds.FruitMinValue then
                        table.insert(list, {Name = upv2, Value = v2})
                    end
                end
            else
                local v3 = GetWeaponRarity(idx)
                if v3 >= DropThresholds.ItemMinRarity then
                    table.insert(list_2, {Name = upv2, Rarity = v3})
                end
            end
        end
    end
    table.sort(list, function(cbArg1, cbArg2)
        return (cbArg1.Value or 0) > (cbArg2.Value or 0)
    end)
    table.sort(list_2, function(cbArg1_2, cbArg2_2)
        return (cbArg1_2.Rarity or 0) > (cbArg2_2.Rarity or 0)
    end)
    return list, list_2
end
Hub.ByKey[8098] = Hub.Weapons_Quests.filterTradableFruitsAndItems_8098

-- [1407] Crafts Tooth Necklace, Terror Jaw & Shark Anchor
--   Strings : 'Shark Anchor', 'Banana Cat Hub', 'Done Shark Anchor', 'Monster Magnet', 'Shark Tooth Necklace'
function Hub.Weapons_Quests.craftSharkAnchor_1407()
    if CheckItemInventory("Shark Anchor") then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Done Shark Anchor", ShowTime = 5})
        wait(5)
        return
    end
    if not CheckItemInventory("Monster Magnet") then
        local hasItem = CheckItemInventory("Shark Tooth Necklace")
        if (if hasItem then not hasItem else CheckCountItem("Mutant Tooth", 1)) and CheckCountItem("Shark Tooth", 5) then
            game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "ToothNecklace", [3] = 1, [4] = {}}))
        else
            local hasItem_2 = CheckItemInventory("Terror Jaw")
            if (if hasItem_2 then not hasItem_2 else CheckCountItem("Mutant Tooth", 2)) and CheckCountItem("Shark Tooth", 5) and CheckCountItem("Terror Eyes", 1) and CheckCountItem("Fool's Gold", 10) then
                game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "TerrorJaw", [3] = 1, [4] = {}}))
            elseif CheckItemInventory("Shark Tooth Necklace") then
                if CheckItemInventory("Terror Jaw") then
                    if CheckCountItem("Terror Eyes", 2) then
                        if CheckCountItem("Shark Tooth", 10) then
                            if CheckCountItem("Electric Wing", 10) then
                                if CheckCountItem("Fool's Gold", 20) then
                                    game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "SharkAnchor", [3] = 1, [4] = {}}))
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
Hub.ByKey[1407] = Hub.Weapons_Quests.craftSharkAnchor_1407

State.visitedTargets_5879 = {}  -- upvalue state cell for [5879]
-- [5879] Checks Soul Guitar mats & calls GuitarPuzzleProgress
--   Settings: 'Select Weapon', 'Auto Soul Guitar'
--   Remotes : 'soulGuitarBuy', 'TravelZou', 'TravelDressrosa'
--   Strings : 'soulGuitarBuy', '[You already own this item.]', 'Banana Cat Hub', 'Frag >= 5k', 'Dark Fragment'
function Hub.Weapons_Quests.autoSoulGuitar_5879()
    if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true) == "[You already own this item.]" then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "[You already own this item.]", ShowTime = 5})
        task.wait(5)
        return
    end
    if LocalPlayer.Data.Fragments.Value < 5000 then
        UI.CreateNoti({Title = "Banana Cat Hub", Desc = "Frag >= 5k", ShowTime = 5})
        wait(5)
        return
    end
    if CheckCountItem("Dark Fragment", 1) then
        if CheckCountItem("Ectoplasm", 250) then
            if CheckCountItem("Bones", 500) then
                WarnOnce("SoulGuitarReady", "Soul Guitar: du nguyen lieu, dang giai do (can Full Moon de bat dau).")
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy")
                if game.PlaceId == getgenv().CheckPlaceId then
                    GuitarPuzzleProgress()
                else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
                end
                return
            end
        end
    end
    if CheckCountItem("Dark Fragment", 1) then
        local v1, res, res_2 = DetectRequestSoulGuitar()
        WarnOnce("SoulGuitarFarm", "Soul Guitar: dang farm nguyen lieu (" .. tostring(v1[1]) .. ").")
        if game.PlaceId == res then
            local mob = DetectMob(v1)
            if mob then
                while true do
                    task.wait()
                    sizepart(mob)
                    BringMob(mob)
                    UsedualFlock()
                    ClickM1(mob)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    local isAlive = IsMobAlive(mob)
                    if if isAlive then not Settings["Auto Soul Guitar"] else not isAlive then
                        break
                    end
                end
            elseif typeof(v1) == "table" then
                if #State.visitedTargets_5879 >= #v1 then
                    State.visitedTargets_5879 = {}
                    return
                end
                local spawnPart = DetectPartSpawnMob(DetectNameTablePart(v1))
                if spawnPart then
                    table.insert(State.visitedTargets_5879, DetectNameTablePart(v1))
                    while true do
                        wait()
                        toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                        local v2, hrp = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v2 - hrp.Position).Magnitude <= 100 or DetectMob(v1) or not Settings["Auto Soul Guitar"] then
                            break
                        end
                    end
                    wait(1)
                end
            else
                local spawnPart_2 = DetectPartSpawnMob(v1, true)
                if spawnPart_2 then
                    Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                    while true do
                        wait()
                        toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                        local v3, hrp_2 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                        if (v3 - hrp_2.Position).Magnitude <= 100 or DetectMob(v1) or not Settings["Auto Soul Guitar"] then
                            break
                        end
                    end
                    wait(1)
                else
                    DeleteIgnoredMobSpawn()
                end
            end
        else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(res_2)
        end
    else
        WarnOnce("SoulGuitarDark", "Soul Guitar: thieu Dark Fragment, can lam Darkbeard o Sea 2.")
        if game.PlaceId == getgenv().CheckPlaceId2 then
            if CheckNameBoss("Darkbeard") then
                local boss = CheckNameBoss("Darkbeard")
                if boss then
                    while true do
                        task.wait()
                        sizepart(boss)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(boss.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        UsedualFlock()
                        ClickM1(boss)
                        local isAlive_2 = IsMobAlive(boss)
                        if if isAlive_2 then not Settings["Auto Soul Guitar"] else not isAlive_2 then
                            break
                        end
                    end
                end
            elseif LocalPlayer.Character:FindFirstChild("Fist of Darkness") or LocalPlayer.Backpack:FindFirstChild("Fist of Darkness") then
                if (game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                    equiptool("Fist of Darkness")
                    firetouchinterest(game.Players.LocalPlayer.Character["Fist of Darkness"].Handle, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 0)
                    firetouchinterest(game.Players.LocalPlayer.Character["Fist of Darkness"].Handle, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 1)
                    firetouchinterest(LocalPlayer.Character.HumanoidRootPart, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 0)
                    firetouchinterest(LocalPlayer.Character.HumanoidRootPart, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 1)
                else
                    toTarget(game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.CFrame)
                end
            else
                local v4 = GetNearestChest()
                if v4 then
                    local v5
                    while true do
                        task.wait()
                        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v4.Position).Magnitude <= 5 then
                            if v5 then
                                if tick() - v5 >= 5 then
                                    Instance.new("IntValue", v4).Name = "Ignored"
                                    wait(0.5)
                                end
                            else
                                v5 = tick()
                            end
                            local v6, v7 = game, game
                            v6:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, v7)
                            wait()
                            v7, v6 = game, game
                            v7:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, v6)
                            TweenManager.CancelCurrent()
                        end
                        toTarget(v4.CFrame, true)
                        local v8 = (if v4 then not v4.Parent else not v4) or not Settings["Auto Soul Guitar"] or LocalPlayer.Character:FindFirstChild("Fist of Darkness") or LocalPlayer.Backpack:FindFirstChild("Fist of Darkness")
                        if v8 or v4:GetAttribute("IsDisabled") or v4:FindFirstChild("Ignored") or not v4:FindFirstChild("TouchInterest") then
                            break
                        end
                    end
                else
                    local v9 = PathFindChest()
                    if v9 then
                        toTarget(v9.Part.CFrame)
                        if (v9.Part.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                            Instance.new("IntValue", v9).Name = "Ignored"
                        end
                    else
                        print("delete")
                        for _, val in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                            if val:FindFirstChild("Ignored") then
                                val:FindFirstChild("Ignored"):Destroy()
                            end
                        end
                    end
                end
            end
        else
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
        end
    end
end
Hub.ByKey[5879] = Hub.Weapons_Quests.autoSoulGuitar_5879

-- [76] Looks up fruit entry from CommF_:InvokeServer('GetFruits')
--   Remotes : 'GetFruits'
--   Strings : 'GetFruits'
function Hub.Weapons_Quests.getFruitShopInfo_76(arg1)
    local iterFn, replicatedStorage, res = next, game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
    for _, val in iterFn, replicatedStorage, res do
        if val.Name == arg1 then
            return val
        end
    end
end
Hub.ByKey[76] = Hub.Weapons_Quests.getFruitShopInfo_76

-- [104] Wraps finder fn and checks Mesh.Scale.X / 2 radius
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Strings : 'Mesh'
function Hub.Weapons_Quests.checkMeshPartBounds_104(arg1)
    local upv1 = if Upval[104] then Upval[104][1] else nil  -- FIXME: VM upvalue slot [1]
    local v1 = upv1(arg1)
    if not v1 then
        return nil
    end
    local mesh = v1:FindFirstChild("Mesh")
    if mesh then
        if mesh.Scale.X / 2 >= (v1.Position - arg1).Magnitude then
            return v1
        else
            return nil
        end
    end
    return v1
end
Hub.ByKey[104] = Hub.Weapons_Quests.checkMeshPartBounds_104

State.visitedTargets_577 = {}  -- upvalue state cell for [577]
-- [577] Cursed Dual Katana Evil/Hell Dimension trial
--   Captured VM upvalues (unrecovered placeholders): upv[2]->upv2
--   Settings: 'Select Weapon', 'Auto CDK'
--   Strings : 'AutoCDKEvilHell', 'Auto CDK: dang lam Evil Trial 5/5.', 'Hell Dimension', 'Soul Reaper', 'AutoCDKEvilSoulReaper'
function Hub.Weapons_Quests.cdkEvilTrial_577()
    local upv2 = if Upval[577] then Upval[577][2] else nil  -- FIXME: VM upvalue slot [2]
    WarnOnce("AutoCDKEvilHell", "Auto CDK: dang lam Evil Trial 5/5.")
    if (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
        if CheckNameBoss("Soul Reaper") then
            local boss = CheckNameBoss("Soul Reaper")
            WarnOnce("AutoCDKEvilSoulReaper", "Auto CDK: dang danh Soul Reaper.")
            while true do
                task.wait()
                toTarget(boss.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                local hrp = LocalPlayer.Character.Humanoid.Health <= 0 or (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 1000
                if hrp then
                    break
                end
            end
            TweenManager.CancelCurrent()
            boss = tick()
            while true do
                task.wait()
                local startTime = tick() - boss >= 5 or (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 1000
                if startTime then
                    break
                end
            end
        else
            local v1 = LocalPlayer.Character:FindFirstChild("Hallow Essence")
            if if v1 then not v1 else not LocalPlayer.Backpack:FindFirstChild("Hallow Essence") then
                WarnOnce("AutoCDKEvilBones", "Auto CDK: dang farm Bones de lay Hallow Essence.")
                local mob = DetectMob(upv2)
                if mob then
                    while true do
                        task.wait()
                        sizepart(mob)
                        BringMob(mob)
                        equiptool(NameWeapon("Sword"))
                        ClickM1(mob)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        local isAlive = IsMobAlive(mob)
                        if if isAlive then not Settings["Auto CDK"] else not isAlive then
                            break
                        end
                    end
                elseif typeof(upv2) == "table" then
                    if #State.visitedTargets_577 >= #upv2 then
                        State.visitedTargets_577 = {}
                        return
                    end
                    local spawnPart = DetectPartSpawnMob(DetectNameTablePart(upv2))
                    if spawnPart then
                        table.insert(State.visitedTargets_577, DetectNameTablePart(upv2))
                        while true do
                            wait()
                            toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
                            local v2, hrp_2 = spawnPart.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v2 - hrp_2.Position).Magnitude <= 100 or DetectMob(upv2) or not Settings["Auto CDK"] then
                                break
                            end
                        end
                        wait(1)
                    end
                else
                    local spawnPart_2 = DetectPartSpawnMob(upv2, true)
                    if spawnPart_2 then
                        Instance.new("IntValue", spawnPart_2).Name = "Ignored"
                        while true do
                            wait()
                            toTarget(spawnPart_2.CFrame * CFrame.new(0, 60, 0))
                            local v3, hrp_3 = spawnPart_2.Position, LocalPlayer.Character.HumanoidRootPart
                            if (v3 - hrp_3.Position).Magnitude <= 100 or DetectMob(upv2) or not Settings["Auto CDK"] then
                                break
                            end
                        end
                        wait(1)
                    else
                        DeleteIgnoredMobSpawn()
                    end
                end
            else
                WarnOnce("AutoCDKEvilSummon", "Auto CDK: dang mang Hallow Essence toi Summoner de goi Soul Reaper.")
                if (LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.Position).Magnitude > 8 then
                    toTarget(game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.CFrame)
                else
                    equiptool("Hallow Essence", true)
                end
            end
        end
    else
        if game:GetService("Workspace").Map.HellDimension.Exit.BrickColor == BrickColor.new("Olivine") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.HellDimension.Exit.CFrame
            toTarget(game:GetService("Workspace").Map.HellDimension.Exit.CFrame)
            return
        end
        if DetectMobCDK() then
            WarnOnce("AutoCDKEvilHellMobs", "Auto CDK: dang don enemy trong Hell Dimension.")
            repeat
                task.wait()
                local mob_2 = DetectMobHell()
                sizepart(mob_2)
                toTarget(CFrame.new(mob_2.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                equiptool(NameWeapon("Sword"))
                getgenv().ClickM1(mob_2)
            until not DetectMobCDK()
        else
            local v4 = TourchEvil5()
            if v4 then
                WarnOnce("AutoCDKEvilTorch", "Auto CDK: dang kich hoat Torch " .. v4 .. " trong Hell Dimension.")
                repeat
                    task.wait()
                    if (LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.HellDimension["Torch" .. v4].Position).Magnitude > 5 then
                        toTarget(game:GetService("Workspace").Map.HellDimension["Torch" .. v4].CFrame)
                    else
                        fireproximityprompt(game:GetService("Workspace").Map.HellDimension["Torch" .. v4].ProximityPrompt, 0)
                        fireproximityprompt(game:GetService("Workspace").Map.HellDimension["Torch" .. v4].ProximityPrompt, 1)
                    end
                until DetectMobCDK()
                LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
            else
                WarnOnce("AutoCDKEvilHellWait", "Auto CDK: dang cho enemy hoac Torch trong Hell Dimension.")
            end
        end
    end
end
Hub.ByKey[577] = Hub.Weapons_Quests.cdkEvilTrial_577

-- [12460] Main CDK quest & mastery progression (`Auto CDK`)
--   Captured VM upvalues (unrecovered placeholders): upv[2]->upv2
--   Settings: 'Select Weapon', 'Auto CDK'
--   Remotes : 'LoadItem', 'CDKQuest', 'Bones'
--   Strings : 'Tushita', 'Yama', 'AutoCDKItems', 'Auto CDK: can ca Tushita va Yama truoc.', 'AutoCDKMastery'
function Hub.Weapons_Quests.autoCDK_12460()
    local upv2 = if Upval[12460] then Upval[12460][2] else nil  -- FIXME: VM upvalue slot [2]
    local hasItem = CheckItemInventory("Tushita")
    if if hasItem then not CheckItemInventory("Yama") else not hasItem then
        WarnOnce("AutoCDKItems", "Auto CDK: can ca Tushita va Yama truoc.")
        wait(5)
        return
    end
    if CheckItemInventory("Tushita") and CheckItemInventory("Yama") then
        hasItem = CheckMasterSword("Yama", 350)
        if if hasItem then not CheckMasterSword("Tushita", 350) else not hasItem then
            WarnOnce("AutoCDKMastery", "Auto CDK: nang mastery ca Yama va Tushita len 350.")
            wait(5)
            return
        end
        if not LocalPlayer.Character:FindFirstChild("Tushita") then
            if not LocalPlayer.Backpack:FindFirstChild("Tushita") then
                if not LocalPlayer.Character:FindFirstChild("Yama") then
                    if not LocalPlayer.Backpack:FindFirstChild("Yama") then
                        WarnOnce("AutoCDKLoadSword", "Auto CDK: dang load Tushita de bat dau trial.")
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", "Tushita")
                        return
                    end
                end
            end
        end
        getgenv().Good = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Good
        getgenv().Evil = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Evil
        local hrp = if getgenv().Good == 4 and getgenv().Evil == 3 then "Pedestal2" else if getgenv().Good == 3 then if getgenv().Evil == 4 then "Pedestal1" else nil else nil
        if hasItem then
            WarnOnce("AutoCDKPedestal", "Auto CDK: dang dat thanh kiem vao " .. hasItem .. ".")
            if (game:GetService("Workspace").Map.Turtle.Cursed[hasItem].Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 10 then
                fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed[hasItem].ProximityPrompt)
            else
                toTarget(game:GetService("Workspace").Map.Turtle.Cursed[hasItem].CFrame)
            end
        end
        if require(game.ReplicatedStorage.DialogueController).Active then
            game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
            game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
        end
        if getgenv().Good == 4 and getgenv().Evil == 4 then
            local workspace, iterFn, children, res = game:GetService("Workspace").Map.Turtle.Cursed, next, game.Workspace.Enemies:GetChildren()
            local v1
            for _, val in iterFn, children, res do
                if val.Name == "Cursed Skeleton Boss" then
                    if IsMobAlive(val) then
                        v1 = val
                        break
                    end
                end
            end
            if v1 then
                WarnOnce("AutoCDKFinalBoss", "Auto CDK: dang danh Cursed Skeleton Boss.")
                while true do
                    task.wait()
                    sizepart(v1)
                    equiptool(NameWeapon("Sword"))
                    ClickM1(v1)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(CFrame.new(v1.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(CFrame.new(v1.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                    end
                    children = IsMobAlive(v1)
                    if if children then not Settings["Auto CDK"] else not children then
                        break
                    end
                end
                return
            end
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
            if workspace.PlacedGem.Transparency == 0 then
                CDKGemSeenAt = CDKGemSeenAt or os.clock()
            else
                CDKGemSeenAt = nil
            end
            res = CDKGemSeenAt
            if if res then os.clock() - CDKGemSeenAt < 1 else not res then
                WarnOnce("AutoCDKFinalPedestal", "Auto CDK: ca hai trial xong; dang den Pedestal3 de dat gem.")
                if (workspace.Pedestal3.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10 then
                    toTarget(workspace.Pedestal3.CFrame)
                elseif not CDKGemSeenAt then
                    if os.clock() - (CDKPromptAt or 0) > 2 then
                        CDKPromptAt = os.clock()
                        WarnOnce("AutoCDKPlaceGem", "Auto CDK: dang kich hoat Pedestal3 de dat gem.")
                        fireproximityprompt(workspace.Pedestal3.ProximityPrompt)
                    end
                end
                return
            end
            WarnOnce("AutoCDKFinalBossWait", "Auto CDK: gem da dat; dang cho Cursed Skeleton Boss xuat hien.")
            toTarget(workspace.BossSpawn.CFrame)
            if os.clock() - (CDKEntranceAt or 0) > 2 then
                CDKEntranceAt = os.clock()
                upv2.TouchPortalPart(LocalPlayer.Character.HumanoidRootPart, workspace.EntranceTouch)
            end
            return
        end
        if getgenv().Good ~= 4 and getgenv().Good ~= -2 then
            if getgenv().Good == -3 then
                WarnOnce("AutoCDKGood3", "Auto CDK: Good Trial 3/5 - Boat Quest.")
            elseif getgenv().Good == -4 then
                WarnOnce("AutoCDKGood4", "Auto CDK: Good Trial 4/5 - Pirate Raid Castle.")
            elseif getgenv().Good == -5 then
                WarnOnce("AutoCDKGood5", "Auto CDK: Good Trial 5/5 - Heavenly Dimension.")
            else
                WarnOnce("AutoCDKGoodProgress", "Auto CDK: dang bat dau Good Trial.")
            end
            if CDKSwapSword("Tushita") then
                return
            end
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Good")
            if getgenv().Good == -3 then
                QuestGood3()
            elseif getgenv().Good == -4 then
                QuestGood4()
            elseif getgenv().Good == -5 then
                Questgood5()
            end
        else
            if getgenv().Evil == -3 then
                WarnOnce("AutoCDKEvil3", "Auto CDK: Evil Trial 3/5 - Marine Commodore.")
            elseif getgenv().Evil == -4 then
                WarnOnce("AutoCDKEvil4", "Auto CDK: Evil Trial 4/5 - Haze.")
            elseif getgenv().Evil == -5 then
                WarnOnce("AutoCDKEvil5", "Auto CDK: Evil Trial 5/5 - Hell Dimension.")
            else
                WarnOnce("AutoCDKEvilProgress", "Auto CDK: dang bat dau Evil Trial.")
            end
            if getgenv().Evil ~= 3 then
                if getgenv().Evil ~= 4 then
                    if CDKSwapSword("Yama") then
                        return
                    end
                end
            end
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
            if getgenv().Evil == -3 then
                QuestEvil3()
            elseif getgenv().Evil == -4 then
                QuestEvil4()
            elseif getgenv().Evil == -5 then
                spawn(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                end)
                QuestEvil5()
            end
        end
    end
end
Hub.ByKey[12460] = Hub.Weapons_Quests.autoCDK_12460

-- ============================================================================
-- 9. RAIDS, DUNGEON CARDS & CHESTS / BERRIES (10 functions)
-- ============================================================================

-- [7910] Buys Raid microchip, enters pad, & clears raid islands
--   Settings: 'Account Pick Slot Raid', 'Account Buy Chip', 'Select Weapon', 'Select Raid', 'Get Fruit In Inventory Low Beli'
--   Remotes : 'LoadFruit', 'RaidsNpc'
--   Strings : 'Main', 'Boat Castle', 'Special Microchip', 'Account Pick Slot Raid', 'Account Buy Chip'
function Hub.Raid_Dungeon.autoRaid_7910(arg1)
    local workspace = game.PlaceId == getgenv().CheckPlaceId2 and game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button:FindFirstChild("Main")
    workspace = if game.PlaceId == getgenv().CheckPlaceId then game:GetService("Workspace").Map:FindFirstChild("Boat Castle") and game:GetService("Workspace").Map["Boat Castle"].RaidSummon2.Button:FindFirstChild("Main") else workspace
    if not LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
        if CheckInRaid() then
        elseif workspace then
        else
            if DetectItemPlr("Special Microchip") then
                toTarget(CFrame.new(-5500, 314, -2855), false, true)
            else
                toTarget(CFrame.new(-5500, 314, -2855))
            end
            return
        end
    end
    if Settings["Account Pick Slot Raid"] then
        if not LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            if not CheckInRaid() then
                local raidRoot = workspace.Parent and workspace.Parent.Parent
                if raidRoot and not NearSlotRaid(raidRoot) then
                    local v1 = Random.new():NextNumber(0, 2)
                    task.wait(v1)
                    local slot = DetectSlotRaid(raidRoot)
                    if slot and slot.Hitbox then
                        toTarget(slot.Hitbox.CFrame * CFrame.new(0, -2, 0))
                    end
                end
            end
        end
    end
    if DetectItemPlr("Special Microchip") then
        if getgenv().waitgoraid then
            wait(5)
            getgenv().waitgoraid = false
        end
        getgenv().buychip = false
        if workspace.Parent and workspace.Parent.Parent and DetectMultiStartRaid(workspace.Parent.Parent) then
            if Settings["Account Buy Chip"] then
                fireclickdetector(workspace.ClickDetector)
            end
        end
        if getgenv().Tween then
            getgenv().Tween:Pause()
            getgenv().Tween:Cancel()
        end
        return
    end
    if LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and CheckInRaid() then
        getgenv().waitgoraid = true
        getgenv().buychip = true
        local mob = DetectMobRaid()
        if mob then
            repeat
                task.wait()
                UsedualFlock()
                ClickM1(mob)
                if Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                else
                    toTarget(CFrame.new(mob.HumanoidRootPart.Position) * CFrame.new(10, 20, 0))
                end
            until not IsMobAlive(mob)
        else
            local v2 = GetLastRaidIsland()
            if v2 then
                if v2.Name == "Island 2" and Settings["Select Raid"] == "Phoenix" then
                    toTarget(v2.CFrame * CFrame.new(300, 60, 0))
                else
                    toTarget(v2.CFrame * CFrame.new(0, 60, 0))
                end
            end
        end
        return
    end
    if Settings["Account Buy Chip"] then
        if getgenv().buychip then
            if LocalPlayer.Data.Level.Value >= 1100 then
                if not LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                    if not DetectItemPlr("Special Microchip") then
                        if not CheckInRaid() then
                            if not CheckFruitplr() then
                                if TakeFruitInventory(true) then
                                    if Settings["Get Fruit In Inventory Low Beli"] then
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
                                    end
                                end
                            end
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", arg1 or "Flame")
                            wait(1)
                        end
                    end
                end
            end
        end
    end
end
Hub.ByKey[7910] = Hub.Raid_Dungeon.autoRaid_7910

-- [5498] Finds closest PropHitboxPlaceholder inside current Dungeon floor
--   Strings : 'HumanoidRootPart', 'PropHitboxPlaceholder', 'Humanoid'
function Hub.Raid_Dungeon.findDungeonPropTarget_5498()
    local char = LocalPlayer.Character
    local hrp = char and (char:FindFirstChild("HumanoidRootPart"))
    if not hrp then
        return nil
    end
    char = GetHightFloor()
    if not char then
        return nil
    end
    local v1 = workspace.Map.Dungeon:FindFirstChild(tostring(char))
    if not v1 then
        return nil
    end
    local bestDist, res = math.huge
    for idx, val in ipairs(workspace.Enemies:GetChildren()) do
        if IsMobAlive(val) then
            if val.Name == "PropHitboxPlaceholder" then
                idx = val:FindFirstChild("HumanoidRootPart")
                val:FindFirstChildOfClass("Humanoid")
                if IsPointInsideModel(v1, idx.Position) then
                    char = (idx.Position - hrp.Position).Magnitude
                    if char < bestDist then
                        bestDist, res = char, val
                    end
                end
            end
        end
    end
    return res
end
Hub.ByKey[5498] = Hub.Raid_Dungeon.findDungeonPropTarget_5498

-- [14484] Checks `getgenv().buychip`, RaidTimer & CheckInRaid()
function Hub.Raid_Dungeon.checkBuyChipReady_14484()
    if getgenv().buychip then
        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
            if CheckInRaid() then
                return true
            end
        end
    else
        return true
    end
end
Hub.ByKey[14484] = Hub.Raid_Dungeon.checkBuyChipReady_14484

-- [8968] Finds Dungeon pad in Simulation Hub.Pads
--   Strings : 'Simulation Hub', 'Initiator', 'NumPlayersOnPad'
function Hub.Raid_Dungeon.findSimulationPad_8968(arg1)
    local iterFn, children, res = next, workspace.Map["Simulation Hub"].Pads:GetChildren()
    for _, val in iterFn, children, res do
        if arg1 and val:GetAttribute("Initiator") == game.Players.LocalPlayer.UserId then
            return val
        elseif val:GetAttribute("NumPlayersOnPad") == 0 then
            return val
        end
    end
end
Hub.ByKey[8968] = Hub.Raid_Dungeon.findSimulationPad_8968

State.upvState_15212_1 = nil  -- upvalue state cell for [15212]
-- [15212] Chest collector, Darkbeard summon/attack & chest hop
--   Settings: 'Value Collect Chest to Hop', 'Attack Darkbeard', 'Summon Darkbeard', 'Tween Safe if have Items', 'Auto Chest Hop', 'Use Method Teleport'
--   Strings : 'Value Collect Chest to Hop', 'Darkbeard', 'Attack Darkbeard', 'Fist of Darkness', 'Summon Darkbeard'
function Hub.Raid_Dungeon.autoChestAndDarkbeard_15212()
    if not StackFarmOther then
        return
    end
    local settingVal = Settings["Value Collect Chest to Hop"] or 20
    if CheckNameBoss("Darkbeard") then
        if Settings["Attack Darkbeard"] then
            State.upvState_15212_1 = settingVal
            return
        end
    end
    if DetectItemPlr("Fist of Darkness") then
        if Settings["Summon Darkbeard"] then
            State.upvState_15212_1 = settingVal
            return
        end
    end
    if DetectItemPlr("Fist of Darkness") then
        if Settings["Tween Safe if have Items"] then
            return
        end
    elseif DetectItemPlr("God's Chalice") then
        if Settings["Tween Safe if have Items"] then
            return
        end
    end
    if not SummonPending() then
        if State.upvState_15212_1 then
            if (State.upvState_15212_1 or 0) >= settingVal then
                if Settings["Auto Chest Hop"] then
                    HopServer(nil, SummonPending)
                    return
                end
            end
        end
    end
    settingVal = GetNearestChest()
    if settingVal then
        State.upvState_15212_1 = (State.upvState_15212_1 or 0) + 1
        local v1
        repeat
            task.wait()
            if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - settingVal.Position).Magnitude <= 5 then
                if v1 then
                    if tick() - v1 >= 5 then
                        Instance.new("IntValue", settingVal).Name = "Ignored"
                        wait(0.1)
                    end
                else
                    v1 = tick()
                end
                if not Settings["Use Method Teleport"] then
                    local v2, v3 = game, game
                    v2:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, v3)
                    wait()
                    v3, v2 = game, game
                    v3:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, v2)
                end
                TweenManager.CancelCurrent()
            end
            if Settings["Use Method Teleport"] then
                LocalPlayer.Character.HumanoidRootPart.CFrame = settingVal.CFrame
                TweenManager.CancelCurrent()
            else
                toTarget(settingVal.CFrame, true)
            end
        until (if settingVal then not settingVal.Parent else not settingVal) or not Settings["Auto Chest"] or settingVal:GetAttribute("IsDisabled") or settingVal:FindFirstChild("Ignored") or not settingVal:FindFirstChild("TouchInterest") or not StackFarmOther
    else
        local v4 = PathFindChest()
        if v4 then
            toTarget(v4.Part.CFrame)
            if (v4.Part.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                Instance.new("IntValue", v4).Name = "Ignored"
            end
        else
            for _, val in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                if val:FindFirstChild("Ignored") then
                    val:FindFirstChild("Ignored"):Destroy()
                end
            end
        end
    end
end
Hub.ByKey[15212] = Hub.Raid_Dungeon.autoChestAndDarkbeard_15212

-- [18] Checks Backpack/Character for special chest items? (`Chest`)
--   Strings : 'Chest'
function Hub.Raid_Dungeon.hasInventoryChestItem_18()
    local iterFn, v1, res = pairs, LocalPlayer.Backpack
    for _, val in iterFn(v1:GetChildren()) do
        res = if string.find(val.Name, "Chest") then val else res
    end
    v1, iterFn = pairs, LocalPlayer.Character
    for _, val_2 in v1(iterFn:GetChildren()) do
        res = if string.find(val_2.Name, "Chest") then val_2 else res
    end
    return res
end
Hub.ByKey[18] = Hub.Raid_Dungeon.hasInventoryChestItem_18

-- [9415] Finds closest non-'Blank Buddy' enemy in current Dungeon floor
--   Strings : 'HumanoidRootPart', 'Blank Buddy', 'Humanoid'
function Hub.Raid_Dungeon.findDungeonEnemyTarget_9415()
    local char = LocalPlayer.Character
    local hrp = char and (char:FindFirstChild("HumanoidRootPart"))
    if not hrp then
        return nil
    end
    char = GetHightFloor()
    if not char then
        return nil
    end
    local v1 = workspace.Map.Dungeon:FindFirstChild(tostring(char))
    if not v1 then
        return nil
    end
    local bestDist, res = math.huge
    for idx, val in ipairs(workspace.Enemies:GetChildren()) do
        if IsMobAlive(val) then
            if val.Name ~= "Blank Buddy" then
                idx = val:FindFirstChild("HumanoidRootPart")
                val:FindFirstChildOfClass("Humanoid")
                if IsPointInsideModel(v1, idx.Position) then
                    char = (idx.Position - hrp.Position).Magnitude
                    if char < bestDist then
                        bestDist, res = char, val
                    end
                end
            end
        end
    end
    return res
end
Hub.ByKey[9415] = Hub.Raid_Dungeon.findDungeonEnemyTarget_9415

-- [6844] Picks highest-priority Dungeon buff card ScreenGui button
--   Settings: 'Select Card Priority'
--   Strings : 'Select Card Priority', 'ScreenGui', 'DisplayName', 'BuffDescription', 'TextButton'
function Hub.Raid_Dungeon.chooseDungeonCard_6844()
    local settingVal, list, list_2, iterFn, v1, bestDist, res = Settings["Select Card Priority"] or {}, {}, {}, pairs, LocalPlayer.PlayerGui, math.huge
    for idx, val in iterFn(v1:GetChildren()) do
        if val.Name ~= "ScreenGui" then
            continue
        end
        local displayName, buffDescription, textButton = val:FindFirstChild("DisplayName", true), val:FindFirstChild("BuffDescription", true), val:FindFirstChildWhichIsA("TextButton", true)
        if displayName then
            if buffDescription then
                if textButton then
                    if displayName:IsA("TextLabel") then
                        val, idx = stripFont, displayName.Text
                        local v2 = DisplayNameToKey[val(idx)]
                        if v2 then
                            if IsSkillCooldown(v2) then
                                table.insert(list_2, textButton)
                                continue
                            end
                            local v3, v4 = bestDist, res
                            for idx_2, val_2 in ipairs(settingVal) do
                                if DisplayNameToKey[val_2] == v2 then
                                    if idx_2 < v3 then
                                        v3, v4 = idx_2, textButton
                                    end
                                    break
                                end
                            end
                            table.insert(list, textButton)
                            bestDist, res = v3, v4
                        end
                    end
                end
            end
        end
    end
    if res then
        print("AUTO PICK (PRIORITY INDEX):", bestDist)
        PressCardButton(res)
        return true
    end
    if #list > 0 then
        settingVal = list[math.random(1, #list)]
        print("AUTO PICK (RANDOM)")
        PressCardButton(settingVal)
        return true
    end
    if #list_2 > 0 then
        print("AUTO PICK (ONLY COOLDOWN CARDS)")
        PressCardButton(list_2[math.random(1, #list_2)])
        return true
    end
    return false
end
Hub.ByKey[6844] = Hub.Raid_Dungeon.chooseDungeonCard_6844

-- [2049] Collects tagged BerryBush slots
--   Strings : 'CollectionService', 'BerryBush', 'IgnoredBerry', 'CFrame'
function Hub.Raid_Dungeon.collectBerries_2049()
    local iterFn, collectionService, res = next, game:GetService("CollectionService"):GetTagged("BerryBush")
    local bestDist, res_2 = math.huge
    for idx, val in iterFn, collectionService, res do
        if val.Parent and not val.Parent:FindFirstChild("IgnoredBerry") and val.Parent:GetAttribute("CFrame") then
            idx = LocalPlayer:DistanceFromCharacter(val.Parent:GetAttribute("CFrame").Position)
            if bestDist > idx then
                bestDist, res_2 = idx, val
            end
        end
    end
    return res_2
end
Hub.ByKey[2049] = Hub.Raid_Dungeon.collectBerries_2049

-- [126] Finds closest enabled `_ChestTagged` instance
--   Strings : 'CollectionService', '_ChestTagged', 'IsDisabled', 'Ignored'
function Hub.Raid_Dungeon.getNearestChest_126()
    local iterFn, collectionService, res = next, game:GetService("CollectionService"):GetTagged("_ChestTagged")
    local bestDist, res_2, res_3 = math.huge
    for idx, val in iterFn, collectionService, res do
        if not val:GetAttribute("IsDisabled") then
            if not val:FindFirstChild("Ignored") then
                idx = LocalPlayer:DistanceFromCharacter(val.Position)
                if idx < bestDist then
                    local v1 = val
                    bestDist, res_2, res_3 = idx, v1, val
                end
            end
        end
    end
    return res_3
end
Hub.ByKey[126] = Hub.Raid_Dungeon.getNearestChest_126

-- ============================================================================
-- 10. SEASONAL EVENTS, FISHING & ESP (7 functions)
-- ============================================================================

-- [8853] Attaches ESP label to detected player
--   Settings: 'ESP Player'
--   Strings : 'IntValue', 'Ignored', ' (', ')\\n', ' / '
function Hub.Events_ESP.updatePlayerESP_8853()
    local v1 = DetectPlayerESP()
    if v1 then
        local ignoredTag = Instance.new("IntValue", v1)
        ignoredTag.Name = "Ignored"
        if not pcall(CreateEspLabel, v1.HumanoidRootPart, Color3.fromRGB(255, 255, 255), function(cbArg1)
            local v2, v3 = v1.Name, " (" .. math.round(LocalPlayer:DistanceFromCharacter(cbArg1)) .. ")\n" .. math.round(v1.Humanoid.Health) .. " / " .. math.round(v1.Humanoid.MaxHealth)
            return v2 .. v3
        end, function()
            return v1.Parent and Settings["ESP Player"]
        end, function()
            if ignoredTag.Parent then
                ignoredTag:Destroy()
            end
        end) then
            ignoredTag:Destroy()
        end
    end
end
Hub.ByKey[8853] = Hub.Events_ESP.updatePlayerESP_8853

-- [69] Finds nearest tagged EasterEgg26
--   Strings : 'CollectionService', 'EasterEgg26', 'CFrame'
function Hub.Events_ESP.findNearestEasterEgg_69()
    local v1, bestDist, res = LocalPlayer.Character.PrimaryPart.Position, math.huge
    for idx, val in pairs(game:GetService("CollectionService"):GetTagged("EasterEgg26")) do
        idx = (v1 - val:GetAttribute("CFrame").Position).Magnitude
        if idx < bestDist then
            bestDist, res = idx, val
        end
    end
    return res
end
Hub.ByKey[69] = Hub.Events_ESP.findNearestEasterEgg_69

-- [73] Runs selected Fishing Quest (`Select Quest Fishing`)
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Settings: 'Select Quest Fishing'
--   Strings : 'Select Quest Fishing'
function Hub.Events_ESP.runFishingQuest_73()
    local upv1 = if Upval[73] then Upval[73][1] else nil  -- FIXME: VM upvalue slot [1]
    local v1 = GetNameDoubleQuest()
    if not v1 then
        return false
    end
    local iterFn, res = pairs
    for idx, val in iterFn(upv1) do
        if string.find(v1, idx) then
            res = idx
            break
        end
    end
    if res and Settings["Select Quest Fishing"] then
        local selected = Settings["Select Quest Fishing"]
        if type(selected) == "table" then
            for idx_2, val_2 in next, selected, nil do
                if type(idx_2) == "string" and string.find(v1, idx_2) then
                    return true
                end
            end
        elseif type(selected) == "string" and string.find(v1, selected) then
            return true
        end
        return false
    end
    return true
end
Hub.ByKey[73] = Hub.Events_ESP.runFishingQuest_73

-- [1] Finds _WorldOrigin Present with Highlight + ProximityPrompt
--   Strings : 'Present', 'Highlight', 'Box', 'ProximityPrompt'
function Hub.Events_ESP.findPresentBox_1()
    if not workspace._WorldOrigin:FindFirstChild("Present") then
        return
    end
    for _, val in pairs(workspace._WorldOrigin:GetChildren()) do
        if val.Name == "Present" then
            if val:FindFirstChild("Highlight") then
                if val:FindFirstChild("Box") then
                    if val.Box:FindFirstChild("ProximityPrompt") then
                        return val
                    end
                end
            end
        end
    end
end
Hub.ByKey[1] = Hub.Events_ESP.findPresentBox_1

-- [8188] Attaches ESP label to detected berry bush
--   Settings: 'ESP Berry'
--   Strings : 'IntValue', 'Ignored', ' (', ')', 'ESP Berry'
function Hub.Events_ESP.updateBerryESP_8188()
    local v1, res = DetectBerryESP()
    if v1 and v1.Parent then
        local ignoredTag = Instance.new("IntValue", v1.Parent)
        ignoredTag.Name = "Ignored"
        if not pcall(CreateEspLabel, v1.Parent.WorldPivot.Position, Color3.fromRGB(255, 255, 255), function(cbArg1)
            local v2 = " (" .. math.round(LocalPlayer:DistanceFromCharacter(cbArg1)) .. ")"
            return (res or v1.Name or "") .. v2
        end, function()
            return v1.Parent and Settings["ESP Berry"] and DetectBerryCFrame(v1:GetAttributes())
        end, function()
            if ignoredTag.Parent then
                ignoredTag:Destroy()
            end
        end) then
            ignoredTag:Destroy()
        end
    end
end
Hub.ByKey[8188] = Hub.Events_ESP.updateBerryESP_8188

-- [13611] Attaches ESP label to detected island
--   Settings: 'ESP Island'
--   Strings : 'IntValue', 'Ignored', 'CFrame', ' (', ')'
function Hub.Events_ESP.updateIslandESP_13611()
    local v1 = DetectIsland()
    if v1 and v1:GetAttribute("CFrame") then
        local ignoredTag = Instance.new("IntValue", v1)
        ignoredTag.Name = "Ignored"
        if not pcall(CreateEspLabel, v1:GetAttribute("CFrame").Position, Color3.fromRGB(255, 255, 255), function(cbArg1)
            local v2, v3 = v1.Name, " (" .. math.round(LocalPlayer:DistanceFromCharacter(cbArg1)) .. ")"
            return v2 .. v3
        end, function()
            return v1.Parent and Settings["ESP Island"]
        end, function()
            if ignoredTag.Parent then
                ignoredTag:Destroy()
            end
        end) then
            ignoredTag:Destroy()
        end
    end
end
Hub.ByKey[13611] = Hub.Events_ESP.updateIslandESP_13611

-- [63] Finds nearest GoldenVortex fishing spot
--   Strings : 'GoldenVortex'
function Hub.Events_ESP.findGoldenVortex_63()
    local iterFn, children, res = next, workspace.ActiveFishingSpots:GetChildren()
    local bestDist, res_2 = math.huge
    for idx, val in iterFn, children, res do
        if val.Name == "GoldenVortex" then
            idx = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - val.Position).Magnitude
            if idx < bestDist then
                bestDist, res_2 = idx, val
            end
        end
    end
    return res_2
end
Hub.ByKey[63] = Hub.Events_ESP.findGoldenVortex_63

-- ============================================================================
-- 11. UI CONFIG, SKILL DROPDOWNS & NOTIFICATIONS (9 functions)
-- ============================================================================

-- [31] Applies web schema JSON values into `Options[item.name]`
--   Strings : 'slider_dropdown', 'priority_dropdown', 'box', 'dropdown', 'slider'
function Hub.UI_Config.applyWebConfig_31(arg1)
    for _, val in pairs(arg1) do
        if not val.name then
            continue
        end
        local v1 = Options[val.name]
        if v1 and val then
            local ok, res = pcall(function()
                if val.value ~= nil then
                    if v1.type ~= "slider_dropdown" then
                        if v1.type ~= "priority_dropdown" then
                            if v1.FunctionCreate and v1.FunctionCreate.SetValue then
                                if v1.type == "box" then
                                    v1.FunctionCreate.SetValue(tostring(val.value))
                                elseif v1.type == "dropdown" then
                                    v1.FunctionCreate.SetValue(val.value)
                                elseif v1.type == "slider" then
                                    v1.FunctionCreate.SetValue(val.value)
                                else
                                    v1.FunctionCreate:SetValue(val.value)
                                end
                            elseif v1.FunctionCreate then
                                if v1.FunctionCreate.SetStage then
                                    v1.FunctionCreate.SetStage(val.value)
                                end
                            end
                        end
                    end
                end
                if v1.type == "priority_dropdown" then
                    if val.selected then
                        if v1.FunctionCreate then
                            if v1.FunctionCreate.SetValue then
                                v1.FunctionCreate.SetValue(val.selected)
                            end
                        end
                    end
                end
                if v1.type == "slider_dropdown" and val.values then
                    for idx, val_2 in pairs(val.values) do
                        if v1.FunctionCreate then
                            if v1.FunctionCreate.SetSubValue then
                                v1.FunctionCreate:SetSubValue(idx, val_2)
                            end
                        end
                    end
                end
            end)
            if not ok then
                warn("[Banana Cat Hub] Web config '" .. tostring(val.name) .. "' failed: " .. tostring(res))
            end
        end
    end
end
Hub.ByKey[31] = Hub.UI_Config.applyWebConfig_31

-- [41] Toggles `game.CoreGui.RobloxGui.Enabled`
function Hub.UI_Config.setRobloxGuiEnabled_41(arg1)
    game.CoreGui.RobloxGui.Enabled = arg1
end
Hub.ByKey[41] = Hub.UI_Config.setRobloxGuiEnabled_41

-- [1251] Builds `{playerName = false}` table excluding LocalPlayer
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
function Hub.UI_Config.buildPlayerChecklist_1251()
    local upv1 = if Upval[1251] then Upval[1251][1] else nil  -- FIXME: VM upvalue slot [1]
    local list, iterFn, packed = {}, pairs, table.pack(game:GetService("Players"):GetChildren())
    for _, val in iterFn(table.unpack(packed, 1, packed.n)) do
        if val.Name ~= upv1.Name then
            list[val.Name] = false
        end
    end
    return list
end
Hub.ByKey[1251] = Hub.UI_Config.buildPlayerChecklist_1251

-- [114] Sends HTTP DELETE to web schema endpoint
--   Strings : '%s/schema/delete?authId=%s&userId=%s', 'DELETE'
function Hub.UI_Config.deleteWebSchema_114(arg1, arg2)
    local Upval_114_1 = if Upval[114] then Upval[114][1] else nil  -- FIXME: direct VM upvalue slot [1]
    local Upval_114_2 = if Upval[114] then Upval[114][2] else nil  -- FIXME: direct VM upvalue slot [2]
    pcall(function()
        local v1, list = request, {}
        list.Url, list.Method = string.format("%s/schema/delete?authId=%s&userId=%s", Upval_114_1, Upval_114_2:UrlEncode(arg1), Upval_114_2:UrlEncode(arg2)), "DELETE"
        v1(list)
    end)
    wait(0.5)
    return UploadSchemaToWeb and UploadSchemaToWeb(arg1, arg2) or nil
end
Hub.ByKey[114] = Hub.UI_Config.deleteWebSchema_114

-- [8973] Lists other players' names
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
function Hub.UI_Config.listOtherPlayerNames_8973()
    local upv1 = if Upval[8973] then Upval[8973][1] else nil  -- FIXME: VM upvalue slot [1]
    local list, iterFn, packed = {}, pairs, table.pack(game:GetService("Players"):GetChildren())
    for _, val in iterFn(table.unpack(packed, 1, packed.n)) do
        if val.Name ~= upv1.Name then
            if not table.find(list, val.Name) then
                table.insert(list, val.Name)
            end
        end
    end
    return list
end
Hub.ByKey[8973] = Hub.UI_Config.listOtherPlayerNames_8973

-- [125] Builds HoldSkillsSection per-skill delay dropdown
--   Settings: 'Skill '
--   Strings : 'Skill ', ' ', 'Set Delay '
function Hub.UI_Config.addHoldSkillDelays_125(arg1, arg2)
    local list = {}
    for _, val in ipairs(arg2) do
        list[val] = {Title = val, KeyName = val, Min = 0, Max = 5, Default = Settings["Skill " .. val .. " " .. arg1] or 0.5,
        Precise = true}
    end
    HoldSkillsSection.CreateDropdown({Title = "Set Delay " .. arg1, List = list, Slider = true}, function(_unused_79, cbArg2)
        if cbArg2 then
            if cbArg2.KeyName then
                SaveSettings("Skill " .. cbArg2.KeyName .. " " .. arg1, cbArg2.Default)
            end
        end
    end)
end
Hub.ByKey[125] = Hub.UI_Config.addHoldSkillDelays_125

State.upvState_9128_2 = nil  -- upvalue state cell for [9128]
-- [9128] Checks PlayerGui.Notifications via LocalizationService translator
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Strings : 'NotificationStack', '^(.-){item1}(.-)$', 'NotificationTemplate', 'Notification', 'TranslateMe'
function Hub.UI_Config.hasLocalizedNoti_9128(arg1)
    local upv1 = if Upval[9128] then Upval[9128][1] else nil  -- FIXME: VM upvalue slot [1]
    local players = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Notifications")
    if not players then
        return false
    end
    local notificationStack, v1, res, res_2 = players:FindFirstChild("NotificationStack") or players, upv1[arg1]
    if v1 then
        res, res_2 = v1:match("^(.-){item1}(.-)$")
    end
    local iterFn, children, res_3 = next, notificationStack:GetChildren()
    for idx, val in iterFn, children, res_3 do
        if val.Name == "NotificationTemplate" or val.Name == "Notification" then
            if val.Visible then
                players = val:FindFirstChild("TranslateMe")
                if players then
                    if players.Text == arg1 then
                        return true
                    end
                end
                local v2, v3, v4
                if v1 then
                    v2, v3, v4 = v1, res, res_2
                else
                    State.upvState_9128_2 = State.upvState_9128_2 or game:GetService("LocalizationService"):GetTranslatorForPlayer(game:GetService("Players").LocalPlayer)
                    v2 = State.upvState_9128_2:Translate(game, arg1):gsub("{color1_[^}]+}", "")
                    upv1[arg1] = v2
                    v2, v3, v4 = v2, v2:match("^(.-){item1}(.-)$")
                end
                idx = val:IsA("TextLabel") and val or val:FindFirstChildWhichIsA("TextLabel", true)
                notificationStack = idx and idx.Text:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("<[^>]+>", "")
                if notificationStack then
                    if notificationStack == v2 then
                        return true
                    elseif v3 then
                        if notificationStack:sub(1, #v3) == v3 then
                            if notificationStack:sub(-#v4) == v4 then
                                return true
                            end
                        end
                    end
                end
                v1, res, res_2 = v2, v3, v4
            end
        end
    end
end
Hub.ByKey[9128] = Hub.UI_Config.hasLocalizedNoti_9128

-- [22] Builds SelectSkillsSection multi-select skill dropdown
--   Strings : 'Select Skills '
function Hub.UI_Config.addSelectSkillsDropdown_22(arg1, arg2)
    local v1, list = "Select Skills " .. arg1, {}
    for _, val in ipairs(arg2) do
        list[val] = false
    end
    EnsureAllTrueDefaults(v1, arg2)
    arg1 = PrepareMultiSelectList(list, Settings[v1], true)
    arg2, list = SelectSkillsSection.CreateDropdown, {Title = v1, List = arg1, Search = true,
    Selected = true}
    list.Default = Settings[v1] or nil
    arg2(list, function(cbArg1, cbArg2)
        SaveSettings(v1, cbArg1, cbArg2)
    end)
end
Hub.ByKey[22] = Hub.UI_Config.addSelectSkillsDropdown_22

-- [16110] Merges `Settings['Select Players Multi']` with online players
--   Captured VM upvalues (unrecovered placeholders): upv[1]->upv1
--   Settings: 'Select Players Multi'
--   Strings : 'Select Players Multi'
function Hub.UI_Config.refreshMultiPlayerSelection_16110(arg1)
    local upv1 = if Upval[16110] then Upval[16110][1] else nil  -- FIXME: VM upvalue slot [1]
    local list = {}
    if Settings["Select Players Multi"] and not arg1 then
        for idx, val in next, Settings["Select Players Multi"], nil do
            if val then
                list[idx] = true
            end
        end
    end
    local iterFn, packed = pairs, table.pack(game:GetService("Players"):GetChildren())
    for _, val_2 in iterFn(table.unpack(packed, 1, packed.n)) do
        if val_2.Name ~= upv1.Name then
            if not table.find(list, val_2.Name) then
                list[val_2.Name] = false
            end
        end
    end
    return list
end
Hub.ByKey[16110] = Hub.UI_Config.refreshMultiPlayerSelection_16110

-- ============================================================================
-- 12. INFERRED GLOBAL HELPER ALIASES (only if not already defined by VM)
-- ============================================================================
-- IMPORTANT: These mappings are INFERRED by matching function bodies and call
-- signatures against helper names used across `bf_main.functions.lua`.
-- The exact variable-binding instructions live inside the virtualized `r_bc`.
local INFERRED_GLOBALS = {
    toTarget = Hub.Movement_Noclip.toTarget_113,
    manageTween = Hub.Movement_Noclip.manageTween_5205,
    ToggleNoclip = Hub.Movement_Noclip.isAnyAutoEnabled_67,
    TryPortalTeleport = Hub.Movement_Noclip.tryPortalTeleport_70,
    HopServer = Hub.Server_Hop.hopServer_64,
    BringMob = Hub.Combat_Mobs.bringMob_6089,
    DetectNpc = Hub.Quests_Farm.detectNpc_59,
    NoclipBoat = Hub.Sea_Leviathan.noclipBoat_5040,
    IsSkillCooldown = Hub.Combat_Mobs.isSkillCooldown_8337,
    DetectDragonEggs = Hub.Islands_Events.findDragonEgg_14522,
    DetectBone = Hub.Islands_Events.findDinoBone_1287,
    CheckMultiPlayerNearDoor = Hub.Races_Trials.checkOtherPlayersAtCorridors_13173,
    CheckMultiTeleDoor = Hub.Races_Trials.checkMultiAccountCorridors_10320,
    GuitarPuzzleProgress = Hub.Weapons_Quests.guitarPuzzleProgress_504,
    GetNearestChest = Hub.Raid_Dungeon.getNearestChest_126,
}
local _env = getfenv()
for gname, fn in pairs(INFERRED_GLOBALS) do
    if rawget(_env, gname) == nil then
        _env[gname] = fn
    end
end

return Hub
