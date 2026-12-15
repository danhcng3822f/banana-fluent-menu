--[[
  Banana Cat Hub (Blox Fruits) — Extracted De-Lifted Luau Functions
  Source        : bf_main.lua (2,450,515 bytes, SHA256=cc216863c50a5606...)
  Stage-2 K_vm  : 505,492 bytes (SHA256=060a51855e7040b2...), 407 entries
  Extracted     : 132 Blox Fruits Luau functions (curried closure factories lifted by Luraph)
  Notes         :
    * Valid Luau syntax preserved (`+=`, `if ... then ... else ...` expressions, `continue`).
    * Decimal UTF-8 string escapes (Vietnamese/English UI labels) decoded cleanly.
    * Unshadowed `_[127]` / `_:_h(t)` resolved to `table.pack` / `table.unpack(t, 1, t.n)`.
    * Remaining `m[6][m[5] ]` / `u[6][u[5] ]` expressions read/write Luraph VM upvalue cells.

  INDEX OF EXTRACTED FUNCTIONS:
      1. [1287]   [  49 toks] General Helper
      2. [8062]   [ 350 toks] General Helper | Calls=SafeLoad, require, getnilinstances
      3. [5468]   [ 409 toks] Mirage Island / Blue Gear | Calls=getHighestPoint, DetectNpc, toTarget, getBlueGear
      4. [8853]   [ 188 toks] ESP / Visuals | Settings='ESP Player'
      5. [7814]   [ 359 toks] Weapon Upgrade | Settings='Auto Upgrade Race V2-V3'; Remotes='BuyBoat'
      6. [12733]  [ 363 toks] Horned Man / Rainbow Haki | Settings='Select Weapon', 'Auto Get Rainbow Haki'; Remotes='HornedMan'
      7. [1719]   [2761 toks] Draco Race / Dojo | Settings='Auto Finish Train Quest', 'Auto Finish Train Draco Quest', 'Select Weapon', 'Auto Quest Dojo Trainer'; Remotes='BuyBoat', 'EliteHunter'
      8. [291]    [1473 toks] Weapon Upgrade | Settings='Select Weapon', 'Auto Upgrade Sword Inventory', 'Auto Upgrade Gun Inventory'; Remotes='LoadItem'
      9. [5120]   [ 234 toks] Draco Race / Dojo
     10. [11946]  [1064 toks] General Helper | Settings='Select Weapon', 'Auto Quest Dragon Hunter'
     11. [4256]   [1415 toks] ESP / Visuals | Settings='Select Weapon', 'Auto Saber'; Remotes='ProQuestProgress'
     12. [7910]   [ 755 toks] General Helper | Settings='Account Pick Slot Raid', 'Account Buy Chip', 'Select Weapon', 'Select Raid', 'Get Fruit In Inventory Low Beli'; Remotes='LoadFruit', 'RaidsNpc'
     13. [75]     [ 110 toks] General Helper
     14. [46]     [ 314 toks] Kitsune Island / Azure Ember | Calls=tick, NameWeapon
     15. [14811]  [1386 toks] ESP / Visuals | Settings='Select Weapon', 'Auto UP Observation V2'; Remotes='CitizenQuestProgress', 'KenTalk', 'KenTalk2'
     16. [1751]   [ 180 toks] Leviathan / Sea Event | Settings='Select Owner Boat Find Leviathan'
     17. [69]     [ 111 toks] General Helper
     18. [67]     [ 601 toks] Weapon Upgrade | Settings='Start Farm', 'Auto Present Event', 'Auto Celestial Soldier', 'Auto Rip Commander', 'Auto Event Halloween', 'Auto Farm Pumpkins'
     19. [73]     [ 142 toks] Fishing Event | Settings='Select Quest Fishing'
     20. [6089]   [ 503 toks] Mob Bring / Farm | Settings='Bring Mob'
     21. [504]    [1051 toks] Server Hop | Settings='Select Weapon'; Remotes='GuitarPuzzleProgress', 'gravestoneEvent'
     22. [28]     [  83 toks] General Helper
     23. [31]     [ 339 toks] General Helper | Calls=warn
     24. [41]     [  34 toks] General Helper
     25. [83]     [ 136 toks] Race V3/V4 Awakening
     26. [1]      [  99 toks] General Helper
     27. [5498]   [ 213 toks] General Helper | Calls=GetHightFloor, IsMobAlive, IsPointInsideModel
     28. [2894]   [  87 toks] General Helper
     29. [490]    [ 782 toks] Cursed Dual Katana (CDK) | Settings='Select Weapon', 'Auto CDK', 'Select Method Hop CDK1'
     30. [13711]  [ 204 toks] General Helper
     31. [1251]   [ 101 toks] General Helper
     32. [14484]  [  67 toks] General Helper | Calls=CheckInRaid
     33. [184]    [ 687 toks] Kitsune Island / Azure Ember | Settings='Use Click M1 Fruit For Sea Event'
     34. [7187]   [ 158 toks] General Helper
     35. [8968]   [ 100 toks] General Helper
     36. [5010]   [ 270 toks] General Helper | Calls=IsMobAlive, isnetworkowner2, sizepart
     37. [56]     [ 424 toks] General Helper | Remotes='StartQuest'
     38. [42]     [ 199 toks] General Helper | Remotes='StartQuest'
     39. [15212]  [ 582 toks] Chest Collector | Settings='Value Collect Chest to Hop', 'Attack Darkbeard', 'Summon Darkbeard', 'Tween Safe if have Items', 'Auto Chest Hop', 'Use Method Teleport'
     40. [114]    [ 105 toks] Remote Config / Schema API | Calls=UploadSchemaToWeb
     41. [654]    [ 329 toks] Kitsune Island / Azure Ember | Settings='ESP Fruit'
     42. [4228]   [ 113 toks] General Helper | Calls=toTarget
     43. [3596]   [ 433 toks] Leviathan / Sea Event | Calls=checkboatBeastHunter, NoclipBoat, toTarget
     44. [11933]  [1128 toks] Leviathan / Sea Event | Settings='Auto Destroy IDK', 'Webhook Find Leviathan', 'Auto Buy Boat Beast Hunter', 'Will Back When over 10km', 'Auto Find Leviathan'; Remotes='BuyBoat'
     45. [10573]  [ 720 toks] Prehistoric Island / Dragon Event | Settings='Will Back When over 10km', 'Auto Find Prehistoric Island', 'Webhook Find Prehistoric Island'; Remotes='BuyBoat'
     46. [8973]   [ 128 toks] General Helper
     47. [125]    [ 147 toks] General Helper | Settings='Skill '
     48. [59]     [ 282 toks] General Helper
     49. [15045]  [ 500 toks] General Helper | Settings='Select Mob', 'Select Weapon', 'Kill Mob'
     50. [8188]   [ 169 toks] ESP / Visuals | Settings='ESP Berry'
     51. [7725]   [1865 toks] Weapon Upgrade | Settings='Select Weapon', 'Auto Upgrade Race V2-V3'; Remotes='Alchemist', 'Wenlocktoad', 'LoadFruit', 'EnablePvp'
     52. [109]    [ 121 toks] General Helper
     53. [6488]   [1097 toks] Kitsune Island / Azure Ember | Settings='Use Click M1 Fruit For Sea Event', 'Use Dragonstorm For Sea Event', 'Use Click M1 Skull Guitar For Sea Event', 'Auto Change Dragonstorm With Skull Guitar', 'Auto Destroy IDK', 'Webhook Destroy IDK'
     54. [1206]   [  83 toks] Kitsune Island / Azure Ember | Settings='Values Azure Ember'
     55. [57]     [ 738 toks] Cyborg / Law Raid | Settings='Bring Mob', 'Bring Mob Count'
     56. [14597]  [ 369 toks] Tushita / CDK | Settings='Select Weapon', 'Auto Tushita'; Remotes='TushitaProgress'
     57. [889]    [ 180 toks] Race V4 Trial
     58. [18]     [ 126 toks] Chest Collector
     59. [10080]  [ 258 toks] Quest / Mob Spawns Init
     60. [55]     [ 213 toks] General Helper | Calls=DetectPartSpawnMob, DetectNameTablePart, toTarget, DetectMob
     61. [10320]  [ 131 toks] General Helper | Calls=CheckMultiAccount
     62. [3407]   [ 179 toks] Sea Event / Boat | Settings='Auto Sea Event'
     63. [10961]  [3417 toks] Prehistoric Island / Dragon Event | Settings='Webhook Find Prehistoric Island', 'Ignore Collect Bone', 'Fully Event Prehistoric Island', 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano'; Remotes='BuyBoat'
     64. [11038]  [  52 toks] Boat / Sea Navigation | Settings='Value Speed Boat'
     65. [91]     [ 896 toks] Bartilo Quest | Settings='Select Weapon'; Remotes='TalkTrevor', 'ZQuestProgress', 'TravelZou', 'BartiloQuestProgress', 'LoadFruit'
     66. [11814]  [1564 toks] General Helper | Settings='Auto Crafting Volcanic Magnet', 'Select Weapon', 'Auto Quest Dragon Hunter'
     67. [15107]  [ 346 toks] Weapon Upgrade | Settings='Auto Upgrade Race V2-V3'
     68. [3312]   [  60 toks] General Helper | Settings='Select Player PVP'
     69. [9415]   [ 215 toks] General Helper | Calls=GetHightFloor, IsMobAlive, IsPointInsideModel
     70. [13384]  [1166 toks] Prehistoric Island / Dragon Event | Settings='Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano', 'Time Delay Kill', 'Auto Event Prehistoric Island', 'Fix Volcano Safe'
     71. [64]     [ 523 toks] Teleport / Travel | Remotes='teleport'
     72. [108]    [ 854 toks] Bartilo Quest | Settings='Select Weapon'; Remotes='BartiloQuestProgress'
     73. [13611]  [ 167 toks] ESP / Visuals | Settings='ESP Island'
     74. [7988]   [4314 toks] Prehistoric Island / Dragon Event | Settings='Auto Turn On V4', 'Auto Choose Gears', 'Webhook Find Prehistoric Island', 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano'; Remotes='BuyBoat'
     75. [5588]   [ 256 toks] General Helper | Remotes='getInventoryWeapons'
     76. [4329]   [ 122 toks] General Helper
     77. [9128]   [ 403 toks] General Helper
     78. [3794]   [ 897 toks] Dark Dagger / rip_indra | Settings='Select Weapon', 'Auto Yoru Mini', 'Value Collect Chest to Hop', 'Auto Yoru Mini (Hop Server)'; Remotes='AbandonQuest', 'EliteHunter'
     79. [11583]  [ 205 toks] Server Hop | Settings='Kill All Boss', 'Select Boss', 'Select Weapon', 'Kill Boss', 'Hop Server Find Boss'
     80. [6844]   [ 362 toks] Skill Cooldown | Settings='Select Card Priority'
     81. [12523]  [ 165 toks] General Helper | Calls=tick
     82. [6511]   [ 132 toks] Race V4 Trial | Calls=IsMobAlive
     83. [90]     [3117 toks] General Helper | Settings='FastTween (risk)'
     84. [5205]   [1607 toks] General Helper | Calls=BoatTweenSpeed, ToggleNoclip, print, tick
     85. [96]     [ 171 toks] General Helper
     86. [113]    [3107 toks] Teleport / Travel | Settings='Teleport Y', '% Health Player', 'Use Home Teleport', 'Distance Teleport Y'; Remotes='RaceV4Progress', 'TeleportToSpawn', 'InitiateTeleportToTemple', 'InitiateTeleportToInterior', 'Leave'
     87. [6665]   [ 156 toks] General Helper
     88. [39]     [ 214 toks] General Helper
     89. [12362]  [ 221 toks] General Helper | Settings='Speed Boat Auto Drive'
     90. [11350]  [1640 toks] Cyborg / Law Raid | Settings='Auto Finish Train Quest', 'Stack Train With Trial Race', 'Hop Server [Trial Or Pull Lever]', 'Select Weapon', 'Multi Trial', 'Auto Turn On V3 Near Door'
     91. [66]     [ 113 toks] General Helper
     92. [22]     [ 134 toks] General Helper | Calls=EnsureAllTrueDefaults, PrepareMultiSelectList, SaveSettings
     93. [70]     [ 376 toks] General Helper | Calls=tick, getconnections
     94. [11019]  [ 601 toks] Mirage Island / Full Moon | Settings='Hop Server [Trial Or Pull Lever]'; Remotes='CheckTempleDoor', 'RaceV4Progress'
     95. [11259]  [ 136 toks] General Helper
     96. [15229]  [ 153 toks] General Helper
     97. [11803]  [ 497 toks] General Helper | Settings='Select Weapon', 'Auto Yama'; Remotes='EliteHunter', 'AbandonQuest'
     98. [8098]   [ 294 toks] General Helper | Calls=GetWeaponRarity
     99. [1407]   [ 370 toks] General Helper | Calls=CheckItemInventory, CheckCountItem
    100. [1726]   [ 131 toks] General Helper | Calls=getnilinstances
    101. [12802]  [ 138 toks] Race V4 Trial | Calls=IsMobAlive
    102. [2354]   [ 386 toks] General Helper
    103. [5879]   [1457 toks] Soul Guitar Puzzle | Settings='Select Weapon', 'Auto Soul Guitar'; Remotes='soulGuitarBuy', 'TravelZou', 'TravelDressrosa'
    104. [76]     [  73 toks] General Helper | Remotes='GetFruits'
    105. [104]    [  98 toks] General Helper
    106. [11495]  [1110 toks] Cyborg / Law Raid | Settings='Auto Get Fully Cyborg', 'Auto Get Cyborg Hop Collect Chest', 'Auto Get Cyborg', 'Select Weapon'; Remotes='CyborgTrainer'
    107. [63]     [ 114 toks] General Helper
    108. [5218]   [1021 toks] Sea Event / Boat | Settings='Auto Sea Event With Friend', 'Auto Sea Event', 'Select Friend', 'Reset Character Buy Boat', 'Select Boat', 'Tween Until Have Sea Event'; Remotes='BuyBoat'
    109. [2049]   [ 131 toks] Berry Collector
    110. [577]    [1113 toks] Cursed Dual Katana (CDK) | Settings='Select Weapon', 'Auto CDK'
    111. [8337]   [  95 toks] Skill Cooldown
    112. [16]     [ 179 toks] General Helper | Calls=require
    113. [14522]  [  96 toks] General Helper
    114. [601]    [1176 toks] Kitsune Island / Azure Ember | Settings='Use Click M1 Fruit For Sea Event', 'Use Dragonstorm For Sea Event', 'Use Click M1 Skull Guitar For Sea Event', 'Auto Change Dragonstorm When Kill Boat', 'Auto Change Dragonstorm With Skull Guitar', 'Auto Sea Event'
    115. [16110]  [ 161 toks] General Helper | Settings='Select Players Multi'
    116. [7457]   [ 214 toks] General Helper | Settings='Speed Boat Auto Drive'
    117. [15793]  [  91 toks] Mirage Island / Gear
    118. [116]    [ 163 toks] General Helper | Calls=ToggleNoclip
    119. [16154]  [ 947 toks] Ghoul / Race | Settings='Select Weapon', 'Auto Get Ghoul', 'Hop Server Get Ghoul'; Remotes='Ectoplasm'
    120. [13173]  [ 143 toks] General Helper | Calls=GetOtherPlayerRaces, DetectNameAbility
    121. [12460]  [1248 toks] Cursed Dual Katana (CDK) | Settings='Select Weapon', 'Auto CDK'; Remotes='LoadItem', 'CDKQuest', 'Bones'
    122. [53]     [ 577 toks] General Helper | Calls=NameWeapon, require, getupvalues, setthreadidentity
    123. [484]    [ 105 toks] General Helper
    124. [47]     [ 283 toks] General Helper
    125. [68]     [  63 toks] General Helper
    126. [12639]  [  76 toks] Race V4 Trial
    127. [37]     [ 205 toks] Server Hop | Settings='Time Hop Server'
    128. [4581]   [1331 toks] Weapon Upgrade | Settings='Select Weapon', 'Auto Upgrade Race V2-V3 Draco'; Remotes='BuyBoat'
    129. [5040]   [ 153 toks] General Helper | Calls=print
    130. [7667]   [ 510 toks] Kitsune Island / Azure Ember | Settings='Hop Server Kitsune Island', 'Select Boat'; Remotes='BuyBoat'
    131. [94]     [ 120 toks] Teleport / Travel | Calls=tryTeleport
    132. [126]    [ 138 toks] Chest Collector
--]]

return {
-- [1/132] [1287] | General Helper | 49 tokens
--   Strings : 'DinoBone'
    [1287] = function(_, _, _)
        return function(_)
            return function()
                for _, _ in game.workspace:GetChildren() do
                    if _.Name == "DinoBone" then
                        return _
                    end
                end
            end
        end
    end,

-- [2/132] [8062] | General Helper | 350 tokens
--   Strings : 'Quests', 'Part', 'Boss', 'Lv.', ' %pLv. %d+%p'
    [8062] = function(_, _)
        return function(_, _, _)
            return function()
                local _, m, u, B, y = {}, {}, next, SafeLoad("Quests", {}, function()
                    return require(game:GetService("ReplicatedStorage").Quests)
                end)
                for J, J in u, B, y do
                    for u, u in next, J, nil do
                        for B, y in next, u.Task, nil do
                            if y > 1 then
                                table.insert(m, B)
                            end
                        end
                    end
                end
                if game:GetService("Workspace")._WorldOrigin.EnemySpawns:FindFirstChildWhichIsA("Part") then
                    for u, u in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
                        if not (string.find(u.Name, "Boss")) then
                            if _[u.Name] == nil then
                                _[u.Name] = false
                            end
                        end
                    end
                    if string.find(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()[1].Name, "Lv.") then
                        for u, u in pairs(getnilinstances()) do
                            if table.find(m, tostring(u.Name:gsub(" %pLv. %d+%p", ""))) then
                                if _[u.Name] == nil then
                                    _[u.Name] = false
                                end
                            end
                        end
                    else
                        for u, u in pairs(getnilinstances()) do
                            if table.find(m, u.Name) then
                                if _[u.Name] == nil then
                                    _[u.Name] = false
                                end
                            end
                        end
                    end
                end
                return _
            end
        end
    end,

-- [3/132] [5468] | Mirage Island / Blue Gear | 409 tokens
--   Strings : 'Advanced Fruit Dealer', 'Agility', 'LockFirstPerson', 'Classic', 'Lighting'
    [5468] = function(_, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                if not (getHighestPoint()) then
                    local _ = DetectNpc("Advanced Fruit Dealer")
                    if _ then
                        toTarget(_.HumanoidRootPart.CFrame)
                        return
                    end
                end
                local _ = getBlueGear()
                if _ then
                else
                    task.wait(0.3)
                    _ = getBlueGear()
                end
                if _ and _.Transparency ~= 1 then
                    if game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility"):Destroy()
                    end
                    toTarget(_.CFrame)
                elseif _ and _.Transparency == 1 then
                    if getHighestPoint() and (getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position - m.Character.HumanoidRootPart.Position).Magnitude > 10 then
                        toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
                    else
                        game.Players.LocalPlayer.CameraMode = "LockFirstPerson"
                        game.Players.LocalPlayer.CameraMode = "Classic"
                        local _ = tick()
                        repeat
                            wait()
                            game:GetService("Workspace").CurrentCamera.CFrame = CFrame.new(game:GetService("Workspace").CurrentCamera.CFrame.Position, game:GetService("Lighting"):GetMoonDirection() + game:GetService("Workspace").CurrentCamera.CFrame.Position)
                        until tick() - _ >= 3
                        game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
                        task.wait(0.5)
                        if not (CheckAbility()) then
                            if not (game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility")) then
                                _ = game:GetService("ReplicatedStorage").FX.Agility:Clone()
                                _.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
                                _.Enabled = false
                            end
                        end
                        task.wait(1.5)
                    end
                end
            end
        end
    end,

-- [4/132] [8853] | ESP / Visuals | 188 tokens
--   Settings: 'ESP Player'
--   Strings : 'IntValue', 'Ignored', ' (', ')\\n', ' / '
    [8853] = function(_, _, _, _)
        return function(_, m, m, m)
            return function()
                local m = DetectPlayerESP()
                if m then
                    local u = Instance.new("IntValue", m)
                    u.Name = "Ignored"
                    if not (pcall(CreateEspLabel, m.HumanoidRootPart, Color3.fromRGB(255, 255, 255), function(B)
                        local y, J = m.Name, " (" .. math.round(_[1]:DistanceFromCharacter(B)) .. ")\n" .. math.round(m.Humanoid.Health) .. " / " .. math.round(m.Humanoid.MaxHealth)
                        return y .. J
                    end, function()
                        return m.Parent and Settings["ESP Player"]
                    end, function()
                        if u.Parent then
                            u:Destroy()
                        end
                    end)) then
                        u:Destroy()
                    end
                end
            end
        end
    end,

-- [5/132] [7814] | Weapon Upgrade | 359 tokens
--   Settings: 'Auto Upgrade Race V2-V3'
--   Remotes : 'BuyBoat'
--   Strings : 'HumanoidRootPart', 'Auto Upgrade Race V2-V3', 'BuyBoat', 'PirateBrigade'
    [7814] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                if not (RaceIgnoreShip()) then
                    RaceShipHome = nil
                end
                local _ = RaceIgnoreShip() and DetectRaceShip()
                if _ then
                    if RaceAvoidShip(_) then
                        return
                    end
                elseif RaceShipHome then
                    if RaceAvoidShip(_) then
                        return
                    end
                end
                _ = DetectRaceThreat()
                if _ then
                    RaceFightThreat(_)
                    return
                end
                local u, B = DetectSeabeast(), checkboat()
                if u then
                    repeat
                        task.wait()
                        TeleportSeaEvents(u)
                        _ = u:FindFirstChild("HumanoidRootPart")
                        getgenv().AimPos = CFrame.new(_.Position.X, 40, _.Position.Z)
                        if m:DistanceFromCharacter(_.Position) < 400 then
                            AutoAllSkill()
                        end
                    until (if u then not u.Parent else not u) or u.Health.Value <= 0 or not Settings["Auto Upgrade Race V2-V3"] or DetectRaceThreat() or RaceIgnoreShip() and DetectRaceShip()
                elseif B then
                    local _ = CFrame.new(753.0653686523438, B.WorldPivot.Y, 6994.5146484375)
                    if (B.VehicleSeat.Position - _.Position).Magnitude > 50 then
                        B.VehicleSeat.CFrame = _
                    elseif not (m.Character.Humanoid.Sit) then
                        toTarget(B.VehicleSeat.CFrame)
                    end
                else
                    local _ = CFrame.new(-11.94833755493164, 10.293913841247559, 2957.010498046875)
                    if (_.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                        toTarget(_)
                    else
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                    end
                end
            end
        end
    end,

-- [6/132] [12733] | Horned Man / Rainbow Haki | 363 tokens
--   Settings: 'Select Weapon', 'Auto Get Rainbow Haki'
--   Remotes : 'HornedMan'
--   Strings : 'HornedMan', 'Banana Cat Hub', 'Done Get Rainbow Haki', 'Horned Man', 'Bet'
    [12733] = function(_, _, _, _)
        return function(_, _, m, m, m)
            local m = _[1]
            local u = _[2]
            return function()
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan") == 1 then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Get Rainbow Haki", ShowTime = 5})
                    wait(5)
                    return
                end
                local _ = workspace.NPCs:FindFirstChild("Horned Man") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Horned Man") or NPCManager.getNPCsByName("Horned Man")[1]._modelState._instance
                if DetectQuestRainBowHaki() then
                    if u:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                        toTarget(_.HumanoidRootPart.CFrame)
                    else
                        wait(2)
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
                    end
                else
                    local _ = CheckNameBoss(DetectQuestRainBowHaki(true))
                    if _ then
                        while true do
                            task.wait()
                            sizepart(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            ClickM1(_)
                            UsedualFlock()
                            local u = IsMobAlive(_)
                            if if u then not Settings["Auto Get Rainbow Haki"] else not u then
                                break
                            end
                        end
                    else
                        m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5})
                        wait(5)
                    end
                end
            end
        end
    end,

-- [7/132] [1719] | Draco Race / Dojo | 2761 tokens
--   Settings: 'Auto Finish Train Quest', 'Auto Finish Train Draco Quest', 'Select Weapon', 'Auto Quest Dojo Trainer'
--   Remotes : 'BuyBoat', 'EliteHunter'
--   Strings : 'White', 'QuestDojo', 'Instance', 'Auto Finish Train Quest', 'Auto Finish Train Draco Quest'
    [1719] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            return function()
                local _, O = QuestDojoTrainer(), CFrame.new(5868.453125, 1207.7784423828125, 870.819580078125) * CFrame.new(0, 4, -2)
                if getgenv().QuestTrainer then
                    if getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob < 20 then
                        SaveSettings("QuestDojo", true)
                        local F = B()
                        local B = GetNameDoubleQuest() or typeof(F) == "Instance" and F.Text or ""
                        if F then
                            local F = DetectMob(B)
                            if F then
                                while true do
                                    task.wait()
                                    sizepart(F)
                                    BringMob(F)
                                    UsedualFlock()
                                    ClickM1(F)
                                    if game:GetService("Players").LocalPlayer.PlayerGui.TransformationHUD.ImageLabel.Visible and (Settings["Auto Finish Train Quest"] or Settings["Auto Finish Train Draco Quest"]) then
                                        toTarget(CFrame.new(F.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    elseif Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(F.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit, 0))
                                    else
                                        toTarget(CFrame.new(F.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    local t = IsMobAlive(F)
                                    if if t then not Settings["Auto Quest Dojo Trainer"] else not t then
                                        break
                                    end
                                end
                                if getgenv().QuestTrainer then
                                    if getgenv().QuestTrainer.CountKillMob then
                                        getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                                    end
                                end
                            else
                                local F = DetectPartSpawnMob(B, true)
                                if F then
                                    Instance.new("IntValue", F).Name = "Ignored"
                                    while true do
                                        task.wait()
                                        toTarget(F.CFrame * CFrame.new(0, 60, 0))
                                        local t, V = F.Position, m.Character.HumanoidRootPart
                                        if (t - V.Position).Magnitude <= 100 or DetectMob(B) or not Settings["Auto Quest Dojo Trainer"] then
                                            break
                                        end
                                    end
                                    wait(1)
                                else
                                    DeleteIgnoredMobSpawn()
                                end
                            end
                        else
                            TakeQuestLevel()
                        end
                    elseif getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob >= 20 then
                        SaveSettings("QuestDojo", false)
                        getgenv().QuestTrainer = nil
                    elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob < 5 then
                        SaveSettings("QuestDojo", true)
                        local B, F = DetectQuestSeaDragon(), checkboat()
                        if B then
                            repeat
                                task.wait()
                                TeleportSeaEvents(B)
                                local t = B:FindFirstChild("HumanoidRootPart") or B:FindFirstChild("Engine")
                                getgenv().AimPos = CFrame.new(t.Position.X, 40, t.Position.Z)
                                if B:FindFirstChildWhichIsA("Humanoid") then
                                    UsedualFlock()
                                    ClickM1(B, true)
                                elseif m:DistanceFromCharacter(t.Position) < 400 then
                                    AutoAllSkill()
                                end
                            until (if B then not B.Parent else not B) or B:FindFirstChildWhichIsA("Humanoid") and B.Humanoid.Health <= 0 or B:FindFirstChild("Health") and B.Health.Value <= 0 or not Settings["Auto Quest Dojo Trainer"]
                            if getgenv().QuestTrainer then
                                if getgenv().QuestTrainer.CountKillMob then
                                    getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                                end
                            end
                        elseif not F then
                            local B = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                            if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                toTarget(B)
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                            end
                        else
                            task.spawn(function()
                                NoclipBoat(F)
                            end)
                            local B = DecectPartRoughSea()
                            if B then
                                wait(1)
                                y[6][y[5]] = if y[6][y[5]] == 0 then 7000 else 0
                                Instance.new("IntValue", B).Name = "Ignored"
                                wait(0.5)
                            end
                            getgenv().RoughSea = y[6][y[5]]
                            B = CFrame.new(-32975.9921875, F.WorldPivot.Y, 25963.7109375) * CFrame.new(0, F.WorldPivot.Y, 0 + RoughSea)
                            if m.Character.Humanoid.Sit then
                                manageTween(F.VehicleSeat, B, 150, "TweenBoat")
                            else
                                toTarget(F.VehicleSeat.CFrame)
                            end
                        end
                    elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob >= 5 then
                        SaveSettings("QuestDojo", false)
                        getgenv().QuestTrainer = nil
                    elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob < 3 then
                        SaveSettings("QuestDojo", true)
                        local B = DetectEliteHunter()
                        if B then
                            StackFarm = false
                            if os.time() - (EliteQuestAt or 0) > 180 then
                                EliteQuestAt = os.time()
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                            end
                            while true do
                                task.wait()
                                sizepart(B)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                ClickM1(B)
                                UsedualFlock()
                                local F = IsMobAlive(B)
                                if if F then not Settings["Auto Quest Dojo Trainer"] else not F then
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
                            local B = tick()
                            while true do
                                wait()
                                local F, t = tick() - B, getgenv
                                if F >= t().QuestTrainer.Progress or not game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible or not Settings["Auto Quest Dojo Trainer"] then
                                    break
                                end
                            end
                            getgenv().QuestTrainer = nil
                            SaveSettings("QuestDojo", false)
                        else
                            local B = checkboat()
                            if not B then
                                local F = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                                if (F.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                    toTarget(F)
                                else
                                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                                end
                            else
                                task.spawn(function()
                                    NoclipBoat(B)
                                end)
                                local F = DecectPartRoughSea()
                                if F then
                                    wait(1)
                                    y[6][y[5]] = if y[6][y[5]] == 0 then 7000 else 0
                                    Instance.new("IntValue", F).Name = "Ignored"
                                    wait(0.5)
                                end
                                getgenv().RoughSea = y[6][y[5]]
                                F = CFrame.new(-32975.9921875, B.WorldPivot.Y, 25963.7109375) * CFrame.new(0, B.WorldPivot.Y, 0 + RoughSea)
                                if m.Character.Humanoid.Sit then
                                    manageTween(B.VehicleSeat, F, 150, "TweenBoat")
                                else
                                    toTarget(B.VehicleSeat.CFrame)
                                end
                            end
                        end
                    elseif getgenv().QuestTrainer.BeltName == "Red" and getgenv().QuestTrainer.CountKillMob == 0 then
                        SaveSettings("QuestDojo", true)
                        local B = workspace:FindFirstChild("SeaBeasts")
                        local F
                        for t, t in ipairs(B and B:GetChildren() or {}) do
                            if t.Name == "SeaBeast1" then
                                if IsMobAlive(t) then
                                    F = t
                                    break
                                end
                            end
                        end
                        local t, V = CheckNameBoss("Terrorshark"), checkboat()
                        B = not t
                        local a = if t then B else F and m:DistanceFromCharacter(F.HumanoidRootPart.Position) < 2000 and F or DetectSeaEvents(true)
                        if t then
                            J.AvoidThreat = nil
                            J.AvoidTarget = nil
                        elseif a and V and J.AvoidThreat ~= a then
                            local F = a:FindFirstChild("HumanoidRootPart") or a:FindFirstChild("Engine")
                            if F then
                                local P = Vector3.new(V.VehicleSeat.Position.X - F.Position.X, 0, V.VehicleSeat.Position.Z - F.Position.Z)
                                J.AvoidTarget = CFrame.new(V.VehicleSeat.Position + (P.Magnitude > 1 and P.Unit or Vector3.new(1, 0, 0)) * 2500)
                                J.AvoidThreat = a
                            end
                        elseif J.AvoidThreat then
                            local F = J.AvoidThreat.Parent
                            local P = if F then J.AvoidThreat:FindFirstChild("Health") and J.AvoidThreat.Health.Value <= 0 else not F
                            if P then
                                J.AvoidThreat = nil
                                J.AvoidTarget = nil
                            elseif J.AvoidThreat:FindFirstChildWhichIsA("Humanoid") then
                                if J.AvoidThreat:FindFirstChildWhichIsA("Humanoid").Health <= 0 then
                                    J.AvoidThreat = nil
                                    J.AvoidTarget = nil
                                end
                            end
                        end
                        if t then
                            repeat
                                task.wait()
                                TeleportSeaEvents(t)
                                a = t:FindFirstChild("HumanoidRootPart")
                                getgenv().AimPos = CFrame.new(a.Position.X, 40, a.Position.Z)
                                if t:FindFirstChildWhichIsA("Humanoid") then
                                    UsedualFlock()
                                    ClickM1(t, true)
                                elseif m:DistanceFromCharacter(a.Position) < 400 then
                                    AutoAllSkill()
                                end
                            until (if t then not t.Parent else B) or t.Humanoid.Health <= 0 or not Settings["Auto Quest Dojo Trainer"]
                            getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
                        elseif V then
                            local B = J.AvoidTarget
                            local F = if B then not B else DecectPartRoughSea()
                            if F then
                                wait(1)
                                y[6][y[5]] = if y[6][y[5]] == 0 then 7000 else 0
                                Instance.new("IntValue", F).Name = "Ignored"
                                wait(0.5)
                            end
                            getgenv().RoughSea = y[6][y[5]]
                            F = J.AvoidTarget or CFrame.new(-32975.9921875, V.WorldPivot.Y, 25963.7109375) * CFrame.new(0, V.WorldPivot.Y, 0 + RoughSea)
                            if m.Character.Humanoid.Sit then
                                manageTween(V.VehicleSeat, F, 150, "TweenBoat")
                            else
                                toTarget(V.VehicleSeat.CFrame)
                            end
                        else
                            local B = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                            if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                toTarget(B)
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
                elseif m:DistanceFromCharacter(O.Position) > 8 then
                    toTarget(O)
                elseif _ then
                    if _.Quest.Progress >= _.Quest.Goal then
                        game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/InteractDragonQuest"):InvokeServer(unpack({[1] = {NPC = "Dojo Trainer", Command = "ClaimQuest"}}))
                        wait(1)
                        return
                    end
                    if _.Quest.BeltName == "White" then
                        getgenv().QuestTrainer = {BeltName = "White", CountKillMob = 0}
                    elseif _.Quest.BeltName == "Yellow" then
                        getgenv().QuestTrainer = {BeltName = "Yellow", CountKillMob = 0}
                    elseif _.Quest.BeltName == "Green" then
                        local m, B = getgenv(), {BeltName = "Green", CountKillMob = 300}
                        B.Progress, m.QuestTrainer = _.Quest.Progress, B
                    elseif _.Quest.BeltName == "Purple" then
                        getgenv().QuestTrainer = {BeltName = "Purple", CountKillMob = 0}
                    elseif _.Quest.BeltName == "Red" then
                        getgenv().QuestTrainer = {BeltName = "Red", CountKillMob = 0}
                    else
                        u[6][u[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "That's enough training for today... Come back tomorrow and we can continue.\n or dont support Belt Currently", ShowTime = 5})
                        wait(5)
                        return
                    end
                end
            end
        end
    end,

-- [8/132] [291] | Weapon Upgrade | 1473 tokens
--   Settings: 'Select Weapon', 'Auto Upgrade Sword Inventory', 'Auto Upgrade Gun Inventory'
--   Remotes : 'LoadItem'
--   Strings : 'Không có ', 'No ', ' để nâng cấp', ' to upgrade', 'Đổi vũ khí: '
    [291] = function(_, m)
        return function(m, m, u)
            local u = m[1]
            local B = m[2]
            local y = m[3]
            local J = m[4]
            local O = m[5]
            return function(m)
                local F = DetectNameWpUpgrade(m)
                if not (F) then
                    if getgenv().StatusUpgradeWP then
                        StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Không có " or "No ") .. m .. (getgenv().__BF_UiVietnamese and " để nâng cấp" or " to upgrade"))
                    end
                    return
                end
                if NameWeapon(m) ~= F then
                    if getgenv().StatusUpgradeWP then
                        StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Đổi vũ khí: " or "Change Weapon") .. F)
                    end
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", F)
                    return
                end
                if if u[6][u[5]] then u[6][u[5]].NameWp ~= F else not u[6][u[5]] then
                    if B[6][B[5]] then
                        if getgenv().StatusUpgradeWP then
                            StatusUpgradeWP.SetText(getgenv().__BF_UiVietnamese and "Đang lấy thông tin nâng cấp vũ khí" or "Get info Upgrade WP")
                        end
                        if y:DistanceFromCharacter(B[6][B[5]].Position) > 10 then
                            toTarget(B[6][B[5]], true)
                        else
                            u[6][u[5]] = DetectItemUpgrade(m)
                        end
                    else
                        local t, V = pairs, table.pack(game.Workspace.NPCs:GetDescendants())
                        for a, a in t(table.unpack(V, 1, V.n)) do
                            if a:IsA("Model") then
                                if a.Name == "Blacksmith" then
                                    if a:FindFirstChild("Head") then
                                        B[6][B[5]] = a.Head.CFrame * CFrame.new(0, -2, 2)
                                    end
                                end
                            end
                        end
                        t, V = pairs, table.pack(game:GetService("ReplicatedStorage").NPCs:GetDescendants())
                        for a, a in t(table.unpack(V, 1, V.n)) do
                            if a:IsA("Model") then
                                if a.Name == "Blacksmith" then
                                    if a:FindFirstChild("Head") then
                                        B[6][B[5]] = B[6][B[5]] or a.Head.CFrame * CFrame.new(0, -2, 2)
                                    end
                                end
                            end
                        end
                    end
                    return
                end
                F = if u[6][u[5]] then DetectMaterialsUpgrade() else nil
                if u[6][u[5]] then
                    if not F then
                        if getgenv().StatusUpgradeWP then
                            StatusUpgradeWP.SetText(getgenv().__BF_UiVietnamese and "Đến chỗ nâng cấp vũ khí" or "Go Upgrade Weapon")
                        end
                        toTarget(B[6][B[5]], true)
                        if y:DistanceFromCharacter(B[6][B[5]].Position) < 10 then
                            local _ = UpgradeInvoke("Check", game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(NameWeapon(m)) or game:GetService("Players").LocalPlayer.Character:FindFirstChild(NameWeapon(m)))
                            if _ and _.Result and _.Result.Could and _.Result.Physical then
                                if getgenv().StatusUpgradeWP then
                                    StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Đang nâng cấp " or "Upgrading ") .. tostring(_.Result.Name))
                                end
                                UpgradeInvoke("Upgrade", _.Result.Physical)
                                u[6][u[5]] = nil
                                wait(1)
                            else
                                u[6][u[5]] = nil
                                if getgenv().StatusUpgradeWP then
                                    StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Chưa thể nâng cấp: " or "Cannot upgrade yet: ") .. tostring(_ and _.Result and _.Result.ErrorMessage or "missing ingredients"))
                                end
                                wait(3)
                            end
                        end
                    end
                end
                if F then
                    m = NameMaterials[F]
                    if not m then
                        local _, u = J[6][J[5]].CreateNoti, {Title = "Banana Cat Hub"}
                        u.Desc, u.ShowTime = "Not Support Material" .. F .. "Sorry", 5
                        _(u)
                        wait(5)
                        return
                    end
                    if not (NameWorldMaterials[F][game.PlaceId]) then
                        local _ = NameWorldMaterials[F][getgenv().CheckPlaceId2] or NameWorldMaterials[F][getgenv().CheckPlaceId3] or NameWorldMaterials[F][getgenv().CheckPlaceId]
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(_)
                        return
                    end
                    if getgenv().StatusUpgradeWP then
                        StatusUpgradeWP.SetText((getgenv().__BF_UiVietnamese and "Farm nguyên liệu " or "Farm Material ") .. F)
                    end
                    local _ = DetectMob(m)
                    if _ then
                        while true do
                            task.wait()
                            sizepart(_)
                            BringMob(_)
                            UsedualFlock()
                            ClickM1(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            local u = IsMobAlive(_)
                            local _, B = not u
                            if u then
                                local u = Settings["Auto Upgrade Sword Inventory"]
                                B = if u then not u else not Settings["Auto Upgrade Gun Inventory"]
                            else
                                B = _
                            end
                            if B then
                                break
                            end
                        end
                    elseif typeof(m) == "table" then
                        if#O[6][O[5]] >= #m then
                            O[6][O[5]] = {}
                            return
                        end
                        local _ = DetectPartSpawnMob(DetectNameTablePart(m))
                        if _ then
                            table.insert(O[6][O[5]], DetectNameTablePart(m))
                            while true do
                                wait()
                                toTarget(_.CFrame * CFrame.new(0, 60, 0))
                                local u, B = (_.Position - y.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(m)
                                if u then
                                    B = u
                                else
                                    local _ = Settings["Auto Upgrade Sword Inventory"]
                                    B = if _ then not _ else not Settings["Auto Upgrade Gun Inventory"]
                                end
                                if B then
                                    break
                                end
                            end
                            wait(1)
                        end
                    else
                        local _ = DetectPartSpawnMob(m, true)
                        if _ then
                            Instance.new("IntValue", _).Name = "Ignored"
                            while true do
                                wait()
                                toTarget(_.CFrame * CFrame.new(0, 60, 0))
                                local u, B = (_.Position - y.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(m)
                                if u then
                                    B = u
                                else
                                    local _ = Settings["Auto Upgrade Sword Inventory"]
                                    B = if _ then not _ else not Settings["Auto Upgrade Gun Inventory"]
                                end
                                if B then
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
        end
    end,

-- [9/132] [5120] | Draco Race / Dojo | 234 tokens
--   Strings : 'Map', 'DracoTrial', 'Relic1', 'Relic2', 'Relic3'
    [5120] = function(_, _)
        return function(_)
            return function()
                local _ = {}
                v28 = workspace:WaitForChild("Map"):WaitForChild("DracoTrial")
                local m = {"Relic1", "Relic2", "Relic3", "EndRelic1", "EndRelic2", "EndRelic3", "Door1",
                "Door2", "Door3", "Brazier1", "Brazier2", "Brazier3", "Center", "EndPlatform", "TeleportOut"}
                for u, u in pairs(m) do
                    _[u] = v28:FindFirstChild(u, true)
                end
                local u, B, y = next, workspace._WorldOrigin:GetChildren()
                for J, J in u, B, y do
                    if J:IsA("Model") then
                        if J.Name == "Relic" then
                            m = J:FindFirstChildWhichIsA("MeshPart")
                            if m.Color == Color3.fromRGB(132, 203, 0) then
                                _.RelicModel1 = J
                            end
                            if m.Color == Color3.fromRGB(232, 106, 110) then
                                _.RelicModel2 = J
                            end
                            if m.Color == Color3.fromRGB(191, 153, 0) then
                                _.RelicModel3 = J
                            end
                        end
                    end
                end
                return _
            end
        end
    end,

-- [10/132] [11946] | General Helper | 1064 tokens
--   Settings: 'Select Weapon', 'Auto Quest Dragon Hunter'
--   Strings : 'Dragon Hunter', 'IntValue', 'Ignored', 'Hydra Enforcers', 'Hydra Enforcer'
    [11946] = function(_, _, _, _)
        return function(_, _, _)
            local m = _[1]
            local u = _[2]
            return function()
                local _ = DetectNpc("Dragon Hunter")
                if getgenv().QuestHunterDragon then
                    local B = DetectEmberTemplate()
                    if B then
                        Instance.new("IntValue", B).Name = "Ignored"
                        repeat
                            wait()
                            toTarget(B.Part.CFrame)
                        until if B then not B.Parent else not B
                        return
                    end
                    if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                        local y = DetectMob("Hydra Enforcer")
                        if y then
                            while true do
                                task.wait()
                                sizepart(y)
                                BringMob(y)
                                UsedualFlock()
                                ClickM1(y)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local J = IsMobAlive(y)
                                if (if J then not Settings["Auto Quest Dragon Hunter"] else not J) or B then
                                    break
                                end
                            end
                        else
                            local y = DetectPartSpawnMob("Hydra Enforcer", true)
                            if y then
                                Instance.new("IntValue", y).Name = "Ignored"
                                while true do
                                    wait()
                                    toTarget(y.CFrame * CFrame.new(0, 60, 0))
                                    local J, O = y.Position, m.Character.HumanoidRootPart
                                    if (J - O.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Auto Quest Dragon Hunter"] or B then
                                        break
                                    end
                                end
                                wait(1)
                            else
                                DeleteIgnoredMobSpawn()
                            end
                        end
                    elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                        local y = DetectMob("Venomous Assailant")
                        if y then
                            while true do
                                task.wait()
                                sizepart(y)
                                BringMob(y)
                                UsedualFlock()
                                ClickM1(y)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local J = IsMobAlive(y)
                                if (if J then not Settings["Auto Quest Dragon Hunter"] else not J) or B then
                                    break
                                end
                            end
                        else
                            local y = DetectPartSpawnMob("Venomous Assailant", true)
                            if y then
                                Instance.new("IntValue", y).Name = "Ignored"
                                while true do
                                    wait()
                                    toTarget(y.CFrame * CFrame.new(0, 60, 0))
                                    local J, O = y.Position, m.Character.HumanoidRootPart
                                    if (J - O.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Auto Quest Dragon Hunter"] or B then
                                        break
                                    end
                                end
                                wait(1)
                            else
                                DeleteIgnoredMobSpawn()
                            end
                        end
                    elseif string.find(getgenv().QuestHunterDragon, "trees") then
                        local y, J = workspace.CurrentCamera, DetectTree()
                        if J then
                            Instance.new("IntValue", J).Name = "Ignored"
                            local O = tick()
                            repeat
                                task.wait()
                                local F = J.WorldPivot.Position
                                if m:DistanceFromCharacter(F) < 50 then
                                    AutoAllSkill()
                                end
                                if J:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                    toTarget(J.WorldPivot)
                                    getgenv().AimPos = J.WorldPivot
                                    u.Hit = CFrame.new(y.CFrame.Position, F)
                                    u.Target = J
                                else
                                    local F, t = (J.WorldPivot * CFrame.new(5, -20, 0)).Position, (J.WorldPivot * CFrame.new(0, -20, 0)).Position
                                    toTarget(CFrame.new(F))
                                    getgenv().AimPos = CFrame.new(t)
                                    u.Hit = CFrame.new(y.CFrame.Position, t)
                                    u.Target = J
                                end
                            until (if J then not J.Parent else not J) or not Settings["Auto Quest Dragon Hunter"] or B or J:GetAttribute("AlreadyDestroyedClient") or tick() - O >= 15
                        end
                    end
                elseif m:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                    toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
                else
                    local _ = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                    if if _ then _ and not _.Text else not _ then
                        getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                    else
                        getgenv().QuestHunterDragon = _.Text
                    end
                end
            end
        end
    end,

-- [11/132] [4256] | ESP / Visuals | 1415 tokens
--   Settings: 'Select Weapon', 'Auto Saber'
--   Remotes : 'ProQuestProgress'
--   Strings : 'Saber Expert', 'Select Weapon', 'Blox Fruit', 'Auto Saber', 'FortBuilderReplicatedSpawnPositionsFolde'
    [4256] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            local u = _[2]
            return function()
                if m.Data.Level.Value >= 200 then
                    if doorsaber() then
                        local _ = CheckNameBoss("Saber Expert")
                        if _ then
                            while true do
                                task.wait()
                                sizepart(_)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                UsedualFlock()
                                ClickM1(_)
                                local B = IsMobAlive(_)
                                if if B then not Settings["Auto Saber"] else not B then
                                    break
                                end
                            end
                        else
                            local _ = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                            local B, y = _ and (_:FindFirstChild("Saber Expert")), m.Character and m.Character:FindFirstChild("HumanoidRootPart")
                            if B and y and (y.Position - B.Position).Magnitude > 12 then
                                toTarget(B.CFrame)
                            elseif B then
                                if y then
                                    if not (CheckItemInventory("Saber")) then
                                        WarnOnce("SaberExpertRespawn", "plz wait boss respawn or hop server")
                                    end
                                end
                            end
                        end
                    elseif game:GetService("Workspace").Map.Jungle.QuestPlates.Door.CanCollide then
                        toTarget(doortourch().Button.CFrame)
                    elseif doorcup() then
                        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 0 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") ~= 1 then
                            local _ = m.Character:FindFirstChild("Cup")
                            if if _ then not _ else not m.Backpack:FindFirstChild("Cup") then
                                local _ = workspace.Map.Desert:FindFirstChild("Cup")
                                local B = m.Character and m.Character:FindFirstChild("HumanoidRootPart")
                                if _ and B then
                                    if typeof(firetouchinterest) == "function" then
                                        pcall(function()
                                            firetouchinterest(_, B, 0)
                                            firetouchinterest(_, B, 1)
                                        end)
                                    end
                                end
                                return
                            else
                                equiptool("Cup")
                                local _ = m.Backpack:FindFirstChild("Cup") and m.Backpack.Cup.Handle:FindFirstChild("TouchInterest") or m.Character:FindFirstChild("Cup") and m.Character.Cup.Handle:FindFirstChild("TouchInterest")
                                if _ then
                                    local _ = workspace.Map.Ice.ParticleDrop:FindFirstChild("Water")
                                    local B, y = m.Character and m.Character:FindFirstChild("HumanoidRootPart"), m.Character and m.Character:FindFirstChild("Cup")
                                    if _ then
                                        toTarget(CFrame.new(_.Position - Vector3.new(0, 8, 0)))
                                        if B then
                                            if y then
                                                if y:FindFirstChild("Handle") then
                                                    if (B.Position - (_.Position - Vector3.new(0, 8, 0))).Magnitude <= 12 then
                                                        if os.clock() - (u.LastSaberWaterTouch or 0) >= 1 then
                                                            if typeof(firetouchinterest) == "function" then
                                                                u.LastSaberWaterTouch = os.clock()
                                                                pcall(function()
                                                                    firetouchinterest(y.Handle, _, 0)
                                                                    firetouchinterest(y.Handle, _, 1)
                                                                end)
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    local _ = m.Backpack:FindFirstChild("Cup") and not m.Backpack.Cup.Handle:FindFirstChild("TouchInterest") or m.Character:FindFirstChild("Cup") and not m.Character.Cup.Handle:FindFirstChild("TouchInterest")
                                    if _ then
                                        if (m.Character.HumanoidRootPart.Position - Vector3.new(1457.8768310547, 88.377502441406, -1390.6892089844)).Magnitude > 8 then
                                            toTarget(CFrame.new(1457.8768310547, 88.377502441406, -1390.6892089844))
                                        else
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
                                        end
                                    end
                                end
                            end
                        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0 then
                            local _ = CheckNameBoss("Mob Leader")
                            if _ then
                                while true do
                                    task.wait()
                                    sizepart(_)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    UsedualFlock()
                                    ClickM1(_)
                                    local B = IsMobAlive(_)
                                    if if B then not Settings["Auto Saber"] else not B then
                                        break
                                    end
                                end
                            end
                        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1 then
                            local _ = m.Character:FindFirstChild("Relic")
                            if if _ then not _ else not m.Backpack:FindFirstChild("Relic") then
                                if (m.Character.HumanoidRootPart.Position - CFrame.new(-1404.07996, 29.8520069, 5.26677656, 0.888123989, -4.0340602E-9, 0.459603906, 7.5884703E-9, 1, -5.8864642E-9, -0.459603906, 8.71560069E-9, 0.888123989).Position).Magnitude > 8 then
                                    toTarget(CFrame.new(-1404.07996, 29.8520069, 5.26677656, 0.888123989, -4.0340602E-9, 0.459603906, 7.5884703E-9, 1, -5.8864642E-9, -0.459603906, 8.71560069E-9, 0.888123989))
                                else
                                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                end
                            else
                                local _ = m.Character and m.Character:FindFirstChild("Relic")
                                local B = workspace.Map.Jungle.Final:FindFirstChild("Part")
                                if not _ then
                                    equiptool("Relic")
                                elseif _:FindFirstChild("Handle") then
                                    if B then
                                        if typeof(firetouchinterest) ~= "function" then
                                            toTarget(B.CFrame)
                                        elseif os.clock() - (u.LastSaberRelicTouch or 0) >= 1 then
                                            u.LastSaberRelicTouch = os.clock()
                                            pcall(function()
                                                firetouchinterest(_.Handle, B, 0)
                                                firetouchinterest(_.Handle, B, 1)
                                            end)
                                        end
                                    end
                                end
                            end
                        end
                    else
                        local _ = m.Character:FindFirstChild("Torch")
                        if if _ then not _ else not m.Backpack:FindFirstChild("Torch") then
                            toTarget(game:GetService("Workspace").Map.Jungle.Torch.CFrame)
                        else
                            equiptool("Torch")
                            local _ = m.Character and m.Character:FindFirstChild("Torch") and m.Character.Torch:FindFirstChild("Handle")
                            local m = workspace.Map.Desert.Burn:FindFirstChild("Fire")
                            if _ and m then
                                if typeof(firetouchinterest) == "function" then
                                    pcall(function()
                                        firetouchinterest(_, m, 0)
                                        firetouchinterest(_, m, 1)
                                    end)
                                end
                            end
                            return
                        end
                    end
                end
            end
        end
    end,

-- [12/132] [7910] | General Helper | 755 tokens
--   Settings: 'Account Pick Slot Raid', 'Account Buy Chip', 'Select Weapon', 'Select Raid', 'Get Fruit In Inventory Low Beli'
--   Remotes : 'LoadFruit', 'RaidsNpc'
--   Strings : 'Main', 'Boat Castle', 'Special Microchip', 'Account Pick Slot Raid', 'Account Buy Chip'
    [7910] = function(_, _, _)
        return function(_, _, m, m)
            local m = _[1]
            return function(_)
                local u = game.PlaceId == getgenv().CheckPlaceId2 and game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button:FindFirstChild("Main")
                u = if game.PlaceId == getgenv().CheckPlaceId then game:GetService("Workspace").Map:FindFirstChild("Boat Castle") and game:GetService("Workspace").Map["Boat Castle"].RaidSummon2.Button:FindFirstChild("Main") else u
                if not (m.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
                    if CheckInRaid() then
                    elseif u then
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
                    if not (m.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
                        if not (CheckInRaid()) then
                            if not (NearSlotRaid(u.Parent.Parent)) then
                                local B = Random.new():NextNumber(0, 2)
                                task.wait(B)
                                toTarget(DetectSlotRaid(u.Parent.Parent).Hitbox.CFrame * CFrame.new(0, -2, 0))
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
                    if DetectMultiStartRaid(u.Parent.Parent) then
                        if Settings["Account Buy Chip"] then
                            fireclickdetector(u.ClickDetector)
                        end
                    end
                    if getgenv().Tween then
                        getgenv().Tween:Pause()
                        getgenv().Tween:Cancel()
                    end
                    return
                end
                if m.PlayerGui.Main.TopHUDList.RaidTimer.Visible and CheckInRaid() then
                    getgenv().waitgoraid = true
                    getgenv().buychip = true
                    local u = DetectMobRaid()
                    if u then
                        repeat
                            task.wait()
                            UsedualFlock()
                            ClickM1(u)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(u.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(u.HumanoidRootPart.Position) * CFrame.new(10, 20, 0))
                            end
                        until not IsMobAlive(u)
                    else
                        local u = GetLastRaidIsland()
                        if u then
                            if u.Name == "Island 2" and Settings["Select Raid"] == "Phoenix" then
                                toTarget(u.CFrame * CFrame.new(300, 60, 0))
                            else
                                toTarget(u.CFrame * CFrame.new(0, 60, 0))
                            end
                        end
                    end
                    return
                end
                if Settings["Account Buy Chip"] then
                    if getgenv().buychip then
                        if m.Data.Level.Value >= 1100 then
                            if not (m.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
                                if not (DetectItemPlr("Special Microchip")) then
                                    if not (CheckInRaid()) then
                                        if not (CheckFruitplr()) then
                                            if TakeFruitInventory(true) then
                                                if Settings["Get Fruit In Inventory Low Beli"] then
                                                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
                                                end
                                            end
                                        end
                                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
                                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _ or "Flame")
                                        wait(1)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [13/132] [75] | General Helper | 110 tokens
--   Strings : 'Enemies', 'Characters'
    [75] = function(_, _, _, _, _)
        return function()
            return function(_)
                local m = {}
                for u, u in pairs(game:GetService("Workspace"):WaitForChild("Enemies"):GetChildren()) do
                    table.insert(m, u)
                end
                if _ then
                    for _, _ in pairs(game:GetService("Workspace"):WaitForChild("Characters"):GetChildren()) do
                        table.insert(m, _)
                    end
                end
                return m
            end
        end
    end,

-- [14/132] [46] | Kitsune Island / Azure Ember | 314 tokens
--   Strings : 'HumanoidRootPart', 'Blox Fruit', 'T-Rex', 'Kitsune', 'Leopard'
    [46] = function(_, _, _)
        return function(_, _, _)
            local m = _[1]
            return function(_, u)
                local B = m.Character and m.Character:FindFirstChild("HumanoidRootPart") and _ and _:FindFirstChild("HumanoidRootPart") and _.Humanoid.Health > 0 and (m.Character.HumanoidRootPart.Position - _.HumanoidRootPart.Position).Magnitude < (u or 70)
                if B then
                    if getgenv().SmartMob ~= _ then
                        getgenv().SmartMob = _
                        getgenv().SmartHealth = _.Humanoid.Health
                        getgenv().SmartTime = tick()
                        u = NameWeapon("Blox Fruit", true)
                        if u and (string.find(u.Name, "T-Rex") or string.find(u.Name, "Kitsune") or string.find(u.Name, "Leopard") or string.find(u.Name, "Mammoth") or string.find(u.Name, "Dough")) then
                            getgenv().YPosFruit = 7
                        else
                            getgenv().YPosFruit = 20
                        end
                    elseif _.Humanoid.Health < getgenv().SmartHealth then
                        getgenv().SmartHealth = _.Humanoid.Health
                        getgenv().SmartTime = tick()
                    elseif tick() - getgenv().SmartTime > 1.5 then
                        getgenv().YPosFruit = math.max(0, (getgenv().YPosFruit or 20) - 5)
                        getgenv().SmartTime = tick()
                    end
                end
                return B
            end
        end
    end,

-- [15/132] [14811] | ESP / Visuals | 1386 tokens
--   Settings: 'Select Weapon', 'Auto UP Observation V2'
--   Remotes : 'CitizenQuestProgress', 'KenTalk', 'KenTalk2'
--   Strings : 'CitizenQuestProgress', 'Citizen', 'Defeat 50 Forest Pirate', 'Forest Pirate', 'Select Weapon'
    [14811] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 0 then
                    if string.find(GetQuestText(), "Defeat 50 Forest Pirate", 1, true) then
                        local _ = DetectMob("Forest Pirate")
                        if _ then
                            while true do
                                task.wait()
                                sizepart(_)
                                BringMob(_)
                                UsedualFlock()
                                ClickM1(_)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local y = IsMobAlive(_)
                                if if y then not Settings["Auto UP Observation V2"] else not y then
                                    break
                                end
                            end
                        else
                            local _ = "Forest Pirate"
                            if typeof(_) == "table" then
                                if#m[6][m[5]] >= 13 then
                                    m[6][m[5]] = {}
                                    return
                                end
                                local y = DetectPartSpawnMob(DetectNameTablePart(_))
                                if y then
                                    table.insert(m[6][m[5]], DetectNameTablePart(_))
                                    while true do
                                        wait()
                                        toTarget(y.CFrame * CFrame.new(0, 60, 0))
                                        local m, J = y.Position, u.Character.HumanoidRootPart
                                        if (m - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto UP Observation V2"] then
                                            break
                                        end
                                    end
                                    wait(1)
                                end
                            else
                                local m = DetectPartSpawnMob(_, true)
                                if m then
                                    Instance.new("IntValue", m).Name = "Ignored"
                                    while true do
                                        wait()
                                        toTarget(m.CFrame * CFrame.new(0, 60, 0))
                                        local y, J = m.Position, u.Character.HumanoidRootPart
                                        if (y - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto UP Observation V2"] then
                                            break
                                        end
                                    end
                                    wait(1)
                                else
                                    DeleteIgnoredMobSpawn()
                                end
                            end
                        end
                    elseif u:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "CitizenQuest", [3] = 1}))
                    else
                        toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
                    end
                elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 1 then
                    if string.find(GetQuestText(), "Captain Elephant", 1, true) then
                        local _ = CheckNameBoss("Captain Elephant")
                        if _ then
                            while true do
                                wait()
                                sizepart(_)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                ClickM1(_)
                                equiptool(NameWeapon(Settings["Select Weapon"]))
                                local m = IsMobAlive(_)
                                if if m then not Settings["Auto UP Observation V2"] else not m then
                                    break
                                end
                            end
                        else
                            B[6][B[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Captain Elephant", ShowTime = 5})
                            wait(5)
                        end
                    elseif u:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "CitizenQuest", [3] = 1}))
                    else
                        toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
                    end
                elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
                    toTarget(CFrame.new(-12513.8, 336.167, -9872.91))
                elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 3 then
                    local _, m = string.gsub, game
                    local y = tonumber((_(m.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Status"), "%D", "")))
                    if y >= 5000 then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
                        m = u.Data.Beli.Value >= 5000000 and (DetectItemPlr("Pineapple") and DetectItemPlr("Apple") and DetectItemPlr("Banana"))
                        if m or DetectItemPlr("Fruit Bowl") then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
                        else
                            local m, y = {"PineappleSpawner", "BananaSpawner", "AppleSpawner"}, pairs
                            for J, J in y(m) do
                                if game:GetService("Workspace"):FindFirstChild(J) then
                                    if game:GetService("Workspace"):FindFirstChild(J):FindFirstChildOfClass("Tool") then
                                        firetouchinterest(u.Character.HumanoidRootPart, game:GetService("Workspace"):FindFirstChild(J):FindFirstChildOfClass("Tool").Handle, 0)
                                    else
                                        B[6][B[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Wating Fruit", ShowTime = 5})
                                        wait(3)
                                    end
                                end
                            end
                        end
                    else
                        local m, u, B = next, game.workspace.Enemies:GetChildren()
                        _ = nil
                        for y, y in m, u, B do
                            _ = if y:IsA("Model") then if y.Name == "Marine Commodore" then if y:FindFirstChild("HumanoidRootPart") then if y.Humanoid.Health > 0 then y else _ else _ else _ else _
                        end
                        if ObservationActive() then
                            if _ then
                                while true do
                                    task.wait()
                                    toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                                    B = Settings["Auto UP Observation V2"]
                                    if if B then not ObservationActive() else not B then
                                        break
                                    end
                                end
                            else
                                GetPart = DetectPartSpawnMob("Marine Commodore")
                                toTarget(GetPart.CFrame * CFrame.new(0, 60, 0))
                            end
                        else
                            if _ then
                                toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 0, 50))
                            end
                            TurnOnObservation()
                            wait(2)
                        end
                    end
                end
            end
        end
    end,

-- [16/132] [1751] | Leviathan / Sea Event | 180 tokens
--   Settings: 'Select Owner Boat Find Leviathan'
--   Strings : 'Select Owner Boat Find Leviathan', 'Model', 'Owner', 'Cannon', 'SeatWeld'
    [1751] = function(_, _)
        return function(_, _, _)
            return function()
                local _, m, u, B = Settings["Select Owner Boat Find Leviathan"], next, game:GetService("Workspace").Boats:GetChildren()
                local y
                for J, J in m, u, B do
                    y = if J:IsA("Model") then if J:FindFirstChild("Owner") then if tostring(J.Owner.Value) == _ then if J.Humanoid.Value > 0 then J else y else y else y else y
                end
                if y then
                    _, u, m = next, y:GetChildren()
                    for B, B in _, u, m do
                        if B.Name == "Cannon" then
                            if not (B.Seat:FindFirstChild("SeatWeld")) then
                                return B
                            end
                        end
                    end
                end
                return false
            end
        end
    end,

-- [17/132] [69] | General Helper | 111 tokens
--   Strings : 'CollectionService', 'EasterEgg26', 'CFrame'
    [69] = function(_, _, _)
        return function(_, _, m)
            local m = _[1]
            return function()
                local _, u, B = m.Character.PrimaryPart.Position, 1 / 0
                for m, y in pairs(game:GetService("CollectionService"):GetTagged("EasterEgg26")) do
                    m = (_ - y:GetAttribute("CFrame").Position).Magnitude
                    if m < u then
                        u, B = m, y
                    else
                    end
                end
                return B
            end
        end
    end,

-- [18/132] [67] | Weapon Upgrade | 601 tokens
--   Settings: 'Start Farm', 'Auto Present Event', 'Auto Celestial Soldier', 'Auto Rip Commander', 'Auto Event Halloween', 'Auto Farm Pumpkins'
--   Strings : 'Start Farm', 'Auto Present Event', 'Auto Celestial Soldier', 'Auto Rip Commander', 'Auto Event Halloween'
    [67] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            return function()
                if Settings["Start Farm"] or Settings["Auto Present Event"] or Settings["Auto Celestial Soldier"] or Settings["Auto Rip Commander"] or Settings["Auto Event Halloween"] or Settings["Auto Farm Pumpkins"] or Settings["Auto Farm Jack o' Lantern & Pumpkin Snowman"] or Settings["Auto Halloween Bosses"] or Settings["Auto Summon Great Pumpkin"] or Settings["Auto Collect Candy Spill"] or Settings["Auto Attack Dungeon"] or Settings["Auto Fishing"] or Settings["Auto Secret Quest"] or Settings["Auto Secret Quest Side"] or Settings["Auto Secret Quest Boss"] or Settings["Teleport To Fruit"] or Settings["Auto Factory"] or Settings["Auto Pirate Raid"] or Settings["Auto Elite Hunter"] or Settings["Auto Touch Pad Haki"] or Settings["Auto Summon Rip Indra"] or Settings["Attack Rip Indra"] or Settings["Attack Soul Reaper"] or Settings["Attack Dough King"] or Settings["Attack Darkbeard"] or Settings["Auto Raid"] or Settings["Auto Sea Event"] or Settings["Auto Shipwright"] or Settings["Teleport Acient Clock"] or Settings["Auto Upgrade Race V2-V3"] or Settings["Auto Trial"] or Settings["Auto Get Ghoul"] or Settings["Auto Get Cyborg"] or Settings["Auto Pull Lever"] or m["Teleport Mirage"] or m["Teleport To Island"] or m["Teleport To Npc"] or m["Teleport Prehistoric Island"] or m["Sanguine Art"] or m["God Human"] or m["Dragon Talon"] or m["Electric Claw"] or m["Sharkman Karate"] or m["Death Step"] or m.SuperHuman or m.DragonClaw or m.Electro or m["Fishman Karate"] or m["Black Leg"] or Settings["Teleport To Kitsune Island"] or Settings["Auto Spawn Kitsune Island"] or Settings["Auto Collect Soul Ember"] or Settings["Auto Summon Soul Ember"] or Settings["Auto Attack Leviathan"] or Settings["Auto Soul Guitar"] or Settings["Auto CDK"] or Settings["Auto Yama"] or Settings["Auto Tushita"] or Settings["Auto Upgrade Sword Inventory"] or Settings["Teleport Player"] or Settings["Auto Chest"] or Settings["Farm Observation"] or Settings["Auto Upgrade Gun Inventory"] or Settings["Kill Boss"] or Settings["Kill Mob"] or Settings["Auto UP Observation V2"] or Settings["Auto New World"] or Settings["Auto Third World"] or Settings["Tween Safe if have Items"] or Settings["Teleport Frozen Dimension"] or Settings["Auto Yoru Mini"] or Settings["Auto Quest Dojo Trainer"] or Settings["Auto Sharkman Master"] or Settings["Auto Quest Dragon Hunter"] or Settings["Auto Crafting Volcanic Magnet"] or Settings["Auto Find Prehistoric Island"] or Settings["Auto Find Mirage"] or Settings["Auto Event Prehistoric Island"] or Settings["Auto Collect Bone"] or Settings["Auto Collect Berry"] or Settings["Auto Upgrade Race V2-V3 Draco"] or Settings["Auto Trial Draco"] or Settings["Auto Get Rainbow Haki"] or Settings["Follow Player Select"] then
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
        end
    end,

-- [19/132] [73] | Fishing Event | 142 tokens
--   Settings: 'Select Quest Fishing'
--   Strings : 'Select Quest Fishing'
    [73] = function(_, _, _, _)
        return function(_, _, _, m, m)
            local m = _[1]
            return function()
                local _ = GetNameDoubleQuest()
                if not (_) then
                    return false
                end
                local u, B = pairs
                for y, J in u(m) do
                    if string.find(_, y) then
                        B = y
                        break
                    end
                end
                if B and Settings["Select Quest Fishing"] then
                    for m, u in next, Settings["Select Quest Fishing"], nil do
                        if string.find(_, m) then
                            return true
                        end
                    end
                    return false
                end
                return true
            end
        end
    end,

-- [20/132] [6089] | Mob Bring / Farm | 503 tokens
--   Settings: 'Bring Mob'
--   Strings : 'Bring Mob', 'Ignored', 'IntValue'
    [6089] = function(_, m, m)
        return function(m)
            local u = m[1]
            local B = m[2]
            local y = m[3]
            return function(m)
                if not (Settings["Bring Mob"]) then
                    return
                end
                if m then
                    if u[6][u[5]] ~= m then
                        u[6][u[5]] = m
                        B[6][B[5]] = m.HumanoidRootPart.CFrame
                        DeleteIgnoredMob()
                    end
                end
                if DaBringMob then
                    delay(0.1, function()
                        getgenv().DaBringMob = false
                    end)
                    return
                end
                local u = {}
                if not (m:FindFirstChild("Ignored")) then
                    table.insert(u, m)
                end
                local J, O = pairs, table.pack(game:GetService("Workspace").Enemies:GetChildren())
                for F, t in J(table.unpack(O, 1, O.n)) do
                    if t ~= m then
                        if t.Name == m.Name then
                            if not (t:FindFirstChild("Ignored")) then
                                if IsMobAlive(t) then
                                    if isnetworkowner2(t.HumanoidRootPart) then
                                        F = (t.HumanoidRootPart.Position - B[6][B[5]].Position).Magnitude
                                        if F <= 200 then
                                            if#u < 1 then
                                                table.insert(u, t)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if B[6][B[5]] and (y.Character.HumanoidRootPart.Position - m.HumanoidRootPart.Position).Magnitude <= 50 and isnetworkowner2(y.Character.HumanoidRootPart) then
                    O = pairs
                    for _, _ in O(u) do
                        sizepart(_)
                        _.HumanoidRootPart.CFrame = B[6][B[5]] * CFrame.new(0, math.random(0, 2), math.random(0, 2))
                        task.spawn(function()
                            local m = _.Humanoid.Health
                            task.wait(3.5)
                            if _.Humanoid.Health == m then
                                if not (_:FindFirstChild("Ignored")) then
                                    _.HumanoidRootPart.CFrame = _.WorldPivot
                                    Instance.new("IntValue", _).Name = "Ignored"
                                    task.wait(0.3)
                                end
                            end
                        end)
                        getgenv().DaBringMob = true
                    end
                end
            end
        end
    end,

-- [21/132] [504] | Server Hop | 1051 tokens
--   Settings: 'Select Weapon'
--   Remotes : 'GuitarPuzzleProgress', 'gravestoneEvent'
--   Strings : 'GuitarPuzzleProgress', 'Check', 'VirtualUser', 'Haunted Castle', 'Lab Puzzle'
    [504] = function(_, _, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            return function()
                if CommF:InvokeServer("GuitarPuzzleProgress", "Check") then
                    if require(game.ReplicatedStorage.DialogueController).Active then
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
                    end
                    if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Swamp then
                        if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Gravestones then
                            if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Ghost then
                                if CommF:InvokeServer("GuitarPuzzleProgress", "Check").Trophies then
                                    if not (CommF:InvokeServer("GuitarPuzzleProgress", "Check").Pipes) then
                                        for _, B in pairs(Pipes) do
                                            local y = game.workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[_]
                                            if y.BrickColor.Name ~= B then
                                                repeat
                                                    task.wait()
                                                    fireclickdetector(y.ClickDetector)
                                                until y.BrickColor.Name == B
                                            end
                                        end
                                    end
                                else
                                    if m:DistanceFromCharacter(Vector3.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) > 50 then
                                        toTarget(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
                                    end
                                    local _ = game.workspace.Map["Haunted Castle"].Tablet
                                    for B, y in pairs(BlankTablets) do
                                        B = _[y]
                                        if B.Line.Position.X ~= -9707.86328125 then
                                            repeat
                                                task.wait()
                                                fireclickdetector(B.ClickDetector)
                                            until B.Line.Position.X == -9707.86328125
                                        end
                                    end
                                    for B, y in pairs(Trophy) do
                                        local J = tostring(game.workspace.Map["Haunted Castle"].Trophies.Quest[y].Handle.CFrame):split(", ")[4]
                                        y = if J == "1" then "90" else if J == "-1" then "90" else "180"
                                        if not (string.find(tostring(_[B].Line.Rotation.Z), y)) then
                                            while true do
                                                task.wait()
                                                fireclickdetector(_[B].ClickDetector)
                                                local J, O, F = string.find, tostring, _[B]
                                                if J(O(F.Line.Rotation.Z), y) then
                                                    break
                                                end
                                            end
                                            print(B, y)
                                        end
                                    end
                                end
                            else
                                if m:DistanceFromCharacter(Vector3.new(-9755.6591796875, 271.0661315917969, 6290.61474609375)) > 50 then
                                    toTarget(CFrame.new(-9755.6591796875, 271.0661315917969, 6290.61474609375))
                                end
                                CommF:InvokeServer("GuitarPuzzleProgress", "Ghost")
                                task.wait(3)
                            end
                        elseif m:DistanceFromCharacter(Vector3.new(-8761.4765625, 142.10487365722656, 6086.07861328125)) > 50 then
                            toTarget(CFrame.new(-8761.4765625, 142.10487365722656, 6086.07861328125))
                        else
                            local _ = {game.workspace.Map["Haunted Castle"].Placard1.Right.ClickDetector, game.workspace.Map["Haunted Castle"].Placard2.Right.ClickDetector,
                            game.workspace.Map["Haunted Castle"].Placard3.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard4.Right.ClickDetector,
                            game.workspace.Map["Haunted Castle"].Placard5.Left.ClickDetector, game.workspace.Map["Haunted Castle"].Placard6.Left.ClickDetector,
                            game.workspace.Map["Haunted Castle"].Placard7.Left.ClickDetector}
                            for B, B in pairs(_) do
                                fireclickdetector(B)
                            end
                        end
                    else
                        if (CFrame.new(-10171.7607421875, 138.62667846679688, 6008.0654296875).Position - m.Character.HumanoidRootPart.Position).Magnitude > 100 then
                            toTarget(CFrame.new(-10171.7607421875, 158.62667846679688, 6008.0654296875))
                        elseif CountZombie() == 6 then
                            repeat
                                task.wait()
                                local _ = DetectHighHealthMob("Living Zombie")
                                repeat
                                    task.wait()
                                    _ = DetectHighHealthMob("Living Zombie")
                                    sizepart(_)
                                    UsedualFlock()
                                    ClickM1(_)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                until not IsMobAlive(_)
                            until CountZombie() == 0
                        end
                        return
                    end
                else
                    local _ = game.Lighting.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" and (game.Lighting.ClockTime > 16 or game.Lighting.ClockTime < 5)
                    if _ then
                        if m:DistanceFromCharacter(Vector3.new(-8654.314453125, 140.9499053955078, 6167.5283203125)) > 50 then
                            toTarget(CFrame.new(-8654.314453125, 140.9499053955078, 6167.5283203125))
                        end
                        CommF:InvokeServer("gravestoneEvent", 2)
                        CommF:InvokeServer("gravestoneEvent", 2, true)
                        task.wait(1)
                    else
                        u[6][u[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Hop Full Moon", ShowTime = 5})
                        SpecialHop("FullMoon")
                    end
                end
            end
        end
    end,

-- [22/132] [28] | General Helper | 83 tokens
--   Strings : 'BasePart'
    [28] = function(_, _)
        return function()
            return function(_, m, u)
                local B = {}
                for y, y in pairs(_:GetChildren()) do
                    if y:IsA("BasePart") then
                        if (y.Position - m).Magnitude <= u then
                            table.insert(B, y)
                        end
                    end
                end
                return B
            end
        end
    end,

-- [23/132] [31] | General Helper | 339 tokens
--   Strings : 'slider_dropdown', 'priority_dropdown', 'box', 'dropdown', 'slider'
    [31] = function(_, _, _, _)
        return function(_)
            return function(_)
                for m, m in pairs(_) do
                    if not (m.name) then
                        continue
                    end
                    local _ = Options[m.name]
                    if _ and m then
                        local u, B = pcall(function()
                            if m.value ~= nil then
                                if _.type ~= "slider_dropdown" then
                                    if _.type ~= "priority_dropdown" then
                                        if _.FunctionCreate and _.FunctionCreate.SetValue then
                                            if _.type == "box" then
                                                _.FunctionCreate.SetValue(tostring(m.value))
                                            elseif _.type == "dropdown" then
                                                _.FunctionCreate.SetValue(m.value)
                                            elseif _.type == "slider" then
                                                _.FunctionCreate.SetValue(m.value)
                                            else
                                                _.FunctionCreate:SetValue(m.value)
                                            end
                                        elseif _.FunctionCreate then
                                            if _.FunctionCreate.SetStage then
                                                _.FunctionCreate.SetStage(m.value)
                                            end
                                        end
                                    end
                                end
                            end
                            if _.type == "priority_dropdown" then
                                if m.selected then
                                    if _.FunctionCreate then
                                        if _.FunctionCreate.SetValue then
                                            _.FunctionCreate.SetValue(m.selected)
                                        end
                                    end
                                end
                            end
                            if _.type == "slider_dropdown" and m.values then
                                for y, J in pairs(m.values) do
                                    if _.FunctionCreate then
                                        if _.FunctionCreate.SetSubValue then
                                            _.FunctionCreate:SetSubValue(y, J)
                                        end
                                    end
                                end
                            end
                        end)
                        if not (u) then
                            warn("[Banana Cat Hub] Web config '" .. tostring(m.name) .. "' failed: " .. tostring(B))
                        end
                    end
                end
            end
        end
    end,

-- [24/132] [41] | General Helper | 34 tokens
    [41] = function(_, _, _, _)
        return function()
            return function(_)
                game.CoreGui.RobloxGui.Enabled = _
            end
        end
    end,

-- [25/132] [83] | Race V3/V4 Awakening | 136 tokens
--   Strings : 'RaceEnergy', 'RaceTransformed', 'Awakening'
    [83] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                local _ = m.Character
                local u, B = _ and (_:FindFirstChild("RaceEnergy")), _ and (_:FindFirstChild("RaceTransformed"))
                if u then
                    if u.Value < 1 then
                        return
                    elseif B then
                        if B.Value then
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
                u = m.Backpack:FindFirstChild("Awakening") or _:FindFirstChild("Awakening")
                if u then
                    u.RemoteFunction:InvokeServer(true)
                end
            end
        end
    end,

-- [26/132] [1] | General Helper | 99 tokens
--   Strings : 'Present', 'Highlight', 'Box', 'ProximityPrompt'
    [1] = function(_, _)
        return function(_)
            return function()
                if not (workspace._WorldOrigin:FindFirstChild("Present")) then
                    return
                end
                for _, _ in pairs(workspace._WorldOrigin:GetChildren()) do
                    if _.Name == "Present" then
                        if _:FindFirstChild("Highlight") then
                            if _:FindFirstChild("Box") then
                                if _.Box:FindFirstChild("ProximityPrompt") then
                                    return _
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [27/132] [5498] | General Helper | 213 tokens
--   Strings : 'HumanoidRootPart', 'PropHitboxPlaceholder', 'Humanoid'
    [5498] = function(_, _)
        return function(_, m)
            local m = _[1]
            return function()
                local _ = m.Character
                local m = _ and (_:FindFirstChild("HumanoidRootPart"))
                if not (m) then
                    return nil
                end
                _ = GetHightFloor()
                if not _ then
                    return nil
                end
                local u = workspace.Map.Dungeon:FindFirstChild(tostring(_))
                if not (u) then
                    return nil
                end
                local B, y = 1 / 0
                for J, O in ipairs(workspace.Enemies:GetChildren()) do
                    if IsMobAlive(O) then
                        if O.Name == "PropHitboxPlaceholder" then
                            J = O:FindFirstChild("HumanoidRootPart")
                            O:FindFirstChildOfClass("Humanoid")
                            if IsPointInsideModel(u, J.Position) then
                                _ = (J.Position - m.Position).Magnitude
                                if _ < B then
                                    B, y = _, O
                                else
                                end
                            else
                            end
                        else
                        end
                    else
                    end
                end
                return y
            end
        end
    end,

-- [28/132] [2894] | General Helper | 87 tokens
--   Strings : 'BasePart'
    [2894] = function(_, _, _)
        return function(_, _, _)
            local m = _[1]
            return function(_)
                local u = m and m.Character
                if not (u) then
                    return
                end
                for m, m in ipairs(u:GetDescendants()) do
                    if m:IsA("BasePart") then
                        m.CanCollide = not _
                    end
                end
            end
        end
    end,

-- [29/132] [490] | Cursed Dual Katana (CDK) | 782 tokens
--   Settings: 'Select Weapon', 'Auto CDK', 'Select Method Hop CDK1'
--   Strings : 'AutoCDKGoodHeaven', 'Auto CDK: dang lam Good Trial 5/5.', 'Heavenly Dimension', 'Cloudy grey', 'AutoCDKGoodHeavenMobs'
    [490] = function(_, _, _)
        return function(_, _)
            local m = _[1]
            return function()
                WarnOnce("AutoCDKGoodHeaven", "Auto CDK: dang lam Good Trial 5/5.")
                if (game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position - m.Character.HumanoidRootPart.Position).Magnitude < 1000 then
                    if game:GetService("Workspace").Map.HeavenlyDimension.Exit.BrickColor == BrickColor.new("Cloudy grey") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame
                        toTarget(game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame)
                        return
                    end
                    if DetectMobCDK() then
                        WarnOnce("AutoCDKGoodHeavenMobs", "Auto CDK: dang don enemy trong Heavenly Dimension.")
                        repeat
                            task.wait()
                            local _ = DetectMobHell()
                            sizepart(_)
                            equiptool(NameWeapon("Sword"))
                            toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            getgenv().ClickM1(_)
                        until not DetectMobCDK()
                    else
                        local _ = TourchGood5()
                        if _ then
                            WarnOnce("AutoCDKGoodTorch", "Auto CDK: dang kich hoat Torch " .. _ .. " trong Heavenly Dimension.")
                            repeat
                                task.wait()
                                if (m.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. _].Position).Magnitude > 5 then
                                    toTarget(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. _].CFrame)
                                else
                                    fireproximityprompt(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. _].ProximityPrompt, 0)
                                    fireproximityprompt(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. _].ProximityPrompt, 1)
                                end
                            until DetectMobCDK()
                            m.Character.HumanoidRootPart.CFrame = m.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
                        else
                            WarnOnce("AutoCDKGoodHeavenWait", "Auto CDK: dang cho enemy hoac Torch trong Heavenly Dimension.")
                        end
                    end
                else
                    local _ = CheckNameBoss("Cake Queen")
                    if _ then
                        WarnOnce("AutoCDKGoodCakeQueen", "Auto CDK: dang danh Cake Queen.")
                        CDKGoodQuestKeep()
                        while true do
                            task.wait()
                            CDKGoodQuestKeep()
                            sizepart(_)
                            equiptool(NameWeapon("Sword"))
                            ClickM1(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            local u = IsMobAlive(_)
                            local B = (if u then not Settings["Auto CDK"] else not u) or m.Character.Humanoid.Health <= 0
                            if B then
                                break
                            end
                        end
                        TweenManager.CancelCurrent()
                        local u = IsMobAlive(_)
                        if (if u then not u else Settings["Auto CDK"]) and m.Character.Humanoid.Health > 0 then
                            WarnOnce("AutoCDKGoodCakeQueenDead", "Auto CDK: Cake Queen da chet, dang cho len Heavenly Dimension.")
                            local _ = os.clock()
                            while true do
                                task.wait(0.5)
                                CDKGoodQuestKeep()
                                local u, B = game:GetService("Workspace")._WorldOrigin.Locations["Heavenly Dimension"].Position, m.Character.HumanoidRootPart
                                local y = (u - B.Position).Magnitude < 1000 or os.clock() - _ >= 10 or not Settings["Auto CDK"] or m.Character.Humanoid.Health <= 0
                                if y then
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
        end
    end,

-- [30/132] [13711] | General Helper | 204 tokens
--   Strings : 'Model'
    [13711] = function(_, m)
        return function(m, m, m, u, u, u)
            local u = m[1]
            return function()
                local m, B, y, J = pairs, table.pack(game.Workspace.Characters:GetChildren()), 1 / 0
                for O, F in m(table.unpack(B, 1, B.n)) do
                    if F:IsA("Model") then
                        O = F.Name ~= u.Name and (game.Players.LocalPlayer.Team == game.Teams.Marines and game.Players[F.Name].Team ~= game.Teams.Marines or game.Players.LocalPlayer.Team ~= game.Teams.Marines)
                        if O then
                            local _ = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - F.HumanoidRootPart.Position).Magnitude
                            if _ < y then
                                y, J = _, F
                            else
                            end
                        else
                        end
                    else
                    end
                end
                return J
            end
        end
    end,

-- [31/132] [1251] | General Helper | 101 tokens
    [1251] = function(_, m, m)
        return function(m, m)
            local u = m[1]
            return function()
                local m, B, y = {}, pairs, table.pack(game:GetService("Players"):GetChildren())
                for J, J in B(table.unpack(y, 1, y.n)) do
                    if J.Name ~= u.Name then
                        m[J.Name] = false
                    end
                end
                return m
            end
        end
    end,

-- [32/132] [14484] | General Helper | 67 tokens
    [14484] = function(_, _, _)
        return function(_)
            return function()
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
        end
    end,

-- [33/132] [184] | Kitsune Island / Azure Ember | 687 tokens
--   Settings: 'Use Click M1 Fruit For Sea Event'
--   Strings : 'Engine', 'Health', 'Use Click M1 Fruit For Sea Event', 'SeaBeast1', 'HumanoidRootPart'
    [184] = function(_, _, _, _)
        return function(_)
            local m = _[1]
            return function(_, u, B)
                if not (_) then
                    return
                end
                if _:FindFirstChild("Engine") then
                    if _:FindFirstChild("Health") then
                        if _.Health.Value > 0 then
                            if B then
                                local y = _.Engine.CFrame * CFrame.new(25, 0, 0)
                                toTarget(CFrame.new(y.Position.X, math.max(_.Engine.Position.Y + 10, 8), y.Position.Z))
                            else
                                local y = Settings["Use Click M1 Fruit For Sea Event"] and -25 or -15
                                toTarget(_.Engine.CFrame * CFrame.new(0, y, 0))
                            end
                            return
                        end
                    end
                end
                if _.Name == "SeaBeast1" and _:FindFirstChild("HumanoidRootPart") then
                    local y, J, O = Vector3.new(0, _:FindFirstChild("HumanoidRootPart").Position.Y, 0), Vector3.new(0, -60, 0), 200
                    if Settings["Use Click M1 Fruit For Sea Event"] then
                        B = NameWeapon("Blox Fruit")
                        O = if B then if string.find(B, "T-Rex") then 30 else if string.find(B, "Leopard") then 30 else if string.find(B, "Mammoth") then 30 else if string.find(B, "Dough") then 30 else O else O
                    else
                    end
                    if Settings["Use Click M1 Fruit For Sea Event"] then
                        if tick() - (getgenv().__BF_SeaBeastLogAt or 0) >= 0.5 then
                            getgenv().__BF_SeaBeastLogAt = tick()
                            local B, F = m.Character and m.Character:FindFirstChild("HumanoidRootPart"), (y - J).Magnitude <= 175
                            local m = string.format("[SeaBeastM1] %s fruit=%s beastY=%.0f branch=%s base=%d dodge=%s targetY=%.0f playerY=%.0f flatDist=%.0f", os.date("%X"), tostring(NameWeapon("Blox Fruit")), _.HumanoidRootPart.Position.Y, F and "relative" or "fixed", O, tostring(PosDodgeskill), F and (_.HumanoidRootPart.CFrame * CFrame.new(0, O + PosDodgeskill, 0)).Position.Y or O - 60, B and B.Position.Y or 0, B and ((B.Position - _.HumanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude or 0)
                            print(m)
                            pcall(appendfile, "Banana Cat Hub/SeaBeastM1.log", m .. "\n")
                        end
                    end
                    if (y - J).Magnitude <= 175 then
                        if Settings["Use Click M1 Fruit For Sea Event"] then
                            toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, O + PosDodgeskill, 0), true)
                        else
                            toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, O + PosDodgeskill, 50), true)
                        end
                    else
                        toTarget(CFrame.new(_.HumanoidRootPart.Position.X, -60 + O, _.HumanoidRootPart.Position.Z), true)
                    end
                else
                    local m = if _.Name == "Terrorshark" then 60 else 20
                    m = if Settings["Use Click M1 Fruit For Sea Event"] then NameWeapon("Blox Fruit") == "Kitsune-Kitsune" and 18 or 20 else m
                    if _:FindFirstChildWhichIsA("Humanoid") then
                        if _.Humanoid.Health > 0 then
                            toTarget(u or _.HumanoidRootPart.CFrame * CFrame.new(0, m, 0))
                        end
                    end
                end
            end
        end
    end,

-- [34/132] [7187] | General Helper | 158 tokens
--   Strings : 'Model', 'HumanoidRootPart', 'Humanoid'
    [7187] = function(_, _, _)
        return function(_, _)
            return function()
                local _, m, u, B = {}, next, game.Workspace.Characters:GetChildren()
                for y, y in m, u, B do
                    if y:IsA("Model") then
                        if y.Name ~= game.Players.LocalPlayer.Name then
                            if y:FindFirstChild("HumanoidRootPart") then
                                if y:FindFirstChild("Humanoid") then
                                    if y.Humanoid.Health > 0 then
                                        if (y.HumanoidRootPart.Position - Vector3.new(28718.068359375, 14887.5625, -60.5482177734375)).Magnitude <= 400 then
                                            table.insert(_, y.Name)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                return _
            end
        end
    end,

-- [35/132] [8968] | General Helper | 100 tokens
--   Strings : 'Simulation Hub', 'Initiator', 'NumPlayersOnPad'
    [8968] = function(_, _, _, _, _)
        return function(_, _)
            return function(_)
                local m, u, B = next, workspace.Map["Simulation Hub"].Pads:GetChildren()
                for y, y in m, u, B do
                    if _ and y:GetAttribute("Initiator") == game.Players.LocalPlayer.UserId then
                        return y
                    elseif y:GetAttribute("NumPlayersOnPad") == 0 then
                        return y
                    end
                end
            end
        end
    end,

-- [36/132] [5010] | General Helper | 270 tokens
--   Strings : 'Ignored'
    [5010] = function(_, m, m, m)
        return function(m, u)
            local u = m[1]
            local B = m[2]
            return function(m)
                if DaBringMob then
                    delay(0.15, function()
                        getgenv().DaBringMob = false
                    end)
                    return
                end
                if u[6][u[5]] and (B.Character.HumanoidRootPart.Position - m.HumanoidRootPart.Position).Magnitude <= 50 then
                    local B, y = pairs, table.pack(game:GetService("Workspace").Enemies:GetChildren())
                    for J, O in B(table.unpack(y, 1, y.n)) do
                        if O ~= m then
                            if not (O:FindFirstChild("Ignored")) then
                                if IsMobAlive(O) then
                                    if isnetworkowner2(O.HumanoidRootPart) then
                                        J = (O.HumanoidRootPart.Position - u[6][u[5]].Position).Magnitude
                                        if J <= 350 then
                                            sizepart(O)
                                            O.HumanoidRootPart.CFrame = u[6][u[5]] * CFrame.new(0, math.random(0, 2), math.random(0, 2))
                                            getgenv().DaBringMob = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [37/132] [56] | General Helper | 424 tokens
--   Remotes : 'StartQuest'
--   Strings : 'take quest', '#', ' npc=', 'CFrame', 'HumanoidRootPart'
    [56] = function(_, _, _)
        return function(_, _, _, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[4]
            return function(y)
                local J = y ~= nil
                local O = y or m(u.Data.Level.Value)
                if J then
                    SetLevelFarmStep("take quest", tostring(O.QuestName) .. "#" .. tostring(O.Id) .. " npc=" .. tostring(typeof(O.Pos) == "CFrame" and O.Pos.Position or O.Pos))
                end
                local function m()
                    local y = J and select(1, _[3]()) or (if J then not J else GetQuestText() ~= "")
                    return y
                end
                if not O or not O.Pos then
                    return
                elseif m() then
                    return
                end
                local _, y, J = typeof(O.Pos) == "CFrame" and O.Pos.Position or O.Pos, u.Character and u.Character:FindFirstChild("HumanoidRootPart"), u.Character and u.Character:FindFirstChild("Humanoid")
                if y then
                    if not J then
                        return
                    end
                else
                    return
                end
                if (_ - y.Position).Magnitude <= 8 and J.Health > 0 then
                    B.EnsureFloatForce(y)
                    B.QuestClaimCount = B.QuestClaimCount + 1
                    pcall(function()
                        task.wait(2)
                        if m() then
                            return
                        elseif J.Health <= 0 then
                            return
                        end
                        for u = 1, 2, 1 do
                            pcall(function()
                                CommF:InvokeServer("StartQuest", tostring(O.QuestName), O.Id)
                            end)
                            task.wait(1)
                            if m() then
                                return
                            elseif J.Health <= 0 then
                                return
                            end
                        end
                    end)
                    B.QuestClaimCount = B.QuestClaimCount - 1
                else
                    toTarget(CFrame.new(_) * CFrame.new(0, 4, 2), true)
                end
            end
        end
    end,

-- [38/132] [42] | General Helper | 199 tokens
--   Remotes : 'StartQuest'
--   Strings : 'HumanoidRootPart', 'Humanoid', 'StartQuest'
    [42] = function(_, _, _, _, _)
        return function(_)
            local m = _[1]
            return function(_, u)
                local B = getgenv().questpoint[_]
                if B then
                else
                    CFrameQuest()
                    task.wait(1.5)
                    B = getgenv().questpoint[_]
                    if not (B) then
                        return
                    end
                end
                local y, J = m.Character and m.Character:FindFirstChild("HumanoidRootPart"), m.Character and m.Character:FindFirstChildOfClass("Humanoid")
                if y then
                    if not (J) then
                        return
                    end
                else
                    return
                end
                if (B.Position - y.Position).Magnitude <= 8 then
                    if J.Health > 0 then
                        CommF:InvokeServer("StartQuest", _, u)
                        task.wait(0.5)
                    end
                else
                    toTarget(B * CFrame.new(0, 4, 2), true)
                end
            end
        end
    end,

-- [39/132] [15212] | Chest Collector | 582 tokens
--   Settings: 'Value Collect Chest to Hop', 'Attack Darkbeard', 'Summon Darkbeard', 'Tween Safe if have Items', 'Auto Chest Hop', 'Use Method Teleport'
--   Strings : 'Value Collect Chest to Hop', 'Darkbeard', 'Attack Darkbeard', 'Fist of Darkness', 'Summon Darkbeard'
    [15212] = function(_, _, _, _)
        return function(_, _)
            local m = _[1]
            local u = _[2]
            return function()
                if not (StackFarmOther) then
                    return
                end
                local _ = Settings["Value Collect Chest to Hop"] or 20
                if CheckNameBoss("Darkbeard") then
                    if Settings["Attack Darkbeard"] then
                        m[6][m[5]] = _
                        return
                    end
                end
                if DetectItemPlr("Fist of Darkness") then
                    if Settings["Summon Darkbeard"] then
                        m[6][m[5]] = _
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
                if not (SummonPending()) then
                    if m[6][m[5]] then
                        if m[6][m[5]] >= _ then
                            if Settings["Auto Chest Hop"] then
                                HopServer(nil, SummonPending)
                                return
                            end
                        end
                    end
                end
                _ = GetNearestChest()
                if _ then
                    m[6][m[5]] += 1
                    local m
                    repeat
                        task.wait()
                        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - _.Position).Magnitude <= 5 then
                            if m then
                                if tick() - m >= 5 then
                                    Instance.new("IntValue", _).Name = "Ignored"
                                    wait(0.1)
                                end
                            else
                                m = tick()
                            end
                            if not (Settings["Use Method Teleport"]) then
                                local m, B = game, game
                                m:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, B)
                                wait()
                                B, m = game, game
                                B:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, m)
                            end
                            TweenManager.CancelCurrent()
                        else
                        end
                        if Settings["Use Method Teleport"] then
                            u.Character.HumanoidRootPart.CFrame = _.CFrame
                            TweenManager.CancelCurrent()
                        else
                            toTarget(_.CFrame, true)
                        end
                    until (if _ then not _.Parent else not _) or not Settings["Auto Chest"] or _:GetAttribute("IsDisabled") or _:FindFirstChild("Ignored") or not _:FindFirstChild("TouchInterest") or not StackFarmOther
                else
                    local _ = PathFindChest()
                    if _ then
                        toTarget(_.Part.CFrame)
                        if (_.Part.Position - u.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                            Instance.new("IntValue", _).Name = "Ignored"
                        end
                    else
                        for _, _ in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                            if _:FindFirstChild("Ignored") then
                                _:FindFirstChild("Ignored"):Destroy()
                            end
                        end
                    end
                end
            end
        end
    end,

-- [40/132] [114] | Remote Config / Schema API | 105 tokens
--   Strings : '%s/schema/delete?authId=%s&userId=%s', 'DELETE'
    [114] = function(_, _, _, _)
        return function(_)
            return function(m, u)
                pcall(function()
                    local B, y = request, {}
                    y.Url, y.Method = string.format("%s/schema/delete?authId=%s&userId=%s", _[1], _[2]:UrlEncode(m), _[2]:UrlEncode(u)), "DELETE"
                    B(y)
                end)
                wait(0.5)
                return UploadSchemaToWeb(m, u)
            end
        end
    end,

-- [41/132] [654] | Kitsune Island / Azure Ember | 329 tokens
--   Settings: 'ESP Fruit'
--   Strings : 'Handle', 'IntValue', 'Ignored', 'Leopard Fruit', 'Dragon (East) Fruit'
    [654] = function(_, _, _)
        return function(_, _, _, _, m, m)
            return function()
                local m = GetEspFruit()
                if not m then
                    return
                end
                local u = GetFruitName(m)
                local B = m:FindFirstChild("Handle")
                if not B then
                    return
                end
                local y = Instance.new("IntValue")
                y.Name = "Ignored"
                y.Parent = B
                local J = ({["Leopard Fruit"] = Color3.fromRGB(255, 170, 0), ["Dragon (East) Fruit"] = Color3.fromRGB(255, 0, 0), ["Dragon (West) Fruit"] = Color3.fromRGB(255, 80, 80), ["Kitsune Fruit"] = Color3.fromRGB(200, 100, 255), ["Spirit Fruit"] = Color3.fromRGB(120, 200, 255), ["Venom Fruit"] = Color3.fromRGB(180, 60, 200), ["Dough Fruit"] = Color3.fromRGB(255, 220, 180), ["Light Fruit"] = Color3.fromRGB(255, 255, 150)})[u] or Color3.fromRGB(255, 255, 255)
                if not (pcall(CreateEspLabel, B, J, function(J)
                    local O = " [" .. math.round(_[1]:DistanceFromCharacter(J)) .. "m]"
                    return u .. O
                end, function()
                    return m.Parent and B.Parent and Settings["ESP Fruit"]
                end, function()
                    if y.Parent then
                        y:Destroy()
                    end
                end, true)) then
                    y:Destroy()
                end
            end
        end
    end,

-- [42/132] [4228] | General Helper | 113 tokens
--   Strings : 'HumanoidRootPart'
    [4228] = function(_, _, _, _)
        return function(_)
            return function(_)
                if (Vector3.new(0, _:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 175 then
                    toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
                else
                    toTarget(CFrame.new(_.HumanoidRootPart.Position.X, 140, _.HumanoidRootPart.Position.Z))
                end
            end
        end
    end,

-- [43/132] [3596] | Leviathan / Sea Event | 433 tokens
--   Strings : 'FrozenHeart', 'Harpooned', 'Banana Cat Hub', 'Successfully Fire Shoot Heart Leviathan', 'TweenService'
    [3596] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                if workspace.Map:FindFirstChild("FrozenHeart") then
                    if workspace.Map.FrozenHeart.Inside:GetAttribute("Harpooned") then
                        B[6][B[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Successfully Fire Shoot Heart Leviathan", ShowTime = 5})
                        wait(5)
                    else
                        local _ = checkboatBeastHunter()
                        NoclipBoat(_)
                        local B, y = game:service("TweenService"), CFrame.new(workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.X, _.WorldPivot.Y, workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.Z) * CFrame.new(0, 0, 300) * CFrame.Angles(0, 6.283185307179586, 0)
                        if (y.Position - _.VehicleSeat.Position).Magnitude > 5 then
                            if m.Character.Humanoid.SeatPart and m.Character.Humanoid.SeatPart.Name == "VehicleSeat" then
                                local J = TweenInfo.new((y.Position - _.VehicleSeat.Position).Magnitude / 150, Enum.EasingStyle.Quad)
                                local O = B:Create(_.VehicleSeat, J, {CFrame = y})
                                O:Play()
                                O.Completed:wait()
                                wait(1)
                                u(_, workspace.Map:FindFirstChild("FrozenHeart").Inside.Position)
                            else
                                toTarget(_.VehicleSeat.CFrame)
                            end
                        elseif m.Character.Humanoid.SeatPart and m.Character.Humanoid.SeatPart.Parent.Name == "Harpoon" then
                            local m = {[1] = "FireHarpoon", [2] = 0.7853981633974483, [3] = 4.4342573293783646E-4,
                            [4] = _.Harpoon, [5] = workspace:GetServerTimeNow()}
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(m))
                        else
                            toTarget(_.Harpoon.Seat.CFrame)
                        end
                    end
                end
            end
        end
    end,

-- [44/132] [11933] | Leviathan / Sea Event | 1128 tokens
--   Settings: 'Auto Destroy IDK', 'Webhook Find Leviathan', 'Auto Buy Boat Beast Hunter', 'Will Back When over 10km', 'Auto Find Leviathan'
--   Remotes : 'BuyBoat'
--   Strings : 'Auto Destroy IDK', 'Frozen Dimension', 'Banana Cat Hub', 'Frozen Dimension Spawned', 'Webhook Find Leviathan'
    [11933] = function(_, _, _, _, _)
        return function(_, _, m)
            local m = _[1]
            local u = _[2]
            return function()
                if Settings["Auto Destroy IDK"] then
                    if getgenv().DesIdk then
                        getgenv().DesIdk2 = true
                        return
                    end
                end
                if Settings["Auto Destroy IDK"] then
                    if getgenv().DesIdk2 then
                        toTarget(getgenv().OldBoat.VehicleSeat.CFrame)
                        if m.Character.Humanoid.Sit then
                            getgenv().DesIdk2 = false
                        end
                        return
                    end
                end
                local _ = checkboatFind()
                if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
                    if getgenv().TweenBoat then
                        getgenv().TweenBoat:Pause()
                        getgenv().TweenBoat:Cancel()
                    end
                    if getgenv().TweenBoatBack then
                        getgenv().TweenBoatBack:Pause()
                        getgenv().TweenBoatBack:Cancel()
                    end
                    u[6][u[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Frozen Dimension Spawned", ShowTime = 5})
                    if getgenv().RespawnLeviathan then
                        if Settings["Webhook Find Leviathan"] then
                            getgenv().RespawnLeviathan = false
                            WebhookFindLeviathan()
                        end
                    end
                    wait(5)
                else
                    getgenv().RespawnLeviathan = true
                    local u = checkboat()
                    if if u then not u else Settings["Auto Buy Boat Beast Hunter"] then
                        local B = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                        if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                            if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                                if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
                                    m.Character.Humanoid.Health = 0
                                    return
                                end
                            end
                            toTarget(B)
                        else
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "Beast Hunter")
                            wait(3)
                        end
                    elseif _ then
                        getgenv().noclip = false
                        local B, y = _.VehicleSeat.Position.Y, 150
                        local J = CFrame.new(-118834.515625, B, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                        CFrame.new(-32975.9921875, B, 25963.7109375)
                        local O, F = if Settings["Will Back When over 10km"] then if DistanceFindLeviathan() >= 12000 then true else if DistanceFindLeviathan() <= 4800 then false else false else false, _.VehicleSeat:FindFirstChild("BodyVelocity")
                        local t = F and F.MaxForce
                        if F then
                            F.MaxForce = Vector3.new(0.0, 0.0, 0.0)
                            F.Velocity = Vector3.new(0.0, 0.0, 0.0)
                        end
                        local V = false
                        while true do
                            task.wait(0.5)
                            NoclipBoat(_)
                            if m.Character:FindFirstChild("HumanoidRootPart") and m.Character:FindFirstChild("Humanoid") then
                                local a, P, T = next, m.Character:GetDescendants()
                                for G, G in a, P, T do
                                    if G:IsA("MeshPart") then
                                        if G.CanCollide then
                                            G.CanCollide = false
                                        end
                                    elseif G:IsA("Part") then
                                        if G.CanCollide then
                                            G.CanCollide = false
                                        end
                                    end
                                end
                            end
                            B = _.VehicleSeat.Position.Y
                            local a
                            if (if V then not V else DetectSeaEventDodge(true)) and B < 500 then
                                J = CFrame.new(-118834.515625, B + 200, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                                V, a = true, CFrame.new(-32975.9921875, B + 200, 25963.7109375)
                            else
                                if V and not DetectSeaEventDodge(true) then
                                    J = CFrame.new(-118834.515625, B, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                                    V, a = false, CFrame.new(-32975.9921875, B, 25963.7109375)
                                else
                                    J = CFrame.new(-118834.515625, B, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                                    a = CFrame.new(-32975.9921875, B, 25963.7109375)
                                end
                            end
                            if Settings["Will Back When over 10km"] then
                                O = if DistanceFindLeviathan() >= 10000 then true else if DistanceFindLeviathan() <= 4800 then false else O
                                if O then
                                    manageTween(_.VehicleSeat, a, y, "TweenBoatBack")
                                end
                            else
                            end
                            if O then
                                if not (Settings["Will Back When over 10km"]) then
                                    manageTween(_.VehicleSeat, J, y, "TweenBoat")
                                end
                            else
                                manageTween(_.VehicleSeat, J, y, "TweenBoat")
                            end
                            local B = Settings["Auto Find Leviathan"]
                            local y = (if B then not m.Character.Humanoid.Sit else not B) or game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") or Settings["Auto Destroy IDK"] and getgenv().DesIdk
                            if y then
                                break
                            end
                        end
                        if F then
                            if t then
                                F.MaxForce = t
                            end
                        end
                        getgenv().OldBoat = _
                        if getgenv().TweenBoat then
                            getgenv().TweenBoat:Pause()
                            getgenv().TweenBoat:Cancel()
                        end
                        if getgenv().TweenBoatBack then
                            getgenv().TweenBoatBack:Pause()
                            getgenv().TweenBoatBack:Cancel()
                        end
                    elseif u then
                        if Settings["Auto Buy Boat Beast Hunter"] then
                            if not (m.Character.Humanoid.Sit) then
                                toTarget(u.VehicleSeat.CFrame)
                            end
                        end
                    end
                end
            end
        end
    end,

-- [45/132] [10573] | Prehistoric Island / Dragon Event | 720 tokens
--   Settings: 'Will Back When over 10km', 'Auto Find Prehistoric Island', 'Webhook Find Prehistoric Island'
--   Remotes : 'BuyBoat'
--   Strings : 'PrehistoricIsland', 'Tiki', 'BuyBoat', 'PirateBrigade', 'Will Back When over 10km'
    [10573] = function(_, _)
        return function(_, _, _, m, m)
            local m = _[1]
            local u = _[2]
            return function()
                local _ = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                if (if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                    getgenv().RespawnVolcano = true
                    local _ = checkboat()
                    local B = if _ then _ and m:DistanceFromCharacter(_.VehicleSeat.Position) >= 4000 else not _
                    if B then
                        local B = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                        if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                            if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                                if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
                                    m.Character.Humanoid.Health = 0
                                    return
                                end
                            end
                            toTarget(B)
                        else
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                            wait(3)
                        end
                    elseif m.Character.Humanoid.Sit then
                        local B, y, J = CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999), CFrame.new(-32975.9921875, 160, 25963.7109375), if Settings["Will Back When over 10km"] then if DistanceFindLeviathan() >= 12000 then true else if DistanceFindLeviathan() <= 4800 then false else false else false
                        while true do
                            task.wait(0.5)
                            NoclipBoat(_)
                            if Settings["Will Back When over 10km"] then
                                J = if DistanceFindLeviathan() >= 10000 then true else if DistanceFindLeviathan() <= 4800 then false else J
                                if J then
                                    manageTween(_.VehicleSeat, y, 150, "TweenBoatBack")
                                end
                            else
                            end
                            if if J then not Settings["Will Back When over 10km"] else not J then
                                manageTween(_.VehicleSeat, B, 150, "TweenBoat")
                            end
                            local B = Settings["Auto Find Prehistoric Island"]
                            local y = if B then not m.Character.Humanoid.Sit else not B
                            if y or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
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
                        toTarget(_.VehicleSeat.CFrame)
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
                    u[6][u[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Prehistoric Island Spawned", ShowTime = 5})
                    ToggleAutoFindPrehistoricIsland:SetStage(false)
                    wait(5)
                end
            end
        end
    end,

-- [46/132] [8973] | General Helper | 128 tokens
    [8973] = function(_, m, m, m, m)
        return function(m, m, u, u)
            local u = m[1]
            return function()
                local m, B, y = {}, pairs, table.pack(game:GetService("Players"):GetChildren())
                for J, J in B(table.unpack(y, 1, y.n)) do
                    if J.Name ~= u.Name then
                        if not (table.find(m, J.Name)) then
                            table.insert(m, J.Name)
                        end
                    end
                end
                return m
            end
        end
    end,

-- [47/132] [125] | General Helper | 147 tokens
--   Settings: 'Skill '
--   Strings : 'Skill ', ' ', 'Set Delay '
    [125] = function(_, _, _, _, _)
        return function(_)
            return function(_, m)
                local u = {}
                for B, B in ipairs(m) do
                    u[B] = {Title = B, KeyName = B, Min = 0, Max = 5, Default = Settings["Skill " .. B .. " " .. _] or 0.5,
                    Precise = true}
                end
                HoldSkillsSection.CreateDropdown({Title = "Set Delay " .. _, List = u, Slider = true}, function(m, m)
                    if m then
                        if m.KeyName then
                            SaveSettings("Skill " .. m.KeyName .. " " .. _, m.Default)
                        end
                    end
                end)
            end
        end
    end,

-- [48/132] [59] | General Helper | 282 tokens
--   Strings : 'HumanoidRootPart', 'NPCLoaded', 'NPCReady'
    [59] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            return function(_)
                local u = m.Character and m.Character:FindFirstChild("HumanoidRootPart")
                if not (u) then
                    return
                end
                local m, B, y, J = {}, next, NPCManager.getNPCsByName(_)
                for O, O in B, y, J do
                    m[#m + 1] = O._modelState and O._modelState._instance
                end
                local B, J, O, F = next, {workspace.NPCs:GetChildren(), game:GetService("ReplicatedStorage").NPCs:GetChildren(),
                m}, 1 / 0
                for m, m in B, J, nil do
                    for B, B in next, m, nil do
                        if B:GetAttribute("NPCLoaded") then
                            if B:GetAttribute("NPCReady") then
                                if B.Name == _ then
                                    if B:FindFirstChild("HumanoidRootPart") then
                                        y = (u.Position - B.HumanoidRootPart.Position).Magnitude
                                        if y < O then
                                            O, F = y, B
                                        else
                                        end
                                    else
                                    end
                                else
                                end
                            else
                            end
                        else
                        end
                    end
                end
                if not (F) then
                    return NPCManager.getNPCsByName(_)[1]._modelState._instance
                end
                return F, O
            end
        end
    end,

-- [49/132] [15045] | General Helper | 500 tokens
--   Settings: 'Select Mob', 'Select Weapon', 'Kill Mob'
--   Strings : 'Select Mob', ' %pLv. %d+%p', 'Select Weapon', 'Blox Fruit', 'Kill Mob'
    [15045] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            local u = _[2]
            return function()
                if not (StackFarmOther) then
                    return
                end
                local _ = {}
                for B, y in next, Settings["Select Mob"], nil do
                    y = B:gsub(" %pLv. %d+%p", "")
                    table.insert(_, y)
                end
                local B = DetectMob(_)
                if B then
                    while true do
                        task.wait()
                        sizepart(B)
                        BringMob(B)
                        UsedualFlock()
                        ClickM1(B)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        local y = IsMobAlive(B)
                        if (if y then not Settings["Kill Mob"] else not y) or not StackFarmOther then
                            break
                        end
                    end
                elseif typeof(_) == "table" then
                    if#m[6][m[5]] >= #_ then
                        m[6][m[5]] = {}
                        return
                    end
                    local B = DetectPartSpawnMob(DetectNameTablePart(_))
                    if B then
                        table.insert(m[6][m[5]], DetectNameTablePart(_))
                        while true do
                            wait()
                            toTarget(B.CFrame * CFrame.new(0, 60, 0))
                            local m, y = B.Position, u.Character.HumanoidRootPart
                            if (m - y.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Kill Mob"] then
                                break
                            end
                        end
                        wait(1)
                    end
                else
                    local m = DetectPartSpawnMob(_, true)
                    if m then
                        Instance.new("IntValue", m).Name = "Ignored"
                        while true do
                            wait()
                            toTarget(m.CFrame * CFrame.new(0, 60, 0))
                            local B, y = m.Position, u.Character.HumanoidRootPart
                            if (B - y.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Kill Mob"] then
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
    end,

-- [50/132] [8188] | ESP / Visuals | 169 tokens
--   Settings: 'ESP Berry'
--   Strings : 'IntValue', 'Ignored', ' (', ')', 'ESP Berry'
    [8188] = function(_, _, _)
        return function(_, m)
            return function()
                local m, u = DetectBerryESP()
                if m then
                    local B = Instance.new("IntValue", m.Parent)
                    B.Name = "Ignored"
                    if not (pcall(CreateEspLabel, m.Parent.WorldPivot.Position, Color3.fromRGB(255, 255, 255), function(y)
                        local J = " (" .. math.round(_[1]:DistanceFromCharacter(y)) .. ")"
                        return u .. J
                    end, function()
                        return m.Parent and Settings["ESP Berry"] and DetectBerryCFrame(m:GetAttributes())
                    end, function()
                        if B.Parent then
                            B:Destroy()
                        end
                    end)) then
                        B:Destroy()
                    end
                end
            end
        end
    end,

-- [51/132] [7725] | Weapon Upgrade | 1865 tokens
--   Settings: 'Select Weapon', 'Auto Upgrade Race V2-V3'
--   Remotes : 'Alchemist', 'Wenlocktoad', 'LoadFruit', 'EnablePvp'
--   Strings : ' V3', 'Banana Cat Hub', 'Done V3', 'TravelDressrosa', ' V1'
    [7725] = function(_, _, _)
        return function(_)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            return function()
                local _ = CheckRace()
                if _ == " V3" then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done V3", ShowTime = 5})
                    wait(5)
                    return
                end
                if game.PlaceId ~= getgenv().CheckPlaceId2 then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
                    return
                end
                if _ == " V1" then
                    if u.Data.Beli.Value < 500000 then
                        m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Beli >= 500k", ShowTime = 5})
                        wait(5)
                        return
                    end
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
                    elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
                        if DetectItemPlr("Flower 1") then
                            if DetectItemPlr("Flower 2") then
                                if not (DetectItemPlr("Flower 3")) then
                                    local O = DetectMob("Swan Pirate")
                                    if O then
                                        while true do
                                            task.wait()
                                            sizepart(O)
                                            BringMob(O)
                                            UsedualFlock()
                                            ClickM1(O)
                                            if Settings["Select Weapon"] == "Blox Fruit" then
                                                toTarget(CFrame.new(O.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                            else
                                                toTarget(CFrame.new(O.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                            end
                                            local F = IsMobAlive(O)
                                            if if F then not Settings["Auto Upgrade Race V2-V3"] else not F then
                                                break
                                            end
                                        end
                                    else
                                        local O = "Swan Pirate"
                                        if typeof(O) == "table" then
                                            if#B[6][B[5]] >= 11 then
                                                B[6][B[5]] = {}
                                                return
                                            end
                                            local F = DetectPartSpawnMob(DetectNameTablePart(O))
                                            if F then
                                                table.insert(B[6][B[5]], DetectNameTablePart(O))
                                                while true do
                                                    wait()
                                                    toTarget(F.CFrame * CFrame.new(0, 60, 0))
                                                    local B, t = F.Position, u.Character.HumanoidRootPart
                                                    if (B - t.Position).Magnitude <= 100 or DetectMob(O) or not Settings["Auto Upgrade Race V2-V3"] then
                                                        break
                                                    end
                                                end
                                                wait(1)
                                            end
                                        else
                                            local B = DetectPartSpawnMob(O, true)
                                            if B then
                                                Instance.new("IntValue", B).Name = "Ignored"
                                                while true do
                                                    wait()
                                                    toTarget(B.CFrame * CFrame.new(0, 60, 0))
                                                    local F, t = B.Position, u.Character.HumanoidRootPart
                                                    if (F - t.Position).Magnitude <= 100 or DetectMob(O) or not Settings["Auto Upgrade Race V2-V3"] then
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
                        if (CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position - u.Character.HumanoidRootPart.Position).Magnitude < 8 then
                            toTarget(CFrame.new(-2777.6001, 72.9661407, -3571.42285))
                        else
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Alchemist", "3")
                        end
                    else
                        AutoQuestBarito()
                    end
                else
                    local B = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
                    if B == 0 then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
                        return
                    elseif B == 2 then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
                        return
                    elseif B == -1 then
                        m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Beli >= 2m", ShowTime = 5})
                        wait(5)
                        return
                    end
                    B = game:GetService("Players").LocalPlayer.Data.Race.Value .. _
                    if B == "Human V2" then
                        local _ = table.find(BlBossHuman, "Jeremy")
                        local O, F = if _ then not _ else CheckNameBoss("Jeremy")
                        if O then
                            F = O
                        else
                            _ = table.find(BlBossHuman, "Orbitus")
                            F = if _ then not _ else CheckNameBoss("Orbitus")
                        end
                        O = nil
                        if F then
                            O = F
                        else
                            _ = table.find(BlBossHuman, "Diamond")
                            O = if _ then not _ else CheckNameBoss("Diamond")
                        end
                        if O then
                            _ = CheckNameBoss(O.Name)
                            if _ then
                                repeat
                                    task.wait()
                                    sizepart(_)
                                    UsedualFlock()
                                    ClickM1(_)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                until not IsMobAlive(_)
                                if not (table.find(BlBossHuman, O.Name)) then
                                    table.insert(BlBossHuman, O.Name)
                                end
                            end
                        else
                            m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Waiting Boss Spawn", ShowTime = 5})
                            wait(5)
                        end
                    elseif B == "Mink V2" then
                        AutoMinkV2()
                    elseif B == "Cyborg V2" then
                        if not (CheckFruitplr()) then
                            if TakeFruitInventory(true) then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
                            end
                        end
                    elseif B == "Fishman V2" then
                        AutoFishV2()
                    elseif B == "Skypiea V2" then
                        local _ = DetectPlayerAngel()
                        if _ then
                            table.insert(y, _.Name)
                            local m = tick()
                            repeat
                                wait()
                                spawn(function()
                                    if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
                                    end
                                end)
                                spawn(function()
                                    getgenv().AimPos = CFrame.new(_.Character.HumanoidRootPart.CFrame.p, _.Character.HumanoidRootPart.Position + _.Character.HumanoidRootPart.Velocity / 1.2)
                                    if u:DistanceFromCharacter(_.Character.HumanoidRootPart.Position) < 50 then
                                        u.Character.HumanoidRootPart.CFrame = _.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                                    else
                                        toTarget(_.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                                    end
                                end)
                                spawn(function()
                                    if u:DistanceFromCharacter(_.Character.HumanoidRootPart.Position) < 50 then
                                        AutoAllSkill(true)
                                    end
                                end)
                            until tick() - m >= 70 or not _.Character or not _.Character.Parent or _.Character.Humanoid.Health == 0 or CheckSafezone(_.Character) or CheckPlayercantAttack(_.Character) or not Settings["Auto Upgrade Race V2-V3"]
                        else
                            HopServer()
                            wait(5)
                        end
                    elseif B == "Ghoul V2" then
                        local _ = DetectPlayerGhoul()
                        if _ then
                            table.insert(J, _.Name)
                            local m = tick()
                            repeat
                                wait()
                                spawn(function()
                                    if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
                                    end
                                end)
                                spawn(function()
                                    getgenv().AimPos = CFrame.new(_.Character.HumanoidRootPart.CFrame.p, _.Character.HumanoidRootPart.Position + _.Character.HumanoidRootPart.Velocity / 1.2)
                                    if u:DistanceFromCharacter(_.Character.HumanoidRootPart.Position) < 50 then
                                        u.Character.HumanoidRootPart.CFrame = _.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                                    else
                                        toTarget(_.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                                    end
                                end)
                                spawn(function()
                                    if u:DistanceFromCharacter(_.Character.HumanoidRootPart.Position) < 50 then
                                        AutoAllSkill(true)
                                    end
                                end)
                            until tick() - m >= 70 or not _.Character or not _.Character.Parent or _.Character.Humanoid.Health == 0 or CheckSafezone(_.Character) or CheckPlayercantAttack(_.Character) or not Settings["Auto Upgrade Race V2-V3"]
                        else
                            HopServer()
                            wait(5)
                        end
                    end
                end
            end
        end
    end,

-- [52/132] [109] | General Helper | 121 tokens
--   Strings : 'BasePart', 'IgnoreInTracking'
    [109] = function(_, _, _, _)
        return function(_, _, _)
            return function(_)
                local m, u
                for B, y in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
                    if y:IsA("BasePart") then
                        if y:GetAttribute("IgnoreInTracking") then
                        else
                            B = (y.Position - _).Magnitude
                            if m then
                                if B < m then
                                    m, u = B, y
                                else
                                end
                            else
                                m, u = B, y
                            end
                        end
                    else
                    end
                end
                return u
            end
        end
    end,

-- [53/132] [6488] | Kitsune Island / Azure Ember | 1097 tokens
--   Settings: 'Use Click M1 Fruit For Sea Event', 'Use Dragonstorm For Sea Event', 'Use Click M1 Skull Guitar For Sea Event', 'Auto Change Dragonstorm With Skull Guitar', 'Auto Destroy IDK', 'Webhook Destroy IDK'
--   Strings : 'I DONT KNOW', 'Terrorshark', 'HumanoidRootPart', 'Humanoid', 'Use Click M1 Fruit For Sea Event'
    [6488] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                local _ = StatusCheckLeviathan()
                if _ == "I DONT KNOW" then
                    getgenv().WebhookIDK = true
                    local _ = DetectSeaEvents(true)
                    local u = not _
                    if u then
                        getgenv().PathSeaBeast = false
                        getgenv().PathTerrorshark = false
                        getgenv().PathSpinBoat = false
                    else
                        getgenv().DesIdk = true
                        if getgenv().TweenBoat then
                            getgenv().TweenBoat:Pause()
                            getgenv().TweenBoat:Cancel()
                        end
                        if _.Name == "Terrorshark" then
                            getgenv().PathTerrorshark = _
                        end
                        getgenv().PathSpinBoat = _
                        repeat
                            task.wait()
                            local B, y = _:FindFirstChild("HumanoidRootPart"), _:FindFirstChildWhichIsA("Humanoid")
                            local J
                            if Settings["Use Click M1 Fruit For Sea Event"] then
                                if Settings["Use Dragonstorm For Sea Event"] then
                                else
                                    if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
                                        if B then
                                            if y then
                                                if y.Health > 0 then
                                                    local O = B.CFrame.LookVector * Vector3.new(1, 0, 1)
                                                    J = CFrame.new(B.Position + Vector3.new(0, 17.39, 0) + (O.Magnitude > 0.01 and O.Unit or Vector3.new(0, 0, -1)) * 4.66)
                                                else
                                                end
                                            else
                                            end
                                        else
                                        end
                                    else
                                    end
                                end
                            else
                            end
                            local O = J
                            local F = _:FindFirstChild("Engine") and _:FindFirstChild("Health") and not Settings["Use Dragonstorm For Sea Event"] and not Settings["Use Click M1 Skull Guitar For Sea Event"]
                            spawn(function()
                                TeleportSeaEvents(_, O, F)
                            end)
                            if _:FindFirstChildWhichIsA("Humanoid") then
                                if Settings["Use Dragonstorm For Sea Event"] then
                                    if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                                        B = NameWeapon("Gun")
                                        if if B then NameWeapon("Gun") ~= "Dragonstorm" else not B then
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                                        end
                                    end
                                    equiptool(NameWeapon("Gun"))
                                    SpamGunDragonStorm(_.HumanoidRootPart)
                                    if m:DistanceFromCharacter(_.HumanoidRootPart.Position) < 400 then
                                        UseSkillGun()
                                    end
                                elseif Settings["Use Click M1 Fruit For Sea Event"] then
                                    equiptool(NameWeapon("Blox Fruit"))
                                    y = NameWeapon("Blox Fruit")
                                    if m.Character:FindFirstChild(y) then
                                        if m.Character[y]:FindFirstChild("LeftClickRemote") then
                                            getgenv().UseFruitM1(_, nil, J)
                                        end
                                    end
                                else
                                    UsedualFlock()
                                    ClickM1(_, true)
                                end
                            else
                                local B = _:FindFirstChild("HumanoidRootPart") or _:FindFirstChild("Engine")
                                if _.Name == "SeaBeast1" then
                                    getgenv().PathSeaBeast = _
                                    getgenv().AimPos = CFrame.new(B.Position.X, 40, B.Position.Z)
                                else
                                    getgenv().AimPos = F and CFrame.new(B.Position.X, math.max(B.Position.Y + 10, 8), B.Position.Z) or CFrame.new(m.Character.HumanoidRootPart.Position.X, -58, m.Character.HumanoidRootPart.Position.Z)
                                end
                                if Settings["Use Dragonstorm For Sea Event"] and _.Name ~= "SeaBeast1" then
                                    if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                                        local y = NameWeapon("Gun")
                                        if if y then NameWeapon("Gun") ~= "Dragonstorm" else not y then
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                                        end
                                    end
                                    equiptool(NameWeapon("Gun"))
                                    SpamGunDragonStorm(B)
                                    if m:DistanceFromCharacter(B.Position) < 400 then
                                        UseSkillGun()
                                    end
                                elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
                                    if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                                        local y = NameWeapon("Gun")
                                        if if y then NameWeapon("Gun") ~= "Skull Guitar" else not y then
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Skull Guitar"}))
                                        end
                                    end
                                    equiptool(NameWeapon("Gun"))
                                    SpamGunSkullGuitar(B)
                                    if m:DistanceFromCharacter(B.Position) < 400 then
                                        UseSkillGun()
                                    end
                                elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" and _.Name == "SeaBeast1" then
                                    equiptool(NameWeapon("Blox Fruit"))
                                    local y = NameWeapon("Blox Fruit")
                                    if m.Character:FindFirstChild(y) then
                                        if m.Character[y]:FindFirstChild("LeftClickRemote") then
                                            getgenv().UseFruitM1(_)
                                        end
                                    end
                                elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" then
                                    if m:DistanceFromCharacter(B.Position) < 400 then
                                        AutoAllSkill()
                                    end
                                elseif m:DistanceFromCharacter(B.Position) < 400 then
                                    AutoUseSkillSeabeast()
                                end
                            end
                        until u or not _.Parent or not Settings["Auto Destroy IDK"] or _:FindFirstChild("Health") and _.Health.Value == 0 or _:FindFirstChildWhichIsA("Humanoid") and _.Humanoid.Health == 0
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
        end
    end,

-- [54/132] [1206] | Kitsune Island / Azure Ember | 83 tokens
--   Settings: 'Values Azure Ember'
--   Strings : 'Azure Ember', 'Values Azure Ember', 'RF/KitsuneStatuePray'
    [1206] = function(_, _)
        return function(_)
            return function()
                if CheckCountItem("Azure Ember", tonumber(Settings["Values Azure Ember"])) then
                    if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
                        wait(5)
                    end
                end
            end
        end
    end,

-- [55/132] [57] | Cyborg / Law Raid | 738 tokens
--   Settings: 'Bring Mob', 'Bring Mob Count'
--   Strings : 'Bring Mob', 'Cyborg', 'RaceTransformed', 'Ignored', 'Bring Mob Count'
    [57] = function(_, m, m)
        return function(m, m)
            local u = m[1]
            local B = m[2]
            local y = m[3]
            return function(m)
                if not (Settings["Bring Mob"]) then
                    return
                end
                if m then
                    if u[6][u[5]] ~= m then
                        u[6][u[5]] = m
                        B[6][B[5]] = DetectPartMobBring(m.Name, m, true).CFrame
                        if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
                            if y.Character:FindFirstChild("RaceTransformed") then
                                if y.Character.RaceTransformed.Value then
                                    B[6][B[5]] = getcenter(m.Name)
                                end
                            end
                        end
                        DeleteIgnoredMob()
                    end
                end
                if DaBringMob then
                    delay(0.1, function()
                        getgenv().DaBringMob = false
                    end)
                    return
                end
                local u = {}
                if not (m:FindFirstChild("Ignored")) then
                    table.insert(u, m)
                end
                local J = Settings["Bring Mob Count"] or 2
                local O, F = if J > 2 then 350 else 200
                if game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg" then
                    if y.Character:FindFirstChild("RaceTransformed") then
                        if y.Character.RaceTransformed.Value then
                            local t, V = 300, 6
                            O, F = t, V
                        else
                            F = J
                        end
                    else
                        F = J
                    end
                else
                    F = J
                end
                local t, V = pairs, table.pack(workspace.Enemies:GetChildren())
                for a, a in t(table.unpack(V, 1, V.n)) do
                    if a ~= m then
                        if a.Name == m.Name then
                            if not (a:FindFirstChild("Ignored")) then
                                if IsMobAlive(a) then
                                    if isnetworkowner2(a.HumanoidRootPart) then
                                        J = (a.HumanoidRootPart.Position - B[6][B[5]].Position).Magnitude
                                        if J <= O then
                                            if#u < F then
                                                table.insert(u, a)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if B[6][B[5]] and (y.Character.HumanoidRootPart.Position - m.HumanoidRootPart.Position).Magnitude <= 50 and isnetworkowner2(y.Character.HumanoidRootPart) then
                    if#u >= 2 then
                        J = pairs
                        for _, _ in J(u) do
                            sizepart(_)
                            if isnetworkowner2(_.HumanoidRootPart) then
                                HoldMob(_, B[6][B[5]] * CFrame.new((math.random() - 0.5) * 0.1, 0, (math.random() - 0.5) * 0.1))
                                task.spawn(function()
                                    local u = _.Humanoid.Health
                                    task.wait(2.2)
                                    if _.Humanoid.Health == u then
                                        if not (_:FindFirstChild("Ignored")) then
                                            ReleaseMob(_)
                                            _.HumanoidRootPart.CFrame = _.WorldPivot
                                            Instance.new("IntValue", _).Name = "Ignored"
                                            task.wait(0.3)
                                        end
                                    end
                                end)
                            else
                                ReleaseMob(_)
                                _.HumanoidRootPart.CFrame = _.WorldPivot
                                Instance.new("IntValue", _).Name = "Ignored"
                                task.wait(0.3)
                            end
                            getgenv().DaBringMob = true
                        end
                    end
                    FreezeMob(m, 1000000)
                end
            end
        end
    end,

-- [56/132] [14597] | Tushita / CDK | 369 tokens
--   Settings: 'Select Weapon', 'Auto Tushita'
--   Remotes : 'TushitaProgress'
--   Strings : 'Remotes', 'CommF_', 'TushitaProgress', 'Longma', 'Select Weapon'
    [14597] = function(_, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            return function()
                local _ = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
                local B = _:InvokeServer("TushitaProgress")
                if B.OpenedDoor then
                    if CheckNameBoss("Longma") then
                        local B = CheckNameBoss("Longma")
                        if B then
                            while true do
                                task.wait()
                                sizepart(B)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                UsedualFlock()
                                ClickM1(B)
                                local y = IsMobAlive(B)
                                if if y then not Settings["Auto Tushita"] else not y then
                                    break
                                end
                            end
                        end
                    end
                else
                    local B = GetHitBoxTouch()
                    if not (B) then
                        toTarget((CFrame.new(5677.541015625, 28.533447265625, 357.9483642578125)))
                        return
                    end
                    if B:FindFirstChild("TouchInterest") then
                        local y = m.Character:FindFirstChild("Holy Torch")
                        if if y then not y else not m.Backpack:FindFirstChild("Holy Torch") then
                            toTarget(B.CFrame)
                        else
                            equiptool("Holy Torch")
                            if checkTorch() then
                                for m = 1, 5, 1 do
                                    _:InvokeServer("TushitaProgress", "Torch", m)
                                end
                                wait(2)
                            end
                        end
                    else
                        u[6][u[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Rip Indra Dont Spawn", ShowTime = 5})
                        wait(5)
                    end
                end
            end
        end
    end,

-- [57/132] [889] | Race V4 Trial | 180 tokens
--   Strings : 'FishmanTrial', 'Trial of Water', 'SeaBeast', 'HumanoidRootPart'
    [889] = function(_, _, _, _)
        return function(_, _)
            return function()
                if not (game.Workspace.Map:FindFirstChild("FishmanTrial")) then
                    return
                end
                local _ = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") else nil
                if _ then
                    local m, u, B = next, game:GetService("Workspace").SeaBeasts:GetChildren()
                    for y, y in m, u, B do
                        if string.find(y.Name, "SeaBeast") then
                            if y:FindFirstChild("HumanoidRootPart") then
                                if (y.HumanoidRootPart.Position - _.Position).Magnitude <= 1500 then
                                    if y.Health.Value > 0 then
                                        return y
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [58/132] [18] | Chest Collector | 126 tokens
--   Strings : 'Chest'
    [18] = function(_, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                local _, u, B = pairs, m.Backpack
                for y, y in _(u:GetChildren()) do
                    B = if string.find(y.Name, "Chest") then y else B
                end
                u, _ = pairs, m.Character
                for m, m in u(_:GetChildren()) do
                    B = if string.find(m.Name, "Chest") then m else B
                end
                return B
            end
        end
    end,

-- [59/132] [10080] | Quest / Mob Spawns Init | 258 tokens
--   Strings : 'EnemySpawns', '^(.-) %[Lv%. %d+%] %[Boss%]$'
    [10080] = function(_, m)
        return function(m, u)
            local u = m[1]
            return function()
                local m, B, y = {}, pairs, table.pack(game.Workspace.Enemies:GetChildren())
                for J, J in B(table.unpack(y, 1, y.n)) do
                    if table.find(u, J.Name) then
                        table.insert(m, J.Name)
                    end
                end
                y, B = pairs, table.pack(game.ReplicatedStorage:GetChildren())
                for J, J in y(table.unpack(B, 1, B.n)) do
                    if table.find(u, J.Name) then
                        table.insert(m, J.Name)
                    end
                end
                B, y = workspace._WorldOrigin:FindFirstChild("EnemySpawns"), pairs
                local _ = B and B:GetChildren() or {}
                for B, J in y(_) do
                    B = J.Name:match("^(.-) %[Lv%. %d+%] %[Boss%]$")
                    if B then
                        if table.find(u, B) then
                            if not (table.find(m, B)) then
                                table.insert(m, B)
                            end
                        end
                    end
                end
                return m
            end
        end
    end,

-- [60/132] [55] | General Helper | 213 tokens
--   Strings : 'table', 'IntValue', 'Ignored'
    [55] = function(_, _, _, _)
        return function(_, _, _, _)
            local m = _[1]
            local u = _[2]
            return function(_)
                if typeof(_) == "table" then
                    if#m[6][m[5]] >= #_ then
                        m[6][m[5]] = {}
                        return
                    end
                    local m = DetectPartSpawnMob(DetectNameTablePart(_))
                    if m then
                        toTarget(m.CFrame * CFrame.new(0, 60, 0))
                        wait(0.5)
                    end
                else
                    wait(0.5)
                    local m = DetectPartSpawnMob(_, true)
                    if m then
                        if (m.Position - u.Character.HumanoidRootPart.Position).Magnitude <= 100 or DetectMob(_) then
                            Instance.new("IntValue", m).Name = "Ignored"
                        end
                        toTarget(m.CFrame * CFrame.new(0, 60, 0))
                    else
                        DeleteIgnoredMobSpawn()
                    end
                end
            end
        end
    end,

-- [61/132] [10320] | General Helper | 131 tokens
--   Strings : 'Temple of Time', 'Corridor'
    [10320] = function(_, _)
        return function(_)
            return function()
                local _, m, u = next, game.Workspace.Characters:GetChildren()
                local B = 0
                for y, J in _, m, u do
                    y = CheckMultiAccount()[J.Name]
                    B = if y then if (J.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][y .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then B + 1 else B else B
                end
                if B >= 2 then
                    return true
                end
            end
        end
    end,

-- [62/132] [3407] | Sea Event / Boat | 179 tokens
--   Settings: 'Auto Sea Event'
--   Strings : 'Restore', 'khoi phuc va cham :', 'Auto Sea Event:', 'Auto Sea Event', 'TweenBoat:'
    [3407] = function(_, _, _)
        return function(_, m, m, m)
            local m = _[1]
            return function(_)
                if m(_, "Restore") then
                    print("khoi phuc va cham :", _:GetFullName(), "Auto Sea Event:", tostring(Settings["Auto Sea Event"]), "TweenBoat:", getgenv().TweenBoat and tostring(getgenv().TweenBoat.PlaybackState) or "nil")
                end
                for m, m in ipairs(_:GetDescendants()) do
                    if m:IsA("BasePart") then
                        if not (m.CanCollide) then
                            m.CanCollide = true
                        end
                    elseif m:IsA("Part") then
                        if not (m.CanCollide) then
                            m.CanCollide = true
                        end
                    elseif m:IsA("MeshPart") then
                        if not (m.CanCollide) then
                            m.CanCollide = true
                        end
                    end
                end
            end
        end
    end,

-- [63/132] [10961] | Prehistoric Island / Dragon Event | 3417 tokens
--   Settings: 'Webhook Find Prehistoric Island', 'Ignore Collect Bone', 'Fully Event Prehistoric Island', 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano'
--   Remotes : 'BuyBoat'
--   Strings : 'PrehistoricIsland', 'Webhook Find Prehistoric Island', 'CurrentLocation', 'Prehistoric Island', 'Fossil Expert'
    [10961] = function(_, _, _, _)
        return function(_, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            local O = _[6]
            return function()
                if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
                    if getgenv().turnoffnoclipBoatt then
                        getgenv().turnoffnoclipBoatt = false
                        local _ = checkboat()
                        if _ then
                            TurnOffNoclipBoat(_)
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
                    local _ = u:GetAttribute("CurrentLocation")
                    if if _ then u:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not _ then
                        local F = DetectNpc("Fossil Expert")
                        if F then
                            toTarget(F.HumanoidRootPart.CFrame)
                            return
                        end
                    end
                    _ = DetectDragonEggs()
                    if _ then
                        toTarget(_.Molten.CFrame)
                        if u:DistanceFromCharacter(_.Molten.Position) < 8 then
                            fireproximityprompt(_.Molten.ProximityPrompt)
                        end
                        return
                    end
                    if not (Settings["Ignore Collect Bone"]) then
                        _ = DetectBone()
                        if _ then
                            if not (game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) then
                                if not (game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible) then
                                    toTarget(_.CFrame)
                                    return
                                end
                            end
                        end
                    end
                    if u:GetAttribute("CurrentLocation") == "Prehistoric Island" and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and getgenv().CanReset then
                        _ = tick()
                        repeat
                            wait()
                        until tick() - _ >= 10 or not Settings["Fully Event Prehistoric Island"] or DetectBone() and not Settings["Ignore Collect Bone"] or DetectDragonEggs()
                        local F, t = Settings["Fully Event Prehistoric Island"] and not DetectDragonEggs()
                        if F then
                            local V = DetectBone()
                            t = (if V then not V else not Settings["Ignore Collect Bone"]) or Settings["Ignore Collect Bone"]
                        else
                            t = F
                        end
                        if t then
                            u.Character.Humanoid.Health = 0
                            getgenv().CanReset = false
                        end
                    end
                    if DetectLava() then
                        local F, t, V = next, workspace.Map.PrehistoricIsland:GetDescendants()
                        for a, a in F, t, V do
                            if a.Name == "TouchInterest" then
                                if a.Parent.Name ~= "TrialTeleport" then
                                    a:Destroy()
                                end
                            end
                        end
                    end
                    if#workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
                        DeleteLava()
                    end
                    _ = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                    if if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                            toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                            if u:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                                fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                                wait(3)
                            end
                            return
                        elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
                            if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
                                local _ = DetectNpc("Fossil Expert")
                                if _ then
                                    toTarget(_.HumanoidRootPart.CFrame)
                                    return
                                end
                            end
                        end
                    else
                        getgenv().CanReset = true
                        if y[6][y[5]] then
                            local _ = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                            while true do
                                task.wait()
                                toTarget(_.CFrame)
                                local F = u:DistanceFromCharacter(_.Position) <= 200 or DetectGolem()
                                if F or DetectRockVolcano() then
                                    break
                                end
                            end
                            y[6][y[5]] = false
                            return
                        end
                        local _ = DetectGolem()
                        if _ then
                            while true do
                                task.wait()
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
                                if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                                    if u:DistanceFromCharacter(_.HumanoidRootPart.Position) < 50 then
                                        KillRaidEnemy()
                                    end
                                else
                                    equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                                    getgenv().ClickM1Volcano(_)
                                end
                                if not (getgenv().KillMobRaid) then
                                    if Settings["Kill Aura Only Raid And Volcano"] then
                                        getgenv().KillMobRaid = true
                                        local F = Settings["Time Delay Kill"] or 5
                                        _.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                                        delay(F, function()
                                            getgenv().KillMobRaid = false
                                        end)
                                    end
                                end
                                local F = IsMobAlive(_)
                                if if F then not Settings["Fully Event Prehistoric Island"] else not F then
                                    break
                                end
                            end
                        end
                        _ = DetectRockVolcano()
                        if _ then
                            if Settings["Fix Volcano Safe"] then
                                local F = DetectPositionVolcano()
                                local t, t = CheckPosnearRock(F, u.Character.HumanoidRootPart)
                                local V = CheckPosnearRock(F, _.WorldPivot)
                                if u:DistanceFromCharacter(V) >= 400 then
                                    J[6][J[5]] = t + 1
                                    if t >= 7 then
                                        J[6][J[5]] = 1
                                    end
                                    local t = F[J[6][J[5]]]
                                    toTarget(CFrame.new(t))
                                else
                                    local J = O[math.floor(_.WorldPivot.Position.Y)]
                                    repeat
                                        task.wait()
                                        if u:DistanceFromCharacter((_.WorldPivot * J).Position) > 8 then
                                            toTarget(_.WorldPivot * J)
                                        end
                                        if u:DistanceFromCharacter(_.WorldPivot.Position) < 100 then
                                            AutoUseSkillFixLava()
                                        end
                                        getgenv().AimPos = _.WorldPivot
                                        local J = workspace.CurrentCamera
                                        B.Hit = _.WorldPivot
                                        B.Target = _
                                    until (if _ then not _.Parent else not _) or not Settings["Fully Event Prehistoric Island"] or not RockGlowing(_) or DetectGolem()
                                    if not (DetectGolem()) then
                                        y[6][y[5]] = true
                                    end
                                    wait(1)
                                end
                            else
                                local J = O[math.floor(_.WorldPivot.Position.Y)]
                                repeat
                                    task.wait()
                                    if u:DistanceFromCharacter((_.WorldPivot * J).Position) > 8 then
                                        toTarget(_.WorldPivot * J)
                                    end
                                    if u:DistanceFromCharacter(_.WorldPivot.Position) < 100 then
                                        AutoUseSkillFixLava()
                                    end
                                    getgenv().AimPos = _.WorldPivot
                                    local J = workspace.CurrentCamera
                                    B.Hit = _.WorldPivot
                                    B.Target = _
                                until (if _ then not _.Parent else not _) or not Settings["Fully Event Prehistoric Island"] or not RockGlowing(_) or DetectGolem()
                                if not (DetectGolem()) then
                                    y[6][y[5]] = true
                                end
                            end
                        end
                    end
                else
                    getgenv().RespawnVolcano = true
                    getgenv().turnoffnoclipBoatt = true
                    local _ = CheckItemInventory("Volcanic Magnet")
                    if if _ then not _ else not Settings["Ignore Craft Volcanic Magnet"] then
                        if getgenv().dacoMagnet then
                            local _ = tick()
                            repeat
                                wait()
                            until tick() - _ >= 5 or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                            getgenv().dacoMagnet = false
                            return
                        end
                        if CheckCountItem("Scrap Metal", 10) then
                            if not (CheckCountItem("Blaze Ember", 15)) then
                                local _ = workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter") or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
                                if getgenv().QuestHunterDragon then
                                    local y = DetectEmberTemplate()
                                    if y then
                                        Instance.new("IntValue", y).Name = "Ignored"
                                        repeat
                                            wait()
                                            toTarget(y.Part.CFrame)
                                        until if y then not y.Parent else not y
                                        return
                                    end
                                    if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                                        local J = DetectMob("Hydra Enforcer")
                                        if J then
                                            while true do
                                                task.wait()
                                                sizepart(J)
                                                BringMob(J)
                                                UsedualFlock()
                                                ClickM1(J)
                                                if Settings["Select Weapon"] == "Blox Fruit" then
                                                    toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                                else
                                                    toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                                end
                                                local O = IsMobAlive(J)
                                                if (if O then not Settings["Fully Event Prehistoric Island"] else not O) or y then
                                                    break
                                                end
                                            end
                                        else
                                            local J = DetectPartSpawnMob("Hydra Enforcer", true)
                                            if J then
                                                Instance.new("IntValue", J).Name = "Ignored"
                                                while true do
                                                    wait()
                                                    toTarget(J.CFrame * CFrame.new(0, 60, 0))
                                                    local O, F = J.Position, u.Character.HumanoidRootPart
                                                    if (O - F.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Fully Event Prehistoric Island"] or y then
                                                        break
                                                    end
                                                end
                                                wait(1)
                                            else
                                                DeleteIgnoredMobSpawn()
                                            end
                                        end
                                    elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                                        local J = DetectMob("Venomous Assailant")
                                        if J then
                                            while true do
                                                task.wait()
                                                sizepart(J)
                                                BringMob(J)
                                                UsedualFlock()
                                                ClickM1(J)
                                                toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                                local O = IsMobAlive(J)
                                                if (if O then not Settings["Fully Event Prehistoric Island"] else not O) or y then
                                                    break
                                                end
                                            end
                                        else
                                            local J = DetectPartSpawnMob("Venomous Assailant", true)
                                            if J then
                                                Instance.new("IntValue", J).Name = "Ignored"
                                                while true do
                                                    wait()
                                                    toTarget(J.CFrame * CFrame.new(0, 60, 0))
                                                    local O, F = J.Position, u.Character.HumanoidRootPart
                                                    if (O - F.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Fully Event Prehistoric Island"] or y then
                                                        break
                                                    end
                                                end
                                                wait(1)
                                            else
                                                DeleteIgnoredMobSpawn()
                                            end
                                        end
                                    elseif string.find(getgenv().QuestHunterDragon, "trees") then
                                        local J, O = workspace.CurrentCamera, DetectTree()
                                        if O then
                                            Instance.new("IntValue", O).Name = "Ignored"
                                            local F = tick()
                                            repeat
                                                wait()
                                                local t = O.WorldPivot.Position
                                                if u:DistanceFromCharacter(t) < 50 then
                                                    AutoAllSkill()
                                                end
                                                if O:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                                    toTarget(O.WorldPivot)
                                                    getgenv().AimPos = O.WorldPivot
                                                    B.Hit = CFrame.new(J.CFrame.Position, t)
                                                    B.Target = O
                                                else
                                                    local t, V = (O.WorldPivot * CFrame.new(5, -20, 0)).Position, (O.WorldPivot * CFrame.new(0, -20, 0)).Position
                                                    toTarget(CFrame.new(t))
                                                    getgenv().AimPos = CFrame.new(V)
                                                    B.Hit = CFrame.new(J.CFrame.Position, V)
                                                    B.Target = O
                                                end
                                            until (if O then not O.Parent else not O) or not Settings["Fully Event Prehistoric Island"] or y or O:GetAttribute("AlreadyDestroyedClient") or tick() - F >= 15
                                        end
                                    end
                                elseif u:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                                    toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                                else
                                    local _ = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                                    if if _ then _ and not _.Text else not _ then
                                        getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                                    else
                                        getgenv().QuestHunterDragon = _.Text
                                    end
                                end
                                return
                            end
                        else
                            local _ = {"Jungle Pirate", "Musketeer Pirate"}
                            local B = DetectMob(_)
                            if B then
                                while true do
                                    task.wait()
                                    sizepart(B)
                                    BringMob(B)
                                    UsedualFlock()
                                    ClickM1(B)
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    local y = IsMobAlive(B)
                                    if if y then not Settings["Fully Event Prehistoric Island"] else not y then
                                        break
                                    end
                                end
                            elseif typeof(_) == "table" then
                                if#m[6][m[5]] >= #_ then
                                    m[6][m[5]] = {}
                                    return
                                end
                                local B = DetectPartSpawnMob(DetectNameTablePart(_))
                                if B then
                                    table.insert(m[6][m[5]], DetectNameTablePart(_))
                                    while true do
                                        wait()
                                        toTarget(B.CFrame * CFrame.new(0, 60, 0))
                                        local m, y = B.Position, u.Character.HumanoidRootPart
                                        if (m - y.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Fully Event Prehistoric Island"] then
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
                        local _ = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                        if (if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                            local _ = checkboat()
                            local m = not _ or _ and u:DistanceFromCharacter(_.VehicleSeat.Position) >= 4000
                            if m then
                                local m = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                                if (m.Position - u.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                    if (m.Position - u.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                                        local B = u:GetAttribute("CurrentLocation")
                                        if if B then u:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not B then
                                            if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2" then
                                                u.Character.Humanoid.Health = 0
                                                return
                                            end
                                        end
                                    end
                                    toTarget(m)
                                else
                                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                                    wait(3)
                                end
                            elseif u.Character.Humanoid.Sit then
                                task.spawn(function()
                                    NoclipBoat(_)
                                end)
                                local m = CFrame.new(-118834.515625, _.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                                manageTween(_.VehicleSeat, m, 150, "TweenBoat")
                            else
                                if getgenv().TweenBoat then
                                    getgenv().TweenBoat:Pause()
                                    getgenv().TweenBoat:Cancel()
                                end
                                toTarget(_.VehicleSeat.CFrame)
                            end
                        end
                    end
                end
            end
        end
    end,

-- [64/132] [11038] | Boat / Sea Navigation | 52 tokens
--   Settings: 'Value Speed Boat'
--   Strings : 'Value Speed Boat'
    [11038] = function(_, _)
        return function(_)
            return function()
                local _, m = tonumber(Settings["Value Speed Boat"]) or 200, checkSpeedboat()
                if m then
                    m.VehicleSeat.MaxSpeed = _
                end
            end
        end
    end,

-- [65/132] [91] | Bartilo Quest | 896 tokens
--   Settings: 'Select Weapon'
--   Remotes : 'TalkTrevor', 'ZQuestProgress', 'TravelZou', 'BartiloQuestProgress', 'LoadFruit'
--   Strings : 'TalkTrevor', '1', 'ZQuestProgress', 'Check', 'Zou'
    [91] = function(_, _, _, _, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0 then
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
                        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
                        end
                    end
                end
                if game.PlaceId == getgenv().CheckPlaceId2 and m.Data.Level.Value >= 1500 then
                    if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
                        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 0 then
                            if#getbackpack() >= 1 then
                                toTarget(CFrame.new(-339.79840087891, 331.86065673828, 643.83178710938))
                                if (Vector3.new(-339.79840087891, 331.86065673828, 643.83178710938) - m.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") ~= 1 then
                                        local _, u, B = next, getbackpack()
                                        for y, y in _, u, B do
                                            m.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild(y))
                                        end
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                                    end
                                end
                            elseif not (CheckFruitplr()) then
                                if TakeFruitInventory() then
                                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory())
                                end
                            end
                        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
                        elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") then
                            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
                                if (m.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.IndraIsland.Part.Position).Magnitude > 1000 then
                                    toTarget(cframethangdaubuoiredhead)
                                    if (cframethangdaubuoiredhead.p - m.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                                    end
                                else
                                    local _, u, B = next, workspace.Enemies:GetChildren()
                                    for y, y in _, u, B do
                                        if y.Name == "rip_indra" and y:FindFirstChild("HumanoidRootPart") and y:FindFirstChild("Humanoid") and y.Humanoid.Health > 0 then
                                            if (y.HumanoidRootPart.Position - m.Character.HumanoidRootPart.Position).Magnitude > 300 then
                                                toTarget(y.HumanoidRootPart.CFrame)
                                            else
                                                repeat
                                                    task.wait()
                                                    sizepart(y)
                                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                                        toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                                    else
                                                        toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                                    end
                                                    ClickM1(y)
                                                    UsedualFlock()
                                                until not workspace.Enemies:FindFirstChild("rip_indra")
                                            end
                                        end
                                    end
                                end
                            end
                        elseif CheckNameBoss("Don Swan") then
                            local _ = CheckNameBoss("Don Swan")
                            repeat
                                task.wait()
                                sizepart(_)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                UsedualFlock()
                                ClickM1(_)
                            until (if _ then not _.Parent else not _) or _.Humanoid.Health == 0
                        end
                    else
                        AutoQuestBarito()
                    end
                end
            end
        end
    end,

-- [66/132] [11814] | General Helper | 1564 tokens
--   Settings: 'Auto Crafting Volcanic Magnet', 'Select Weapon', 'Auto Quest Dragon Hunter'
--   Strings : 'Volcanic Magnet', 'Auto Crafting Volcanic Magnet', 'Banana Cat Hub', 'Done Craft Volcanic Magnet', 'Scrap Metal'
    [11814] = function(_, _, _)
        return function(_, _)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            return function()
                if CheckItemInventory("Volcanic Magnet") then
                    if Settings["Auto Crafting Volcanic Magnet"] then
                        SaveSettings("Auto Crafting Volcanic Magnet", false)
                        y[6][y[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Craft Volcanic Magnet", ShowTime = 5})
                        ToggleAutoCraftingVolcanicMagnet:SetStage(false)
                    end
                else
                    if CheckCountItem("Scrap Metal", 10) then
                        if not (CheckCountItem("Blaze Ember", 15)) then
                            local _ = workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter") or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
                            if getgenv().QuestHunterDragon then
                                local y = DetectEmberTemplate()
                                if y then
                                    Instance.new("IntValue", y).Name = "Ignored"
                                    repeat
                                        wait()
                                        toTarget(y.Part.CFrame)
                                    until if y then not y.Parent else not y
                                    return
                                end
                                if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                                    local J = DetectMob("Hydra Enforcer")
                                    if J then
                                        while true do
                                            task.wait()
                                            sizepart(J)
                                            BringMob(J)
                                            UsedualFlock()
                                            ClickM1(J)
                                            if Settings["Select Weapon"] == "Blox Fruit" then
                                                toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                            else
                                                toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                            end
                                            local O = IsMobAlive(J)
                                            if (if O then not Settings["Auto Crafting Volcanic Magnet"] else not O) or y then
                                                break
                                            end
                                        end
                                    else
                                        local J = DetectPartSpawnMob("Hydra Enforcer", true)
                                        if J then
                                            Instance.new("IntValue", J).Name = "Ignored"
                                            while true do
                                                wait()
                                                toTarget(J.CFrame * CFrame.new(0, 60, 0))
                                                local O, F = J.Position, u.Character.HumanoidRootPart
                                                if (O - F.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Auto Quest Dragon Hunter"] or y then
                                                    break
                                                end
                                            end
                                            wait(1)
                                        else
                                            DeleteIgnoredMobSpawn()
                                        end
                                    end
                                elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                                    local J = DetectMob("Venomous Assailant")
                                    if J then
                                        while true do
                                            task.wait()
                                            sizepart(J)
                                            BringMob(J)
                                            UsedualFlock()
                                            ClickM1(J)
                                            if Settings["Select Weapon"] == "Blox Fruit" then
                                                toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                            else
                                                toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                            end
                                            local O = IsMobAlive(J)
                                            if (if O then not Settings["Auto Crafting Volcanic Magnet"] else not O) or y then
                                                break
                                            end
                                        end
                                    else
                                        local J = DetectPartSpawnMob("Venomous Assailant", true)
                                        if J then
                                            Instance.new("IntValue", J).Name = "Ignored"
                                            while true do
                                                wait()
                                                toTarget(J.CFrame * CFrame.new(0, 60, 0))
                                                local O, F = J.Position, u.Character.HumanoidRootPart
                                                if (O - F.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Auto Crafting Volcanic Magnet"] or y then
                                                    break
                                                end
                                            end
                                            wait(1)
                                        else
                                            DeleteIgnoredMobSpawn()
                                        end
                                    end
                                elseif string.find(getgenv().QuestHunterDragon, "trees") then
                                    local J, O = DetectTree(), workspace.CurrentCamera
                                    if J then
                                        Instance.new("IntValue", J).Name = "Ignored"
                                        local F = tick()
                                        repeat
                                            wait()
                                            local t = J.WorldPivot.Position
                                            if u:DistanceFromCharacter(t) < 50 then
                                                AutoAllSkill()
                                            end
                                            if J:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                                toTarget(J.WorldPivot)
                                                getgenv().AimPos = J.WorldPivot
                                                B.Hit = CFrame.new(O.CFrame.Position, t)
                                                B.Target = J
                                            else
                                                local t, V = (J.WorldPivot * CFrame.new(5, -20, 0)).Position, (J.WorldPivot * CFrame.new(0, -20, 0)).Position
                                                toTarget(CFrame.new(t))
                                                getgenv().AimPos = CFrame.new(V)
                                                B.Hit = CFrame.new(O.CFrame.Position, V)
                                                B.Target = J
                                            end
                                        until (if J then not J.Parent else not J) or not Settings["Auto Crafting Volcanic Magnet"] or y or J:GetAttribute("AlreadyDestroyedClient") or tick() - F >= 15
                                    end
                                end
                            elseif u:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                                toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                            else
                                local _ = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                                if if _ then _ and not _.Text else not _ then
                                    getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                                else
                                    getgenv().QuestHunterDragon = _.Text
                                end
                            end
                            return
                        end
                    else
                        local _ = {"Jungle Pirate"}
                        local B = DetectMob(_)
                        if B then
                            while true do
                                task.wait()
                                sizepart(B)
                                BringMob(B)
                                UsedualFlock()
                                ClickM1(B)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local y = IsMobAlive(B)
                                if if y then not Settings["Auto Crafting Volcanic Magnet"] else not y then
                                    break
                                end
                            end
                        elseif typeof(_) == "table" then
                            if#m[6][m[5]] >= #_ then
                                m[6][m[5]] = {}
                                return
                            end
                            local B = DetectPartSpawnMob(DetectNameTablePart(_))
                            if B then
                                table.insert(m[6][m[5]], DetectNameTablePart(_))
                                while true do
                                    wait()
                                    toTarget(B.CFrame * CFrame.new(0, 60, 0))
                                    local m, y = B.Position, u.Character.HumanoidRootPart
                                    if (m - y.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto Crafting Volcanic Magnet"] then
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
        end
    end,

-- [67/132] [15107] | Weapon Upgrade | 346 tokens
--   Settings: 'Auto Upgrade Race V2-V3'
--   Strings : 'IntValue', 'Ignored', 'VirtualInputManager', 'Space', 'Auto Upgrade Race V2-V3'
    [15107] = function(_, _, _)
        return function(_, m)
            local m = _[1]
            return function()
                local _ = GetNearestChest()
                if _ then
                    local u
                    repeat
                        task.wait()
                        if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - _.Position).Magnitude <= 5 then
                            if u then
                                if tick() - u >= 5 then
                                    Instance.new("IntValue", _).Name = "Ignored"
                                    wait(0.5)
                                end
                            else
                                u = tick()
                            end
                            local u, B = game, game
                            u:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, B)
                            wait()
                            u, B = game, game
                            u:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, B)
                            TweenManager.CancelCurrent()
                        else
                        end
                        toTarget(_.CFrame, true)
                    until (if _ then not _.Parent else not _) or not Settings["Auto Upgrade Race V2-V3"] or _:GetAttribute("IsDisabled") or _:FindFirstChild("Ignored") or not _:FindFirstChild("TouchInterest")
                else
                    local _ = PathFindChest()
                    if _ then
                        toTarget(_.Part.CFrame)
                        if (_.Part.Position - m.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                            Instance.new("IntValue", _).Name = "Ignored"
                        end
                    else
                        for _, _ in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                            if _:FindFirstChild("Ignored") then
                                _:FindFirstChild("Ignored"):Destroy()
                            end
                        end
                    end
                end
            end
        end
    end,

-- [68/132] [3312] | General Helper | 60 tokens
--   Settings: 'Select Player PVP'
--   Strings : 'Select Player PVP'
    [3312] = function(_, _, _, _)
        return function(_)
            return function()
                for _, _ in pairs(game:GetService("Players"):GetChildren()) do
                    if _.Name == Settings["Select Player PVP"] then
                        return _
                    end
                end
            end
        end
    end,

-- [69/132] [9415] | General Helper | 215 tokens
--   Strings : 'HumanoidRootPart', 'Blank Buddy', 'Humanoid'
    [9415] = function(_, _)
        return function(_, _, m)
            local m = _[1]
            return function()
                local _ = m.Character
                local m = _ and (_:FindFirstChild("HumanoidRootPart"))
                if not (m) then
                    return nil
                end
                _ = GetHightFloor()
                if not _ then
                    return nil
                end
                local u = workspace.Map.Dungeon:FindFirstChild(tostring(_))
                if not (u) then
                    return nil
                end
                local B, y = 1 / 0
                for J, O in ipairs(workspace.Enemies:GetChildren()) do
                    if IsMobAlive(O) then
                        if O.Name ~= "Blank Buddy" then
                            J = O:FindFirstChild("HumanoidRootPart")
                            O:FindFirstChildOfClass("Humanoid")
                            if IsPointInsideModel(u, J.Position) then
                                _ = (J.Position - m.Position).Magnitude
                                if _ < B then
                                    B, y = _, O
                                else
                                end
                            else
                            end
                        else
                        end
                    else
                    end
                end
                return y
            end
        end
    end,

-- [70/132] [13384] | Prehistoric Island / Dragon Event | 1166 tokens
--   Settings: 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano', 'Time Delay Kill', 'Auto Event Prehistoric Island', 'Fix Volcano Safe'
--   Strings : 'PrehistoricIsland', 'CurrentLocation', 'Prehistoric Island', 'Fossil Expert', 'TouchInterest'
    [13384] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            return function()
                if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
                    local _ = m:GetAttribute("CurrentLocation")
                    if if _ then m:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not _ then
                        local O = DetectNpc("Fossil Expert")
                        if O then
                            toTarget(O.HumanoidRootPart.CFrame)
                            return
                        end
                    end
                    if DetectLava() then
                        local O, F, t = next, workspace.Map.PrehistoricIsland:GetDescendants()
                        for V, V in O, F, t do
                            if V.Name == "TouchInterest" then
                                if V.Parent.Name ~= "TrialTeleport" then
                                    V:Destroy()
                                end
                            end
                        end
                    end
                    if#workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
                        DeleteLava()
                    end
                    _ = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                    if if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                            toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                            if m:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                                fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                                wait(3)
                            end
                            return
                        elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
                            if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
                                local _ = DetectNpc("Fossil Expert")
                                if _ then
                                    toTarget(_.HumanoidRootPart.CFrame)
                                    return
                                end
                            end
                        end
                    else
                        if u[6][u[5]] then
                            local _ = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                            while true do
                                task.wait()
                                toTarget(_.CFrame)
                                local O = m:DistanceFromCharacter(_.Position) <= 200 or DetectGolem()
                                if O or DetectRockVolcano() then
                                    break
                                end
                            end
                            u[6][u[5]] = false
                            return
                        end
                        local _ = DetectGolem()
                        if _ then
                            while true do
                                task.wait()
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
                                if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                                    if m:DistanceFromCharacter(_.HumanoidRootPart.Position) < 50 then
                                        KillRaidEnemy()
                                    end
                                else
                                    equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                                    getgenv().ClickM1Volcano(_)
                                end
                                if not (getgenv().KillMobRaid) then
                                    if Settings["Kill Aura Only Raid And Volcano"] then
                                        getgenv().KillMobRaid = true
                                        local O = Settings["Time Delay Kill"] or 5
                                        _.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                                        delay(O, function()
                                            getgenv().KillMobRaid = false
                                        end)
                                    end
                                end
                                local O = IsMobAlive(_)
                                if if O then not Settings["Auto Event Prehistoric Island"] else not O then
                                    break
                                end
                            end
                        end
                        _ = DetectRockVolcano()
                        if _ then
                            if Settings["Fix Volcano Safe"] then
                                local O = DetectPositionVolcano()
                                local F, F = CheckPosnearRock(O, m.Character.HumanoidRootPart)
                                local t = CheckPosnearRock(O, _.WorldPivot)
                                if m:DistanceFromCharacter(t) >= 400 then
                                    B[6][B[5]] = F + 1
                                    if F >= 7 then
                                        B[6][B[5]] = 1
                                    end
                                    local F = O[B[6][B[5]]]
                                    toTarget(CFrame.new(F))
                                else
                                    local B = y[math.floor(_.WorldPivot.Position.Y)]
                                    repeat
                                        task.wait()
                                        if m:DistanceFromCharacter((_.WorldPivot * B).Position) > 8 then
                                            toTarget(_.WorldPivot * B)
                                        end
                                        if m:DistanceFromCharacter(_.WorldPivot.Position) < 100 then
                                            AutoUseSkillFixLava()
                                        end
                                        getgenv().AimPos = _.WorldPivot
                                        local B = workspace.CurrentCamera
                                        J.Hit = _.WorldPivot
                                        J.Target = _
                                    until (if _ then not _.Parent else not _) or not Settings["Auto Event Prehistoric Island"] or not RockGlowing(_) or DetectGolem()
                                    if not (DetectGolem()) then
                                        u[6][u[5]] = true
                                    end
                                    wait(1)
                                end
                            else
                                local B = y[math.floor(_.WorldPivot.Position.Y)]
                                repeat
                                    task.wait()
                                    if m:DistanceFromCharacter((_.WorldPivot * B).Position) > 8 then
                                        toTarget(_.WorldPivot * B)
                                    end
                                    if m:DistanceFromCharacter(_.WorldPivot.Position) < 100 then
                                        AutoUseSkillFixLava()
                                    end
                                    getgenv().AimPos = _.WorldPivot
                                    local m = workspace.CurrentCamera
                                    J.Hit = _.WorldPivot
                                    J.Target = _
                                until (if _ then not _.Parent else not _) or not Settings["Auto Event Prehistoric Island"] or not RockGlowing(_) or DetectGolem()
                                if not (DetectGolem()) then
                                    u[6][u[5]] = true
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [71/132] [64] | Teleport / Travel | 523 tokens
--   Remotes : 'teleport'
--   Strings : '<Color=Red>Banana Hub : ', 'Đổi máy chủ', 'Hop Server', '<Color=/>', '!*t'
    [64] = function(_, _, _)
        return function(_)
            return function(_)
                require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Hub : " .. (getgenv().__BF_UiVietnamese and "Đổi máy chủ" or "Hop Server") .. "<Color=/>"):Display()
                local m, u, B = game.PlaceId, {}, ""
                local y = os.date("!*t").hour
                local J = pcall(function()
                    u = game:GetService("HttpService"):JSONDecode(readfile("Banana Cat Hub/NotSameServers.json"))
                end)
                if not (J) then
                    table.insert(u, y)
                    writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(u))
                end
                function HopServerLess()
                    local J, O = if B == "" then game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. m .. "/servers/Public?sortOrder=Asc&limit=100")) else game.HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. m .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. B)), ""
                    if J.nextPageCursor then
                        if J.nextPageCursor ~= "null" then
                            if J.nextPageCursor ~= nil then
                                B = J.nextPageCursor
                            end
                        end
                    end
                    local m, B = pairs, J.data
                    local J = 0
                    for F, t in m(B) do
                        F = true
                        O = tostring(t.id)
                        if tonumber(t.maxPlayers) > tonumber(t.playing) then
                            if tonumber(t.playing) <= 3 then
                                local m, B, t = u, J, F
                                for F, F in pairs(m) do
                                    if B ~= 0 then
                                        t = if O == tostring(F) then false else t
                                    else
                                        if tonumber(y) ~= tonumber(F) then
                                            pcall(function()
                                                delfile("Banana Cat Hub/NotSameServers.json")
                                                u = {}
                                                table.insert(u, y)
                                            end)
                                        end
                                    end
                                    B = B + 1
                                end
                                if t == true then
                                    table.insert(u, O)
                                    wait()
                                    pcall(function()
                                        writefile("Banana Cat Hub/NotSameServers.json", game:GetService("HttpService"):JSONEncode(u))
                                        wait()
                                        if not (_) then
                                            if HoldingChalice() then
                                                return
                                            end
                                        end
                                        game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", O)
                                        getgenv().limit_type("clearAll")
                                    end)
                                    wait(4)
                                end
                                J = B
                            else
                            end
                        else
                        end
                    end
                end
                while wait() do
                    if not _ and HoldingChalice() then
                        return
                    end
                    HopServerLess()
                end
            end
        end
    end,

-- [72/132] [108] | Bartilo Quest | 854 tokens
--   Settings: 'Select Weapon'
--   Remotes : 'BartiloQuestProgress'
--   Strings : 'BartiloQuestProgress', 'Bartilo', 'Defeat 50 Swan Pirate', 'Swan Pirate', 'Select Weapon'
    [108] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            local u = _[2]
            return function()
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
                    if string.find(GetQuestText(), "Defeat 50 Swan Pirate", 1, true) then
                        local _, B = "Swan Pirate", DetectMob("Swan Pirate")
                        if B then
                            repeat
                                task.wait()
                                sizepart(B)
                                BringMob(B)
                                UsedualFlock()
                                ClickM1(B)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                            until not IsMobAlive(B)
                        elseif typeof(_) == "table" then
                            if#m[6][m[5]] >= 11 then
                                m[6][m[5]] = {}
                                return
                            end
                            local B = DetectPartSpawnMob(DetectNameTablePart(_))
                            if B then
                                table.insert(m[6][m[5]], DetectNameTablePart(_))
                                while true do
                                    wait()
                                    toTarget(B.CFrame * CFrame.new(0, 60, 0))
                                    local m, y = B.Position, u.Character.HumanoidRootPart
                                    if (m - y.Position).Magnitude <= 100 or DetectMob(_) then
                                        break
                                    end
                                end
                                wait(1)
                            end
                        else
                            local m = DetectPartSpawnMob(_, true)
                            if m then
                                Instance.new("IntValue", m).Name = "Ignored"
                                while true do
                                    wait()
                                    toTarget(m.CFrame * CFrame.new(0, 60, 0))
                                    local B, y = m.Position, u.Character.HumanoidRootPart
                                    if (B - y.Position).Magnitude <= 100 or DetectMob(_) then
                                        break
                                    end
                                end
                                wait(1)
                            else
                                DeleteIgnoredMobSpawn()
                            end
                        end
                    elseif (u.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude > 8 then
                        toTarget(CFrame.new(-456.28952, 73.0200958, 299.895966))
                    else
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "StartQuest", [2] = "BartiloQuest", [3] = 1}))
                    end
                elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
                    local _ = CheckNameBoss("Jeremy")
                    if _ then
                        repeat
                            task.wait()
                            sizepart(_)
                            UsedualFlock()
                            ClickM1(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                        until not IsMobAlive(_)
                    end
                elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
                    repeat
                        task.wait()
                        if (u.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
                            toTarget(CFrame.new(-1835.65, 10.4325, 1679.75))
                        else
                            u.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
                            task.wait()
                            firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
                            firetouchinterest(game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()], game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
                        end
                    until game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
                end
            end
        end
    end,

-- [73/132] [13611] | ESP / Visuals | 167 tokens
--   Settings: 'ESP Island'
--   Strings : 'IntValue', 'Ignored', 'CFrame', ' (', ')'
    [13611] = function(_, _, _)
        return function(_, _, _, m)
            return function()
                local m = DetectIsland()
                if m then
                    local u = Instance.new("IntValue", m)
                    u.Name = "Ignored"
                    if not (pcall(CreateEspLabel, m:GetAttribute("CFrame").Position, Color3.fromRGB(255, 255, 255), function(B)
                        local y, J = m.Name, " (" .. math.round(_[1]:DistanceFromCharacter(B)) .. ")"
                        return y .. J
                    end, function()
                        return m.Parent and Settings["ESP Island"]
                    end, function()
                        if u.Parent then
                            u:Destroy()
                        end
                    end)) then
                        u:Destroy()
                    end
                end
            end
        end
    end,

-- [74/132] [7988] | Prehistoric Island / Dragon Event | 4314 tokens
--   Settings: 'Auto Turn On V4', 'Auto Choose Gears', 'Webhook Find Prehistoric Island', 'Select Method Kill Golem', 'Select Weapon Kill Golem', 'Kill Aura Only Raid And Volcano'
--   Remotes : 'BuyBoat'
--   Strings : 'Auto Turn On V4', 'Auto Choose Gears', 'Ready For Trial', 'Trial of Flames', 'TouchInterest'
    [7988] = function(_, _, _)
        return function(_, _)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            local O = _[6]
            local F = _[7]
            local t = _[8]
            return function()
                if not (Settings["Auto Turn On V4"]) then
                    m:SetStage(true)
                end
                if not (Settings["Auto Choose Gears"]) then
                    if getgenv().ToggleAutoChooseGears then
                        getgenv().ToggleAutoChooseGears:SetStage(true)
                    end
                end
                if CheckAcientOneDracoStatus() == "Ready For Trial" then
                    if getgenv().WaitingjoinTrial then
                        wait(5)
                        getgenv().WaitingjoinTrial = false
                    end
                    if u:DistanceFromCharacter(workspace._WorldOrigin.Locations["Trial of Flames"].Position) <= 3000 then
                        if workspace.Map.DracoTrial.TrialDoor.DoorTouch:FindFirstChild("TouchInterest") then
                            getgenv().DoneTrialDraco = true
                            toTarget(workspace.Map.DracoTrial.TrialDoor.DoorTouch.CFrame)
                            wait(2)
                            return
                        end
                        if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                            local _ = CheckModelTrialDraco()
                            local m, V = GetRelicChuaDat(_)
                            local a, P = GetRelicChuanbiDat(_)
                            if a then
                                local a = _["EndRelic" .. P:split("RelicModel")[2]]
                                local P = a:FindFirstChildWhichIsA("ProximityPrompt", true)
                                if u:DistanceFromCharacter(a.WorldPivot.Position) > 8 then
                                    toTarget(a.WorldPivot)
                                else
                                    wait(2)
                                    fireproximityprompt(P)
                                    wait(2)
                                end
                            elseif m then
                                local m = _["Relic" .. V:split("RelicModel")[2]]
                                local _ = m:FindFirstChildWhichIsA("ProximityPrompt", true)
                                if u:DistanceFromCharacter(m.WorldPivot.Position) > 8 then
                                    toTarget(m.WorldPivot)
                                else
                                    wait(2)
                                    fireproximityprompt(_)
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
                                local _ = checkboat()
                                if _ then
                                    TurnOffNoclipBoat(_)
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
                            local _ = u:GetAttribute("CurrentLocation")
                            if if _ then u:GetAttribute("CurrentLocation") ~= "Prehistoric Island" else not _ then
                                local m = DetectNpc("Fossil Expert")
                                if m then
                                    toTarget(m.HumanoidRootPart.CFrame)
                                    return
                                end
                            end
                            if workspace.Map.PrehistoricIsland:FindFirstChild("TrialRock", true).Transparency == 1 then
                                getgenv().WaitingjoinTrial = true
                                toTarget(workspace.Map.PrehistoricIsland.TrialTeleport.CFrame)
                                return
                            end
                            if DetectLava() then
                                local m, V, a = next, workspace.Map.PrehistoricIsland:GetDescendants()
                                for P, P in m, V, a do
                                    if P.Name == "TouchInterest" then
                                        if P.Parent.Name ~= "TrialTeleport" then
                                            P:Destroy()
                                        end
                                    end
                                end
                            end
                            if#workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
                                DeleteLava()
                            end
                            _ = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                            if if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                                if workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt") and workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt") then
                                    toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
                                    if u:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
                                        fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
                                        wait(3)
                                    end
                                    return
                                elseif not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")) then
                                    if not (workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")) then
                                        local _ = DetectNpc("Fossil Expert")
                                        if _ then
                                            toTarget(_.HumanoidRootPart.CFrame)
                                            return
                                        end
                                    end
                                end
                            else
                                if J[6][J[5]] then
                                    local _ = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
                                    while true do
                                        task.wait()
                                        toTarget(_.CFrame)
                                        local m = u:DistanceFromCharacter(_.Position) <= 200 or DetectGolem()
                                        if m or DetectRockVolcano() then
                                            break
                                        end
                                    end
                                    J[6][J[5]] = false
                                    return
                                end
                                local _ = DetectGolem()
                                if _ then
                                    while true do
                                        task.wait()
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(0, 20, 7))
                                        if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
                                            if u:DistanceFromCharacter(_.HumanoidRootPart.Position) < 50 then
                                                KillRaidEnemy()
                                            end
                                        else
                                            equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
                                            getgenv().ClickM1Volcano(_)
                                        end
                                        if not (getgenv().KillMobRaid) then
                                            if Settings["Kill Aura Only Raid And Volcano"] then
                                                getgenv().KillMobRaid = true
                                                local m = Settings["Time Delay Kill"] or 5
                                                _.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                                                delay(m, function()
                                                    getgenv().KillMobRaid = false
                                                end)
                                            end
                                        end
                                        local m = IsMobAlive(_)
                                        local V, a = (if m then not Settings["Fully Trial Draco"] else not m) or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                        if V then
                                            a = V
                                        else
                                            m = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                                            a = if m then not m else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                        end
                                        if a then
                                            break
                                        end
                                    end
                                end
                                _ = DetectRockVolcano()
                                if _ then
                                    if Settings["Fix Volcano Safe"] then
                                        local m = DetectPositionVolcano()
                                        local V, V = CheckPosnearRock(m, u.Character.HumanoidRootPart)
                                        local a = CheckPosnearRock(m, _.WorldPivot)
                                        if u:DistanceFromCharacter(a) >= 400 then
                                            O[6][O[5]] = V + 1
                                            if V >= 7 then
                                                O[6][O[5]] = 1
                                            end
                                            local V = m[O[6][O[5]]]
                                            toTarget(CFrame.new(V))
                                        else
                                            local m = F[math.floor(_.WorldPivot.Position.Y)]
                                            while true do
                                                task.wait()
                                                if u:DistanceFromCharacter((_.WorldPivot * m).Position) > 8 then
                                                    toTarget(_.WorldPivot * m)
                                                end
                                                if u:DistanceFromCharacter(_.WorldPivot.Position) < 100 then
                                                    AutoUseSkillFixLava()
                                                end
                                                getgenv().AimPos = _.WorldPivot
                                                local m = workspace.CurrentCamera
                                                y.Hit = _.WorldPivot
                                                y.Target = _
                                                local m, O = (if _ then not _.Parent else not _) or not Settings["Fully Trial Draco"] or not RockGlowing(_) or DetectGolem() or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                                if m then
                                                    O = m
                                                else
                                                    local m = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                                                    O = if m then not m else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                                end
                                                if O then
                                                    break
                                                end
                                            end
                                            if not (DetectGolem()) then
                                                J[6][J[5]] = true
                                            end
                                            wait(1)
                                        end
                                    else
                                        local m = F[math.floor(_.WorldPivot.Position.Y)]
                                        while true do
                                            task.wait()
                                            if u:DistanceFromCharacter((_.WorldPivot * m).Position) > 8 then
                                                toTarget(_.WorldPivot * m)
                                            end
                                            if u:DistanceFromCharacter(_.WorldPivot.Position) < 100 then
                                                AutoUseSkillFixLava()
                                            end
                                            getgenv().AimPos = _.WorldPivot
                                            local m = workspace.CurrentCamera
                                            y.Hit = _.WorldPivot
                                            y.Target = _
                                            local m, O = (if _ then not _.Parent else not _) or not Settings["Fully Trial Draco"] or not RockGlowing(_) or DetectGolem() or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                            if m then
                                                O = m
                                            else
                                                local _ = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
                                                O = if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                            end
                                            if O then
                                                break
                                            end
                                        end
                                        if not (DetectGolem()) then
                                            J[6][J[5]] = true
                                        end
                                    end
                                end
                            end
                        else
                            getgenv().RespawnVolcano = true
                            getgenv().turnoffnoclipBoatt = true
                            local _ = CheckItemInventory("Volcanic Magnet")
                            if if _ then not _ else not Settings["Ignore Craft Volcanic Magnet Draco"] then
                                if getgenv().dacoMagnet then
                                    local _ = tick()
                                    repeat
                                        wait()
                                    until tick() - _ >= 5 or game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                    getgenv().dacoMagnet = false
                                    return
                                end
                                if CheckCountItem("Scrap Metal", 10) then
                                    if not (CheckCountItem("Blaze Ember", 15)) then
                                        local _ = workspace.NPCs:FindFirstChild("Dragon Hunter") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter") or NPCManager.getNPCsByName("Dragon Hunter")[1]._modelState._instance
                                        if getgenv().QuestHunterDragon then
                                            local m = DetectEmberTemplate()
                                            if m then
                                                Instance.new("IntValue", m).Name = "Ignored"
                                                repeat
                                                    wait()
                                                    toTarget(m.Part.CFrame)
                                                until if m then not m.Parent else not m
                                                return
                                            end
                                            if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
                                                local J = DetectMob("Hydra Enforcer")
                                                if J then
                                                    while true do
                                                        task.wait()
                                                        sizepart(J)
                                                        BringMob(J)
                                                        UsedualFlock()
                                                        ClickM1(J)
                                                        if Settings["Select Weapon"] == "Blox Fruit" then
                                                            toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                                        else
                                                            toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                                        end
                                                        local O = IsMobAlive(J)
                                                        if (if O then not Settings["Fully Trial Draco"] else not O) or m then
                                                            break
                                                        end
                                                    end
                                                else
                                                    local J = DetectPartSpawnMob("Hydra Enforcer", true)
                                                    if J then
                                                        Instance.new("IntValue", J).Name = "Ignored"
                                                        while true do
                                                            wait()
                                                            toTarget(J.CFrame * CFrame.new(0, 60, 0))
                                                            local O, F = J.Position, u.Character.HumanoidRootPart
                                                            if (O - F.Position).Magnitude <= 100 or DetectMob("Hydra Enforcer") or not Settings["Fully Trial Draco"] or m then
                                                                break
                                                            end
                                                        end
                                                        wait(1)
                                                    else
                                                        DeleteIgnoredMobSpawn()
                                                    end
                                                end
                                            elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
                                                local J = DetectMob("Venomous Assailant")
                                                if J then
                                                    while true do
                                                        task.wait()
                                                        sizepart(J)
                                                        BringMob(J)
                                                        UsedualFlock()
                                                        ClickM1(J)
                                                        if Settings["Select Weapon"] == "Blox Fruit" then
                                                            toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                                        else
                                                            toTarget(CFrame.new(J.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                                        end
                                                        local O = IsMobAlive(J)
                                                        if (if O then not Settings["Fully Trial Draco"] else not O) or m then
                                                            break
                                                        end
                                                    end
                                                else
                                                    local J = DetectPartSpawnMob("Venomous Assailant", true)
                                                    if J then
                                                        Instance.new("IntValue", J).Name = "Ignored"
                                                        while true do
                                                            wait()
                                                            toTarget(J.CFrame * CFrame.new(0, 60, 0))
                                                            local O, F = J.Position, u.Character.HumanoidRootPart
                                                            if (O - F.Position).Magnitude <= 100 or DetectMob("Venomous Assailant") or not Settings["Fully Trial Draco"] or m then
                                                                break
                                                            end
                                                        end
                                                        wait(1)
                                                    else
                                                        DeleteIgnoredMobSpawn()
                                                    end
                                                end
                                            elseif string.find(getgenv().QuestHunterDragon, "trees") then
                                                local J, O = workspace.CurrentCamera, DetectTree()
                                                if O then
                                                    Instance.new("IntValue", O).Name = "Ignored"
                                                    local F = tick()
                                                    repeat
                                                        wait()
                                                        local V = O.WorldPivot.Position
                                                        if u:DistanceFromCharacter(V) < 50 then
                                                            AutoAllSkill()
                                                        end
                                                        if O:FindFirstChild("Meshes/plant1_Icosphere", true) then
                                                            toTarget(O.WorldPivot)
                                                            getgenv().AimPos = O.WorldPivot
                                                            y.Hit = CFrame.new(J.CFrame.Position, V)
                                                            y.Target = O
                                                        else
                                                            local V, a = (O.WorldPivot * CFrame.new(5, -20, 0)).Position, (O.WorldPivot * CFrame.new(0, -20, 0)).Position
                                                            toTarget(CFrame.new(V))
                                                            getgenv().AimPos = CFrame.new(a)
                                                            y.Hit = CFrame.new(J.CFrame.Position, a)
                                                            y.Target = O
                                                        end
                                                    until (if O then not O.Parent else not O) or not Settings["Fully Trial Draco"] or m or O:GetAttribute("AlreadyDestroyedClient") or tick() - F >= 15
                                                end
                                            end
                                        elseif u:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                                            toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                                        else
                                            local _ = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "Check"}}))
                                            if if _ then _ and not _.Text else not _ then
                                                getgenv().QuestHunterDragon = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({[1] = {Context = "RequestQuest"}})).Text
                                            else
                                                getgenv().QuestHunterDragon = _.Text
                                            end
                                        end
                                        return
                                    end
                                else
                                    local _ = {"Jungle Pirate", "Musketeer Pirate"}
                                    local m = DetectMob(_)
                                    if m then
                                        while true do
                                            task.wait()
                                            sizepart(m)
                                            BringMob(m)
                                            UsedualFlock()
                                            ClickM1(m)
                                            if Settings["Select Weapon"] == "Blox Fruit" then
                                                toTarget(CFrame.new(m.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                            else
                                                toTarget(CFrame.new(m.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                            end
                                            local y = IsMobAlive(m)
                                            if if y then not Settings["Fully Trial Draco"] else not y then
                                                break
                                            end
                                        end
                                    elseif typeof(_) == "table" then
                                        if#B[6][B[5]] >= #_ then
                                            B[6][B[5]] = {}
                                            return
                                        end
                                        local m = DetectPartSpawnMob(DetectNameTablePart(_))
                                        if m then
                                            table.insert(B[6][B[5]], DetectNameTablePart(_))
                                            while true do
                                                wait()
                                                toTarget(m.CFrame * CFrame.new(0, 60, 0))
                                                local y, J = m.Position, u.Character.HumanoidRootPart
                                                if (y - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Fully Trial Draco"] then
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
                                local _ = game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                                if (if _ then not _ else not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible) and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                                    local _ = checkboat()
                                    local m = not _ or _ and u:DistanceFromCharacter(_.VehicleSeat.Position) >= 4000
                                    if m then
                                        local m = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                                        if (m.Position - u.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                            if (m.Position - u.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                                                local y = u:GetAttribute("CurrentLocation")
                                                if if y then u:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not y then
                                                    if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2" then
                                                        u.Character.Humanoid.Health = 0
                                                        return
                                                    end
                                                end
                                            end
                                            toTarget(m)
                                        else
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                                            wait(3)
                                        end
                                    elseif u.Character.Humanoid.Sit then
                                        task.spawn(function()
                                            NoclipBoat(_)
                                        end)
                                        local m = CFrame.new(-118834.515625, _.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
                                        manageTween(_.VehicleSeat, m, 150, "TweenBoat")
                                    else
                                        if getgenv().TweenBoat then
                                            getgenv().TweenBoat:Pause()
                                            getgenv().TweenBoat:Cancel()
                                        end
                                        toTarget(_.VehicleSeat.CFrame)
                                    end
                                end
                            end
                        end
                    end
                elseif string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
                    BuyGearDracoV4()
                else
                    local _ = DetectMob(t)
                    if _ then
                        while true do
                            task.wait()
                            sizepart(_)
                            BringMob(_)
                            UsedualFlock()
                            ClickM1(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            local m = IsMobAlive(_)
                            if if m then not Settings["Fully Trial Draco"] else not m then
                                break
                            end
                        end
                    elseif typeof(t) == "table" then
                        if#B[6][B[5]] >= #t then
                            B[6][B[5]] = {}
                            return
                        end
                        local _ = DetectPartSpawnMob(DetectNameTablePart(t))
                        if _ then
                            table.insert(B[6][B[5]], DetectNameTablePart(t))
                            while true do
                                wait()
                                toTarget(_.CFrame * CFrame.new(0, 60, 0))
                                local m, B = _.Position, u.Character.HumanoidRootPart
                                if (m - B.Position).Magnitude <= 100 or DetectMob(t) or not Settings["Fully Trial Draco"] then
                                    break
                                end
                            end
                            wait(1)
                        end
                    else
                        local _ = DetectPartSpawnMob(t, true)
                        if _ then
                            Instance.new("IntValue", _).Name = "Ignored"
                            while true do
                                wait()
                                toTarget(_.CFrame * CFrame.new(0, 60, 0))
                                local m, B = _.Position, u.Character.HumanoidRootPart
                                if (m - B.Position).Magnitude <= 100 or DetectMob(t) or not Settings["Fully Trial Draco"] then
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
        end
    end,

-- [75/132] [5588] | General Helper | 256 tokens
--   Remotes : 'getInventoryWeapons'
--   Strings : 'getInventoryWeapons', 'table', 'Sword'
    [5588] = function(_, _)
        return function(_, _, m)
            local m = _[1]
            return function()
                if tick() - (getgenv().__BF_SwordRarityAt or 0) > 60 then
                    getgenv().__BF_SwordRarityAt = tick()
                    local _, u = pcall(function()
                        return CommF:InvokeServer("getInventoryWeapons")
                    end)
                    if _ and type(u) == "table" then
                        getgenv().__BF_SwordRarity = getgenv().__BF_SwordRarity or {}
                        for _, _ in ipairs(u) do
                            getgenv().__BF_SwordRarity[_.Name] = _.Rarity or 0
                        end
                    end
                end
                local _, u, B = next, m()
                local m, y
                for J, O in _, u, B do
                    J = (getgenv().__BF_SwordRarity or {})[O.Name] or 0
                    if O.Type == "Sword" then
                        if O.Mastery < 600 then
                            if m then
                                if J > y then
                                    local _ = O.Name
                                    m, y = _, J
                                else
                                end
                            else
                                local _ = O.Name
                                m, y = _, J
                            end
                        else
                        end
                    else
                    end
                end
                return m
            end
        end
    end,

-- [76/132] [4329] | General Helper | 122 tokens
    [4329] = function(_, _, _)
        return function()
            return function(_, m)
                local u, B = 1 / 0
                local y = 0
                for J, O in next, _, nil do
                    local _ = Vector3.new(O.X, 0, O.Z)
                    local F = (Vector3.new(m.Position.X, 0, m.Position.Z) - _).Magnitude
                    if u > F then
                        u, B, y = F, O, J
                    else
                    end
                end
                return B, y
            end
        end
    end,

-- [77/132] [9128] | General Helper | 403 tokens
--   Strings : 'NotificationStack', '^(.-){item1}(.-)$', 'NotificationTemplate', 'Notification', 'TranslateMe'
    [9128] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            local u = _[2]
            return function(_)
                local B = game:GetService("Players").LocalPlayer.PlayerGui.Notifications
                local y, J, O, F = B:FindFirstChild("NotificationStack") or B, m[_]
                if J then
                    O, F = J:match("^(.-){item1}(.-)$")
                else
                end
                local t, V, a = next, y:GetChildren()
                for P, T in t, V, a do
                    if T.Name == "NotificationTemplate" or T.Name == "Notification" then
                        if T.Visible then
                            B = T:FindFirstChild("TranslateMe")
                            if B then
                                if B.Text == _ then
                                    return true
                                end
                            end
                            local B, t, V
                            if J then
                                B, t, V = J, O, F
                            else
                                u[6][u[5]] = u[6][u[5]] or game:GetService("LocalizationService"):GetTranslatorForPlayer(game:GetService("Players").LocalPlayer)
                                B = u[6][u[5]]:Translate(game, _):gsub("{color1_[^}]+}", "")
                                m[_] = B
                                B, t, V = B, B:match("^(.-){item1}(.-)$")
                            end
                            P = T:IsA("TextLabel") and T or T:FindFirstChildWhichIsA("TextLabel", true)
                            y = P and P.Text:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("<[^>]+>", "")
                            if y then
                                if y == B then
                                    return true
                                elseif t then
                                    if y:sub(1, #t) == t then
                                        if y:sub(-#V) == V then
                                            return true
                                        end
                                    end
                                end
                            end
                            J, O, F = B, t, V
                        else
                        end
                    else
                    end
                end
            end
        end
    end,

-- [78/132] [3794] | Dark Dagger / rip_indra | 897 tokens
--   Settings: 'Select Weapon', 'Auto Yoru Mini', 'Value Collect Chest to Hop', 'Auto Yoru Mini (Hop Server)'
--   Remotes : 'AbandonQuest', 'EliteHunter'
--   Strings : 'Dark Dagger', 'Banana Cat Hub', 'u haved Yoru Mini', 'rip_indra True Form', 'Select Weapon'
    [3794] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                if CheckItemInventory("Dark Dagger") then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "u haved Yoru Mini", ShowTime = 5})
                    return
                end
                local _ = CheckNameBoss("rip_indra True Form")
                if _ then
                    while true do
                        task.wait()
                        sizepart(_)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        UsedualFlock()
                        ClickM1(_)
                        local m = IsMobAlive(_)
                        if if m then not Settings["Auto Yoru Mini"] else not m then
                            break
                        end
                    end
                elseif DetectItemPlr("God's Chalice") then
                    u[6][u[5]] = Settings["Value Collect Chest to Hop"] or 20
                    SummonPending()
                    local _ = IsMisisngLegHaki()
                    if if _ then not _ else DetectButtons() then
                        TouchPadHaki()
                    elseif not (DetectButtons()) then
                        equiptool("God's Chalice")
                        toTarget(game:GetService("Workspace").Map["Boat Castle"].Summoner.Detection.CFrame)
                    end
                else
                    elitehunter = DetectEliteHunter()
                    if elitehunter then
                        local _ = elitehunter
                        if _ then
                            if string.find(GetQuestText(), _.Name, 1, true) then
                                while true do
                                    task.wait()
                                    sizepart(_)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    UsedualFlock()
                                    ClickM1(_)
                                    local m = IsMobAlive(_)
                                    if if m then not Settings["Auto Yoru Mini"] else not m then
                                        break
                                    end
                                end
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                            end
                        end
                    else
                        local _ = Settings["Value Collect Chest to Hop"] or 20
                        if not (SummonPending()) then
                            if u[6][u[5]] then
                                if u[6][u[5]] >= _ then
                                    if Settings["Auto Yoru Mini (Hop Server)"] then
                                        HopServer(nil, SummonPending)
                                        return
                                    end
                                end
                            end
                        end
                        _ = GetNearestChest()
                        if _ then
                            u[6][u[5]] += 1
                            local m
                            repeat
                                task.wait()
                                if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - _.Position).Magnitude <= 5 then
                                    if m then
                                        if tick() - m >= 5 then
                                            Instance.new("IntValue", _).Name = "Ignored"
                                            wait(0.5)
                                        end
                                    else
                                        m = tick()
                                    end
                                    local m, u = game, game
                                    m:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, u)
                                    wait()
                                    u, m = game, game
                                    u:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, m)
                                    TweenManager.CancelCurrent()
                                else
                                end
                                toTarget(_.CFrame, true)
                            until (if _ then not _.Parent else not _) or not Settings["Auto Yoru Mini"] or _:GetAttribute("IsDisabled") or _:FindFirstChild("Ignored") or not _:FindFirstChild("TouchInterest")
                        else
                            local _ = PathFindChest()
                            if _ then
                                toTarget(_.Part.CFrame)
                                if (_.Part.Position - B.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                                    Instance.new("IntValue", _).Name = "Ignored"
                                end
                            else
                                print("delete")
                                for _, _ in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                                    if _:FindFirstChild("Ignored") then
                                        _:FindFirstChild("Ignored"):Destroy()
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [79/132] [11583] | Server Hop | 205 tokens
--   Settings: 'Kill All Boss', 'Select Boss', 'Select Weapon', 'Kill Boss', 'Hop Server Find Boss'
--   Strings : 'Kill All Boss', 'Select Boss', 'Select Weapon', 'Blox Fruit', 'Kill Boss'
    [11583] = function(_, _, _)
        return function(_)
            return function()
                local _ = if Settings["Kill All Boss"] then CheckNameBoss(TableBoss()) else CheckNameBoss(Settings["Select Boss"])
                if _ then
                    while true do
                        wait()
                        sizepart(_)
                        if Settings["Select Weapon"] == "Blox Fruit" then
                            toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                        else
                            toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                        end
                        ClickM1(_)
                        UsedualFlock()
                        local m = IsMobAlive(_)
                        if if m then not Settings["Kill Boss"] else not m then
                            break
                        end
                    end
                elseif Settings["Hop Server Find Boss"] then
                    if not (BossSpawn(Settings["Kill All Boss"] and TableBoss() or Settings["Select Boss"])) then
                        HopServer()
                        wait(5)
                    end
                end
            end
        end
    end,

-- [80/132] [6844] | Skill Cooldown | 362 tokens
--   Settings: 'Select Card Priority'
--   Strings : 'Select Card Priority', 'ScreenGui', 'DisplayName', 'BuffDescription', 'TextButton'
    [6844] = function(_, _)
        return function(_, m)
            local m = _[1]
            return function()
                local _, u, B, y, J, O, F = Settings["Select Card Priority"] or {}, {}, {}, pairs, m.PlayerGui, 1 / 0
                for m, t in y(J:GetChildren()) do
                    if t.Name ~= "ScreenGui" then
                        continue
                    end
                    local y, J, V = t:FindFirstChild("DisplayName", true), t:FindFirstChild("BuffDescription", true), t:FindFirstChildWhichIsA("TextButton", true)
                    if y then
                        if J then
                            if V then
                                if y:IsA("TextLabel") then
                                    t, m = stripFont, y.Text
                                    local y = DisplayNameToKey[t(m)]
                                    if y then
                                        if IsSkillCooldown(y) then
                                            table.insert(B, V)
                                            continue
                                        end
                                        local m, J = O, F
                                        for t, a in ipairs(_) do
                                            if DisplayNameToKey[a] == y then
                                                if t < m then
                                                    m, J = t, V
                                                else
                                                end
                                                break
                                            end
                                        end
                                        table.insert(u, V)
                                        O, F = m, J
                                    else
                                    end
                                else
                                end
                            else
                            end
                        else
                        end
                    else
                    end
                end
                if F then
                    print("AUTO PICK (PRIORITY INDEX):", O)
                    PressCardButton(F)
                    return true
                end
                if#u > 0 then
                    _ = u[math.random(1, #u)]
                    print("AUTO PICK (RANDOM)")
                    PressCardButton(_)
                    return true
                end
                if#B > 0 then
                    print("AUTO PICK (ONLY COOLDOWN CARDS)")
                    PressCardButton(B[math.random(1, #B)])
                    return true
                end
                return false
            end
        end
    end,

-- [81/132] [12523] | General Helper | 165 tokens
--   Strings : 'rbxassetid://8708222556'
    [12523] = function(_, _)
        return function(_, m, m)
            return function(m)
                getgenv().PathAnimationSeabit = m.Humanoid.AnimationPlayed:Connect(function(m)
                    if table.find(_[1], tostring(m.Animation.AnimationId)) then
                        getgenv().PosDodgeskill = 0
                        if tostring(m.Animation.AnimationId) == "rbxassetid://8708222556" then
                            task.wait(0.7)
                        else
                            task.wait(1.9)
                        end
                        local _ = tick()
                        getgenv().PosDodgeskill = 600
                        while true do
                            task.wait()
                            local u = m.IsPlaying
                            if if u then tick() - _ >= 10 else not u then
                                break
                            end
                        end
                        getgenv().PosDodgeskill = 0
                    end
                end)
            end
        end
    end,

-- [82/132] [6511] | Race V4 Trial | 132 tokens
--   Strings : 'Trial of Strength'
    [6511] = function(_, _, _)
        return function(_)
            return function()
                if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Strength") then
                    StrengthPart = game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"]
                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
                        for _, _ in pairs(game.Workspace.Enemies:GetChildren()) do
                            if IsMobAlive(_) then
                                if (_.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
                                    return _
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [83/132] [90] | General Helper | 3117 tokens
--   Settings: 'FastTween (risk)'
--   Strings : 'CFrame', 'Humanoid', 'thread', 'dead', 'suspended'
    [90] = function(_, _, _)
        return function(_, _)
            local m = _[1]
            local u = _[2]
            return function(B, y, J, J, O)
                if not B or typeof(y) ~= "CFrame" then
                    return
                end
                local F = m.Character
                local t = F and (F:FindFirstChildOfClass("Humanoid"))
                if not F or B.Parent ~= F then
                    return
                elseif t then
                    if t.Health <= 0 then
                        return
                    end
                else
                    return
                end
                local V, a = O ~= false, TweenManager.currentTween
                if a then
                    if a.Alive then
                        t = u.ActiveConnection
                        if type(t) ~= "thread" or coroutine.status(t) == "dead" then
                            TweenManager.CancelTweenOnly()
                            a = nil
                        else
                        end
                    else
                    end
                else
                end
                if a then
                    if a.Alive then
                        if a.Target then
                            if a.AvoidObstacles == V then
                                if tick() - u.LastTP < 1 then
                                    if y == u.LastCF then
                                        if TweenManager.currentPart == B then
                                            return a
                                        elseif TweenManager.currentPart then
                                            if TweenManager.currentPart.Parent == F then
                                                return a
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if a then
                    if a.Alive then
                        if a.Target then
                            if a.AvoidObstacles == V then
                                if TweenManager.currentPart ~= B then
                                    if TweenManager.currentPart then
                                        if TweenManager.currentPart.Parent == F then
                                            TweenManager.currentPart = B
                                        end
                                    end
                                end
                                if TweenManager.currentPart == B then
                                    if a.AvoidObstacles then
                                        if (a.Target.Position - y.Position).Magnitude >= u.RouteConfig.ReplanDistance then
                                            a.RouteDirty = true
                                            a.RouteReplans = 0
                                            a.ReplanWindowStartedAt = tick()
                                        end
                                    end
                                    a.Target = y
                                    a.Speed = u.RouteConfig.TweenSpeed
                                    a.Epsilon = tonumber(J) or 2.5
                                    u.LastTP = tick()
                                    u.LastCF = y
                                    TweenManager.currentGoal = y
                                    return a
                                end
                            end
                        end
                    end
                end
                TweenManager.CancelTweenOnly()
                if u.ActiveConnection then
                    if coroutine.status(u.ActiveConnection) == "suspended" then
                        pcall(coroutine.close, u.ActiveConnection)
                    end
                end
                t = u.RouteConfig.TweenSpeed
                J = tonumber(J) or 2.5
                u.LastTP = tick()
                u.LastCF = y
                local O, a = false
                local P = {Target = y, Speed = t, Epsilon = J, AvoidObstacles = V, Route = nil, RouteIndex = 1,
                RouteInfo = nil, RouteDirty = true}
                P.RoutePlannedTarget = y.Position
                P.NextRoutePlanAt = 0
                P.NextRouteProbeAt = 0
                P.LastMoveDirection = nil
                P.ProgressTarget = y.Position
                P.RouteReplans = 0
                P.ReplanWindowStartedAt = tick()
                P.Alive = true
                local function J()
                    P.Alive = false
                    if u.ActiveConnection == a then
                        u.ActiveConnection = nil
                    end
                    if TweenManager.currentTween == P then
                        TweenManager.currentTween = nil
                        TweenManager.currentPart = nil
                        TweenManager.currentGoal = nil
                        TweenManager.TweenRunning = false
                    end
                    if getgenv().Tween == P then
                        getgenv().Tween = nil
                    end
                end
                P.Pause = function(t)
                    O = true
                    if a then
                        if coroutine.status(a) == "suspended" then
                            pcall(coroutine.close, a)
                        end
                    end
                end
                P.Cancel = function(t)
                    t:Pause()
                    J()
                end
                P.Destroy = function(t)
                    t:Cancel()
                end
                a = coroutine.create(function()
                    local t, V, T, G = B.Position, P.Target
                    if P.AvoidObstacles then
                        T, G = u.BuildRoute(F, t, V.Position)
                    else
                        T, G = {V.Position}, {Avoiding = false}
                    end
                    local d = 1
                    local L = T[d]
                    local E = (L - t).Magnitude
                    P.Route = T
                    P.RouteIndex = d
                    P.RouteInfo = G
                    P.RoutePlannedTarget = V.Position
                    P.RouteDirty = false
                    P.NextRoutePlanAt = tick() + (G.DirectBlocked and u.RouteConfig.FailedRouteBackoff or u.RouteConfig.ReplanCooldown)
                    P.NextRouteProbeAt = tick() + u.RouteConfig.ReplanCooldown
                    local Q, s, n, S
                    Q, s, n, S = tick, nil, nil, 1 / 0
                    local b = Q()
                    Q = nil
                    local v, p = true
                    local X, D = 0, 0
                    while true do
                        local R = O
                        if R then
                            break
                        end
                        R = m.Character
                        local w = R and (R:FindFirstChildOfClass("Humanoid"))
                        if R ~= F or B.Parent ~= R or not w then
                            break
                        elseif w.Health <= 0 then
                            break
                        elseif B.Anchored then
                            break
                        elseif G.Holding then
                            if tick() - u.LastCall > 2 then
                                break
                            end
                        end
                        w, R = u.RunService.Heartbeat:Wait(), u.CharSpeedLimit()
                        P.Speed = u.RouteConfig.TweenSpeed
                        local U = B.Position
                        if P.Target ~= V then
                            local h = P.Target.Position
                            local q, Z = (h - V.Position).Magnitude, P.AvoidObstacles and (h - P.RoutePlannedTarget).Magnitude >= u.RouteConfig.ReplanDistance
                            if Z then
                                if not (P.RouteDirty) then
                                    P.RouteReplans = 0
                                    P.ReplanWindowStartedAt = tick()
                                end
                            end
                            if Z then
                                P.RouteDirty = true
                            end
                            V = P.Target
                            if not (G.Holding) then
                                T[#T] = h
                                if G.Avoiding then
                                    if#T >= 3 then
                                        T[#T - 1] = Vector3.new(h.X, G.SafeY, h.Z)
                                    end
                                end
                            end
                            L = T[d]
                            E = (L - t).Magnitude
                            if q > 0.5 then
                                s, n = nil, nil
                            else
                            end
                            if (h - P.ProgressTarget).Magnitude >= u.RouteConfig.ProgressRetargetDistance then
                                S, b = 1 / 0, tick()
                                P.ProgressTarget = h
                                Q, v = nil, true
                            else
                            end
                        else
                        end
                        local h = d >= #T and P.Epsilon or 0.05
                        if E <= h and not P.RouteDirty then
                            if d < #T then
                                if (L - U).Magnitude <= 6 then
                                    s = s or tick()
                                    if tick() - s >= u.RouteConfig.WaypointSettleTime then
                                        d += 1
                                        L = T[d]
                                        E = (L - U).Magnitude
                                        P.RouteIndex = d
                                        P.RouteReplans = 0
                                        P.ReplanWindowStartedAt = tick()
                                        t, s, n, S, b, Q, v, p, X, D = U, nil, nil, 1 / 0, tick(), nil, true, nil, 0, 0
                                    else
                                    end
                                else
                                    E, t, s = (L - U).Magnitude, U, nil
                                end
                            else
                                if G.Holding then
                                    local q, Z
                                    local M = (L - U).Magnitude
                                    t, s, n = U, q, Z
                                else
                                    local q, Z
                                    if (V.Position - U).Magnitude <= P.Epsilon then
                                        q, Z = nil, n or tick()
                                        if tick() - Z >= u.RouteConfig.FinalSettleTime then
                                            s, n = q, Z
                                            break
                                        end
                                        s, n = q, Z
                                    else
                                        q, Z = nil, nil
                                        local M = (L - U).Magnitude
                                        t, s, n = U, q, Z
                                    end
                                end
                            end
                        else
                            if E > h then
                                local q, Z
                                s, n = q, Z
                            else
                                if P.RouteDirty then
                                    local q, Z
                                    s, n = q, Z
                                else
                                end
                            end
                        end
                        if P.AvoidObstacles then
                            if G.DirectBlocked then
                                if tick() >= P.NextRoutePlanAt then
                                    P.RouteDirty = true
                                end
                            end
                        end
                        if P.AvoidObstacles then
                            if tick() >= P.NextRouteProbeAt then
                                if (L - U).Magnitude > 8 then
                                    P.NextRouteProbeAt = tick() + u.RouteConfig.ReplanCooldown
                                    h = d >= #T
                                    local q = h and u.RouteConfig.EndpointAllowance or 0
                                    if u.FindRouteBlocker(F, U, L, q, h) then
                                        if not (G.DirectBlocked) then
                                            P.RouteDirty = true
                                        end
                                    end
                                end
                            end
                        end
                        if P.AvoidObstacles and P.RouteDirty and tick() >= P.NextRoutePlanAt then
                            h = tick()
                            if h - P.ReplanWindowStartedAt >= u.RouteConfig.ReplanWindow then
                                P.RouteReplans = 0
                                P.ReplanWindowStartedAt = h
                            end
                            if P.RouteReplans >= u.RouteConfig.MaxReplansPerWindow then
                                P.NextRoutePlanAt = P.ReplanWindowStartedAt + u.RouteConfig.ReplanWindow
                            else
                                if P.AvoidObstacles then
                                    T, G = u.BuildRoute(F, U, V.Position)
                                else
                                    T = {V.Position}
                                    G = {Avoiding = false}
                                end
                                d = 1
                                L = T[d]
                                E = (L - U).Magnitude
                                P.Route = T
                                P.RouteIndex = d
                                P.RouteInfo = G
                                P.RoutePlannedTarget = V.Position
                                P.ProgressTarget = V.Position
                                P.RouteDirty = false
                                P.NextRoutePlanAt = h + (G.DirectBlocked and u.RouteConfig.FailedRouteBackoff or u.RouteConfig.ReplanCooldown)
                                P.NextRouteProbeAt = h + (G.DirectBlocked and u.RouteConfig.FailedRouteBackoff or u.RouteConfig.ReplanCooldown)
                                P.RouteReplans = P.RouteReplans + 1
                                t, s, n, S, b, Q, v, p, X, D = U, nil, nil, 1 / 0, h, nil, true, nil, 0, 0
                            end
                        else
                        end
                        h = (L - U).Magnitude
                        if p then
                            local V = U - p
                            local q, Z = V.Magnitude, P.LastMoveDirection and V:Dot(P.LastMoveDirection) or 0
                            local M = P.LastMoveDirection and (V - P.LastMoveDirection * Z).Magnitude or q
                            V = q > 3 and q < u.RouteConfig.SnapDrift and (Z < -2 or M > 2)
                            if V then
                                X += 1
                                D += q
                                if X >= 3 then
                                    if D >= 12 then
                                        if P.AvoidObstacles then
                                            local V, V, q = (L - U).Magnitude
                                            R.cap = math.max(R.cap * 0.8, u.RouteConfig.SpeedFloor)
                                            R.nextRaise = tick() + 2
                                            M = d >= #T
                                            if u.FindRouteBlocker(F, U, L, M and u.RouteConfig.EndpointAllowance or 0, M) then
                                                if not (G.DirectBlocked) then
                                                    if tick() >= P.NextRoutePlanAt then
                                                        P.RouteDirty = true
                                                    end
                                                end
                                            end
                                            local F, T = 0, 0
                                            t, s, n, X, D = U, V, q, F, T
                                        else
                                        end
                                    else
                                    end
                                else
                                end
                            else
                                X, D = 0, 0
                            end
                            if Z < -u.RouteConfig.FastTweenRollbackDistance then
                                u.BackoffFastTween(R)
                            end
                        else
                        end
                        if h < S - 5 then
                            S, b = h, tick()
                        else
                            if tick() - b > 2.5 then
                                if P.AvoidObstacles then
                                    E, s, n = (L - U).Magnitude, nil, nil
                                    R.cap = math.max(R.cap * 0.75, u.RouteConfig.SpeedFloor)
                                    R.nextRaise = tick() + 3
                                    if tick() >= P.NextRoutePlanAt then
                                        P.RouteDirty = true
                                    end
                                    t, b = U, tick()
                                else
                                    v = false
                                end
                            else
                            end
                        end
                        if v and p and Q and h > Q + u.RouteConfig.SnapDrift then
                            s, n = nil, nil
                            R.cap = math.max(R.cap * 0.7, u.RouteConfig.SpeedFloor)
                            R.nextRaise = tick() + 3
                            if P.AvoidObstacles then
                                if G.Avoiding then
                                    if d > 1 then
                                        if tick() >= P.NextRoutePlanAt then
                                            P.RouteDirty = true
                                        end
                                    end
                                end
                            end
                            t = U
                        else
                            if v then
                                if p then
                                    if (U - p).Magnitude > u.RouteConfig.SnapDrift then
                                        local F, V
                                        if P.AvoidObstacles then
                                            if G.Avoiding then
                                                if d > 1 then
                                                    if tick() >= P.NextRoutePlanAt then
                                                        P.RouteDirty = true
                                                    end
                                                end
                                            end
                                        end
                                        t, s, n = U, F, V
                                    else
                                    end
                                else
                                end
                            else
                            end
                        end
                        U = L - t
                        local F, V = U.Magnitude, math.min(math.min(P.Speed, R.cap, u.RouteConfig.TweenSpeed) * w, u.RouteConfig.StepMax)
                        if F > V then
                            if tick() >= R.nextRaise then
                                if Settings["FastTween (risk)"] then
                                    R.cap = math.min(R.cap + u.RouteConfig.FastTweenRecoveryAcceleration * math.min(w, 0.07), P.Speed, u.RouteConfig.TweenSpeed)
                                else
                                    R.cap = math.min(R.cap * 1.08, P.Speed, u.RouteConfig.TweenSpeed)
                                    R.nextRaise = tick() + 1.5
                                end
                            end
                        end
                        t = if F <= V then L else if F <= 0.05 then L else t + U / F * V
                        E = (L - t).Magnitude
                        P.LastMoveDirection = F > 0.05 and U / F or nil
                        _[3]()
                        getgenv().noclip = true
                        B.CFrame = CFrame.new(t)
                        B.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                        B.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
                        Q, p = h, t
                    end
                    if not (O) then
                        if B.Parent == m.Character then
                            if not (G.Holding) then
                                if (P.Target.Position - B.Position).Magnitude <= P.Epsilon then
                                    B.CFrame = P.Target
                                    B.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                                    B.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
                                end
                            end
                        end
                    end
                    J()
                end)
                u.ActiveConnection = a
                TweenManager.currentTween = P
                TweenManager.currentPart = B
                TweenManager.currentGoal = y
                TweenManager.TweenRunning = true
                getgenv().Tween = P
                if not (coroutine.resume(a)) then
                    P:Cancel()
                    return
                end
                return P
            end
        end
    end,

-- [84/132] [5205] | General Helper | 1607 tokens
--   Strings : 'BasePart', 'CFrame', 'TweenBoat', 'function', 'Error'
    [5205] = function(_, _, _)
        return function(_, _, _, _)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            return function(O, F, t, t)
                if not O or not O:IsA("BasePart") then
                    return
                elseif typeof(F) ~= "CFrame" then
                    return
                end
                local V, V = BoatTweenSpeed()
                local a = t or "TweenBoat"
                if not (m[O]) then
                    if (O.Position - F.Position).Magnitude <= u then
                        return
                    end
                end
                local t = m[O]
                if t then
                    if t.TweenKey == a then
                        if t.PlaybackState == Enum.PlaybackState.Playing then
                            t.Target = F
                            t.Speed = V
                            t.SpeedCap = math.min(t.SpeedCap or V, V)
                            getgenv()[a] = t
                            return t
                        end
                    end
                end
                if t then
                    t:Cancel()
                end
                local t = getgenv()[a]
                if t then
                    pcall(function()
                        t:Cancel()
                    end)
                end
                local t = {}
                t.PlaybackState = Enum.PlaybackState.Playing
                t.Speed = V
                t.SpeedCap = V
                t.Target = F
                t.TweenKey = a
                local F, V, P = false, false, false
                local T = O.CFrame
                local function G(d)
                    if P then
                        return
                    end
                    P = true
                    t.PlaybackState = d
                    B[6][B[5]] = math.max(B[6][B[5]] - 1, 0)
                    if m[O] == t then
                        m[O] = nil
                    end
                    if getgenv()[a] == t then
                        getgenv()[a] = nil
                    end
                    if B[6][B[5]] == 0 then
                        if not (type(ToggleNoclip) == "function" and ToggleNoclip() == true) then
                            y(false)
                            getgenv().noclip = false
                        end
                    end
                end
                t.Play = function(d)
                    if P then
                        return
                    end
                    V = false
                    d.PlaybackState = Enum.PlaybackState.Playing
                end
                t.Pause = function(d)
                    if P then
                        return
                    end
                    V = true
                    d.PlaybackState = Enum.PlaybackState.Paused
                end
                t.Cancel = function(d)
                    if P then
                        return
                    end
                    F = true
                    G(Enum.PlaybackState.Cancelled)
                end
                t.Destroy = function(d)
                    d:Cancel()
                end
                m[O] = t
                getgenv()[a] = t
                B[6][B[5]] += 1
                y(true)
                getgenv().noclip = true
                local m = J(O)
                local B
                task.spawn(function()
                    while true do
                        local y = if F then not F else not P
                        if not (y and O.Parent) then
                            break
                        end
                        y = RunService.Heartbeat:Wait()
                        if not (V) then
                            if m then
                                if m.Parent then
                                    local J, F = pcall(NoclipBoat, m)
                                    if not (J) then
                                        if _[6](m, "Error") then
                                            print("bug when try to call NoclipBoat:", m:GetFullName(), "ghe:", O:GetFullName(), tostring(F))
                                        end
                                    end
                                end
                            end
                            local m = _[7].Character and _[7].Character:FindFirstChildOfClass("Humanoid")
                            if if m then m.SeatPart ~= O else not m then
                                B = B or tick()
                                if tick() - B > 0.35 then
                                    print("tween false , mat seat ", "ghe muc tieu:", O:GetFullName(), "ghe hien tai:", m and m.SeatPart and m.SeatPart:GetFullName() or "nil", "thoi gian mat ghe:", tick() - B, "trang thai:", tostring(t.PlaybackState))
                                    WarnOnce("BoatNotSeated", "Lost seat , stop tween ")
                                    G(Enum.PlaybackState.Cancelled)
                                    break
                                end
                            else
                                B = nil
                            end
                            m = nil
                            m, t.Speed = BoatTweenSpeed()
                            local B, J = os.clock(), t.Speed
                            if m then
                                if B < _[8][6][_[8][5]] then
                                    t.SpeedCap = 150
                                else
                                    if _[8][6][_[8][5]] > 0 then
                                        _[8][6][_[8][5]] = 0
                                    end
                                    t.SpeedCap = math.min(t.Speed, (t.SpeedCap or t.Speed) + 36 * math.min(y, 0.07))
                                end
                                J = math.min(t.Speed, t.SpeedCap)
                            else
                                if B < _[8][6][_[8][5]] then
                                    J = math.max(t.Speed * _[9], _[10])
                                else
                                    t.SpeedCap = 150
                                    if _[8][6][_[8][5]] > 0 then
                                        _[8][6][_[8][5]] = 0
                                    end
                                end
                            end
                            local F = O.CFrame
                            local V, a = F.Position, t.Target
                            local d, L, E = CFrame.new(a.X, V.Y, a.Z) * (a - a.Position), CFrame.new(V.X, V.Y, V.Z), T
                            T = L * (E - T.Position)
                            E, L = Vector3.new(T.X, 0, T.Z), Vector3.new(d.X, 0, d.Z)
                            local a, Q, s = (L - E).Magnitude, J * y, (Vector3.new(V.X, 0, V.Z) - E).Magnitude
                            if s > math.max(25, Q * 4) then
                                _[8][6][_[8][5]] = B + _[11]
                                J = m and 150 or math.max(t.Speed * _[9], _[10])
                                if m then
                                    t.SpeedCap = 150
                                end
                                T = CFrame.new(V.X, V.Y, V.Z) * (F - V)
                                Q = J * y
                                a = (L - Vector3.new(T.X, 0, T.Z)).Magnitude
                            else
                            end
                            if a <= Q or a <= u then
                                T = CFrame.new(d.X, V.Y, d.Z) * (d - d.Position)
                                O.CFrame = T
                                O.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                                O.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
                                G(Enum.PlaybackState.Completed)
                                break
                            end
                            L = T
                            T = L:Lerp(d, Q / a)
                            m, L = CFrame.new(T.X, V.Y, T.Z), T
                            T = m * (L - T.Position)
                            O.CFrame = T
                            O.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                            O.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
                        end
                    end
                    if not (P) then
                        G(Enum.PlaybackState.Cancelled)
                    end
                end)
                return t
            end
        end
    end,

-- [85/132] [96] | General Helper | 171 tokens
--   Strings : 'Map', 'BasePart'
    [96] = function(_, _, _, _)
        return function()
            return function(_, m)
                local u, B = 1 / 0
                for y, J in ipairs((m or workspace:WaitForChild("Map")):GetDescendants()) do
                    if J:IsA("BasePart") then
                        if J.CanCollide then
                            if J.Position.Y + J.Size.Y / 2 > _.Y then
                                y = (J.Position - _).Magnitude
                                if y < u then
                                    u, B = y, J
                                else
                                end
                            else
                            end
                        else
                        end
                    else
                    end
                end
                if B then
                    return Vector3.new(B.Position.X, B.Position.Y + B.Size.Y / 2, B.Position.Z), B
                end
                return nil
            end
        end
    end,

-- [86/132] [113] | Teleport / Travel | 3107 tokens
--   Settings: 'Teleport Y', '% Health Player', 'Use Home Teleport', 'Distance Teleport Y'
--   Remotes : 'RaceV4Progress', 'TeleportToSpawn', 'InitiateTeleportToTemple', 'InitiateTeleportToInterior', 'Leave'
--   Strings : 'CFrame', 'HumanoidRootPart', 'Humanoid', 'Space', 'EffectsSY'
    [113] = function(_, _, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            local O = _[6]
            local F = _[7]
            local t = _[8]
            return function(_, V, a)
                if typeof(_) ~= "CFrame" then
                    return
                end
                local P = m.Character
                if P then
                    if not (P:FindFirstChild("HumanoidRootPart")) then
                        return
                    end
                else
                    return
                end
                local T, G = P.HumanoidRootPart, P:FindFirstChildOfClass("Humanoid")
                if not (G) then
                    return
                end
                if FruitDropBusy then
                    if not (a) then
                        return
                    end
                end
                if u.EntranceInFlight then
                    return
                end
                u.LastCall = tick()
                if G then
                    if G.Sit then
                        TweenManager.CancelCurrent()
                        task.wait(0.1)
                        getgenv().noclip = false
                        B:SendKeyEvent(true, "Space", false, game)
                        task.wait()
                        B:SendKeyEvent(false, "Space", false, game)
                        task.wait(0.1)
                        if T:FindFirstChild("EffectsSY") then
                            T.EffectsSY:Destroy()
                        end
                        G.Jump = true
                        task.wait(0.1)
                        T.CFrame = T.CFrame * CFrame.new(0, 10, 0)
                        return
                    end
                end
                if not (T:FindFirstChild("FloatForce")) then
                    u.EnsureFloatForce(T)
                end
                local B, d, L, E = (_.Position - T.Position).Magnitude, false, false, workspace:FindFirstChild("_WorldOrigin")
                a = E and (E:FindFirstChild("Locations"))
                E = a and (a:FindFirstChild("Submerged Island"))
                if E then
                    if E:IsA("BasePart") then
                        a = E:FindFirstChild("Mesh")
                        if a then
                            if a:IsA("DataModelMesh") then
                                local Q = a.Scale.X / 2 + 8
                                local s, n = (_.Position - E.Position).Magnitude <= Q, (T.Position - E.Position).Magnitude <= Q
                                d, L = s, n
                            else
                            end
                        else
                        end
                    else
                    end
                else
                end
                E = game.PlaceId == getgenv().CheckPlaceId and d ~= L
                if Settings["Teleport Y"] then
                    a = Settings["% Health Player"] or 40
                    if G.Health / G.MaxHealth < a / 100 then
                        y[6][y[5]] = true
                    elseif G.Health / G.MaxHealth > 0.8 then
                        y[6][y[5]] = false
                    end
                else
                    y[6][y[5]] = false
                end
                G, a = u.RouteConfig.Enabled and not ReadyToDodge and not y[6][y[5]] and not d and not L and not u.IsSpecialRoutePoint(T.Position) and not u.IsSpecialRoutePoint(_.Position), V and 8 or 50
                V = if B < a then if y[6][y[5]] then false else if ReadyToDodge then false else if E then false else if G then u.FindRouteBlocker(P, T.Position, _.Position, u.RouteConfig.EndpointAllowance, true) ~= nil else false else false
                if B < a then
                    if not y[6][y[5]] then
                        if ReadyToDodge then
                        elseif E then
                        elseif V then
                        else
                            TweenManager.CancelTweenOnly()
                            J()
                            T.CFrame = _
                            return
                        end
                    end
                end
                if game.PlaceId ~= 122478697296975 then
                    a = CFrame.new(28609.392578125, 14896.533203125, 106.4216537475586)
                    if game.PlaceId == getgenv().CheckPlaceId then
                        if (_.Position - a.Position).Magnitude > 3000 then
                            if (a.Position - T.Position).Magnitude <= 3000 then
                                u.PlayToTargetTween(T, a, 400, 8, false)
                                if (a.Position - T.Position).Magnitude < 8 then
                                    game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
                                    game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack")
                                    TweenManager.CancelCurrent()
                                end
                                return
                            end
                        end
                    end
                    if game.PlaceId == getgenv().CheckPlaceId then
                        if d then
                            if not (L) then
                                E = CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933)
                                if TryPortalTeleport(T, E) then
                                    return
                                end
                                u.PlayToTargetTween(T, E, 350, 8, false)
                                if (E.Position - T.Position).Magnitude < 8 then
                                    game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer(unpack({[1] = "TravelToSubmergedIsland"}))
                                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "SetLastSpawnPoint", [2] = "SubmergedIsland"}))
                                    TweenManager.CancelCurrent()
                                end
                                return
                            end
                        end
                    end
                    if game.PlaceId == getgenv().CheckPlaceId then
                        if d then
                        elseif L then
                            V = CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, -7.17796156E-34, 0.369835705, -7.17796156E-34, 1, 1.37611875E-34, -0.369835705, -1.37611875E-34, -0.929097056)
                            u.PlayToTargetTween(T, V, 350, 8, false)
                            if (V.Position - T.Position).Magnitude < 8 then
                                game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({[1] = "GetAvailableLocations"}))
                                game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer(unpack({[1] = "InitiateTeleport", [2] = "Tiki Outpost"}))
                                TweenManager.CancelCurrent()
                            end
                            return
                        end
                    end
                    if TryPortalTeleport(T, _) then
                        return
                    end
                    if Settings["Use Home Teleport"] and B > 3250 and tick() >= (HomeTeleportBlockUntil or 0) and not y[6][y[5]] and not ReadyToDodge and m.Data.Level.Value >= 30 then
                        local a = GetHomeReadyPosition()
                        if a and B - (_.Position - a).Magnitude > 3250 then
                            HomeTeleportBlockUntil = tick() + 8
                            u.EntranceInFlight = true
                            TweenManager.CancelTweenOnly()
                            T.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
                            pcall(function()
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TeleportToSpawn")
                            end)
                            local d = tick() + 6
                            while true do
                                task.wait(0.2)
                                local L = m.Character and m.Character:FindFirstChild("HumanoidRootPart") and (m.Character.HumanoidRootPart.Position - a).Magnitude < 500
                                if L or tick() > d then
                                    break
                                end
                            end
                            u.EntranceInFlight = false
                            if m.Character then
                                if m.Character:FindFirstChild("HumanoidRootPart") then
                                    if (m.Character.HumanoidRootPart.Position - a).Magnitude < 500 then
                                        HomeTeleportBlockUntil = 0
                                    end
                                end
                            end
                            return
                        end
                    end
                    if u.HandlePortalBoundary(T, _.Position) then
                        return
                    end
                    local a, d, L, Q = O(T.Position), O(_.Position), F(_.Position), F(T.Position)
                    local O = d and d.Name == "Celestial Domain" and (if a then a.Name ~= "Celestial Domain" else not a)
                    if O then
                        local F = DetectNpcOni()
                        if F then
                            if not (F:FindFirstChild("HumanoidRootPart")) then
                                return
                            end
                        else
                            return
                        end
                        local s = F.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
                        u.PlayToTargetTween(T, s, 350, 12, false)
                        if (s.Position - T.Position).Magnitude < 300 then
                            game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")
                            CelestialDomainController:LoadMap()
                            TweenManager.CancelCurrent()
                            task.wait(1)
                        end
                        return
                    end
                    O = L and (L.Name == "Celestial Domain (Interior)" or L.Name == "Celestial Domain <Interior>")
                    if O then
                        if a then
                            if a.Name == "Celestial Domain" then
                                game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
                                TweenManager.CancelCurrent()
                                task.wait(1)
                                return
                            end
                        end
                        local F = Q and (Q.Name == "Celestial Domain (Interior)" or Q.Name == "Celestial Domain <Interior>")
                        local s = if a then a.Name ~= "Celestial Domain" and not F else not a
                        if s then
                            local F = DetectNpcOni()
                            if F then
                                if not (F:FindFirstChild("HumanoidRootPart")) then
                                    return
                                end
                            else
                                return
                            end
                            local s = F.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20)
                            u.PlayToTargetTween(T, s, 350, 12, false)
                            if (s.Position - T.Position).Magnitude < 300 then
                                game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToTemple")
                                CelestialDomainController:LoadMap()
                                TweenManager.CancelCurrent()
                                task.wait(1)
                                game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("InitiateTeleportToInterior")
                            end
                            return
                        end
                    end
                    if Q and (Q.Name == "Celestial Domain (Interior)" or Q.Name == "Celestial Domain <Interior>") and (if L then L.Name ~= "Celestial Domain (Interior)" and L.Name ~= "Celestial Domain <Interior>" else not L) then
                        game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
                        TweenManager.CancelCurrent()
                        task.wait(1)
                        return
                    end
                    if a and a.Name == "Celestial Domain" and (if d then d.Name ~= "Celestial Domain" else not d) then
                        game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RF/CelestialDomainTransportation"):InvokeServer("Leave")
                        TweenManager.CancelCurrent()
                        return
                    end
                    L, O, d = tick(), pairs, u.EntranceSuppressedUntil
                    for F, s in O(d) do
                        if L >= s then
                            u.EntranceSuppressedUntil[F] = nil
                        end
                    end
                    if u.EntranceInFlight then
                        return
                    end
                    a, Q, O, d = pairs
                    for F, s in a(t) do
                        local n, S = (_.Position - s).Magnitude, L < (u.EntranceSuppressedUntil[F] or 0)
                        if (if S then not S else F ~= "Temple Clock" or n <= 3000) and ((if Q then n < Q else not Q) or math.abs(n - Q) <= 0.001 and tostring(F) < tostring(O)) then
                            Q, O, d = n, F, s
                        else
                        end
                    end
                    a = u.EntranceName
                    local F = a and t[a]
                    if F then
                        if Q then
                            local t, s = (_.Position - F).Magnitude, L < (u.EntranceSuppressedUntil[a] or 0)
                            if if s then not s else a ~= "Temple Clock" or t <= 3000 then
                                if t + 750 < B then
                                    if t <= Q + 150 then
                                        O, d, Q = a, F, t
                                    else
                                    end
                                else
                                end
                            else
                            end
                        else
                        end
                    else
                    end
                    a = d and Q + 750 < B
                    if a then
                        if L < u.EntranceBusyUntil then
                            return
                        end
                        u.EntranceName = O
                        TweenManager.CancelTweenOnly()
                        getgenv().noclip = true
                        J()
                        u.EntranceInFlight = true
                        local t, a, L = pcall(TeleToTempleOfTime)
                        J()
                        F, Q = false, tick() + 0.75
                        if t then
                            if a then
                                local J = F
                                repeat
                                    local s = m.Character
                                    local m, n = s and (s:FindFirstChildOfClass("Humanoid")), s and (s:FindFirstChild("HumanoidRootPart"))
                                    if s ~= P then
                                        break
                                    elseif m then
                                        if m.Health <= 0 then
                                            break
                                        end
                                    else
                                        break
                                    end
                                    if n and (n.Position - d).Magnitude < 500 then
                                        J = true
                                        break
                                    end
                                    task.wait(0.05)
                                until tick() >= Q
                                F = J
                            else
                            end
                        else
                        end
                        if L then
                            if L.Parent == workspace.Map then
                                L:SetAttribute("ClientBorrowed", nil)
                                if not F then
                                    local m = game.ReplicatedStorage:FindFirstChild("MapStash")
                                    if m then
                                        L.Parent = m
                                    end
                                end
                            end
                        end
                        u.EntranceInFlight = false
                        u.EntranceBusyUntil = tick() + 1.5
                        if t and a and F then
                            u.EntranceFailures[O] = nil
                            u.EntranceSuppressedUntil[O] = nil
                        else
                            L = (u.EntranceFailures[O] or 0) + 1
                            u.EntranceFailures[O] = L
                            if L >= 2 then
                                u.EntranceFailures[O] = nil
                                u.EntranceSuppressedUntil[O] = tick() + 8
                            end
                        end
                        return
                    end
                    if game.PlaceId == getgenv().CheckPlaceId then
                        if workspace.Map:FindFirstChild("CakeLoaf") then
                            if workspace.Map.CakeLoaf:FindFirstChild("BigMirror") then
                                if workspace.Map.CakeLoaf.BigMirror:FindFirstChild("Main") then
                                    if (Vector3.new(-1990.67, 4532.97, -14973.67) - _.Position).Magnitude <= 1000 then
                                        if (Vector3.new(-1990.67, 4532.97, -14973.67) - T.Position).Magnitude > 1000 then
                                            u.PlayToTargetTween(T, workspace.Map.CakeLoaf.BigMirror.Main.CFrame, 400, 8, false)
                                            return
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if T.Position.Y < -60 then
                    if T.Position.Y > -100 then
                        T.CFrame = T.CFrame * CFrame.new(0, 20, 0)
                    end
                end
                B = CFrame.new()
                B = if ReadyToDodge then CFrame.new(0, 150, 0) else if y[6][y[5]] then CFrame.new(0, Settings["Distance Teleport Y"] or 800, 0) else B
                V = _ * B
                E = (V.Position - T.Position).Magnitude
                _ = if E < 3 then if G then u.FindRouteBlocker(P, T.Position, V.Position, u.RouteConfig.EndpointAllowance, true) ~= nil else false else false
                if E < 3 then
                    if not (ReadyToDodge) then
                        if y[6][y[5]] then
                        elseif _ then
                        else
                            TweenManager.CancelTweenOnly()
                            T.CFrame = V
                            return
                        end
                    end
                end
                u.PlayToTargetTween(T, V, u.RouteConfig.TweenSpeed, nil, G)
            end
        end
    end,

-- [87/132] [6665] | General Helper | 156 tokens
--   Strings : 'Tool', 'Melee'
    [6665] = function(_, _, _)
        return function()
            return function(_)
                for m, m in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
                    if m:IsA("Tool") then
                        if _ and m.Name == _ then
                            return m.Level.Value
                        elseif _ then
                        elseif m.ToolTip == "Melee" then
                            return m.Level.Value
                        end
                    end
                end
                for m, m in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if m:IsA("Tool") then
                        if _ and m.Name == _ then
                            return m.Level.Value
                        elseif _ then
                        elseif m.ToolTip == "Melee" then
                            return m.Level.Value
                        end
                    end
                end
            end
        end
    end,

-- [88/132] [39] | General Helper | 214 tokens
--   Strings : 'HumanoidRootPart', 'NPCLoaded', 'NPCReady', 'DisplayName', 'Celestial Member'
    [39] = function(_, _)
        return function(_, _, _, m)
            local m = _[1]
            return function()
                local _ = m.Character and m.Character:FindFirstChild("HumanoidRootPart")
                if not (_) then
                    return
                end
                local m, u, B, y = next, {workspace.NPCs, game:GetService("ReplicatedStorage").NPCs}, 1 / 0
                for J, O in m, u, nil do
                    local m, u, F = next, O:GetChildren()
                    for O, O in m, u, F do
                        if O:GetAttribute("NPCLoaded") then
                            if O:GetAttribute("NPCReady") then
                                if O:GetAttribute("DisplayName") == "Celestial Member" then
                                    if O:FindFirstChild("HumanoidRootPart") then
                                        J = (_.Position - O.HumanoidRootPart.Position).Magnitude
                                        if J < B then
                                            B, y = J, O
                                        else
                                        end
                                    else
                                    end
                                else
                                end
                            else
                            end
                        else
                        end
                    end
                end
                return y, B
            end
        end
    end,

-- [89/132] [12362] | General Helper | 221 tokens
--   Settings: 'Speed Boat Auto Drive'
--   Strings : 'Speed Boat Auto Drive'
    [12362] = function(_, _, _)
        return function(_, _, m, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                local _ = ipairs
                for y, J in _(m) do
                    while _G.autoDrive and task.wait() do
                        local _ = checkboatFind()
                        if not _ then
                            return
                        end
                        y = u(_, J)
                        if (_.PrimaryPart.Position - J).Magnitude < 10 then
                            _.PrimaryPart.ThrottleFloat = 0
                            _.PrimaryPart.Throttle = 0
                            break
                        end
                        spawn(function()
                            _.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
                            NoclipBoat(_)
                        end)
                        if math.abs(y) > 5 then
                            B(_, J)
                            _.PrimaryPart.ThrottleFloat = 0
                            _.PrimaryPart.Throttle = 0
                        else
                            _.PrimaryPart.ThrottleFloat = 1
                            _.PrimaryPart.Throttle = 1
                        end
                    end
                end
            end
        end
    end,

-- [90/132] [11350] | Cyborg / Law Raid | 1640 tokens
--   Settings: 'Auto Finish Train Quest', 'Stack Train With Trial Race', 'Hop Server [Trial Or Pull Lever]', 'Select Weapon', 'Multi Trial', 'Auto Turn On V3 Near Door'
--   Strings : 'Auto Finish Train Quest', 'Stack Train With Trial Race', 'Full Moon', 'Next Night', 'Hop Server [Trial Or Pull Lever]'
    [11350] = function(_, _, _)
        return function(_, m)
            local m = _[1]
            return function()
                if Settings["Auto Finish Train Quest"] then
                    if Settings["Stack Train With Trial Race"] then
                        if CheckGoTrain() then
                            return
                        end
                    end
                end
                local _ = game.Lighting.ClockTime
                if (CheckMoon() == "Full Moon" and not (_ > 5 and _ < 12) or CheckMoon() == "Next Night") and Settings["Hop Server [Trial Or Pull Lever]"] then
                    if getgenv().TurnOffHOPSVPullAndTrial then
                        getgenv().TurnOffHOPSVPullAndTrial:SetStage(false)
                    end
                    task.wait(3)
                elseif Settings["Hop Server [Trial Or Pull Lever]"] then
                    HopServer()
                    return
                end
                _ = GetTempleOfTime()
                if not _ then
                    if not (VerifyNearbyTrial()) then
                        toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
                        return
                    end
                end
                if _ and _.FFABorder:FindFirstChild("Forcefield") and _.FFABorder.Forcefield.Transparency == 1 or VerifyNearbyTrial() then
                    if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        if VerifyNearbyTrial() then
                            if not (getgenv().VerifyTrial) then
                                getgenv().VerifyTrial = true
                            end
                        end
                        repeat
                            wait()
                        until VerifyNearbyTrial() or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                        local u = game.Players.LocalPlayer.Data.Race.Value
                        if u == "Human" then
                            while true do
                                task.wait()
                                local B = TrialHuman()
                                if B then
                                    while true do
                                        task.wait()
                                        sizepart(B)
                                        if Settings["Select Weapon"] == "Blox Fruit" then
                                            toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                        else
                                            toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                        end
                                        ClickM1(B)
                                        UsedualFlock()
                                        local y = IsMobAlive(B)
                                        if (if y then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible else not y) or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000 then
                                            break
                                        end
                                    end
                                end
                                B = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                if if B then(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude > 1000 else not B then
                                    break
                                end
                            end
                        elseif u == "Skypiea" then
                            while true do
                                task.wait()
                                if game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"] then
                                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude <= 1000 then
                                        toTarget(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.CFrame)
                                        task.wait(3)
                                    end
                                end
                                local B = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                local y = if B then workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0 else not B
                                B = y or m:DistanceFromCharacter(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position) > 1000
                                if B then
                                    break
                                end
                            end
                        elseif u == "Fishman" then
                            local B = if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") else nil
                            if B and (B.Position - m.Character.HumanoidRootPart.Position).Magnitude < 1500 then
                                local B = GetSeaBeastTrial()
                                while true do
                                    task.wait()
                                    if B then
                                        local y = B:FindFirstChild("HumanoidRootPart")
                                        getgenv().AimPos = CFrame.new(y.Position.X, 40, y.Position.Z)
                                        TeleportSeabeast2(B)
                                        if m:DistanceFromCharacter(y.Position) < 400 then
                                            AutoAllSkill()
                                        end
                                    end
                                    local y = (if B then not B.Parent else not B) or B.Health.Value == 0 or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible or workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0
                                    local B = y or m:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water").Position) > 1000
                                    if B then
                                        break
                                    end
                                end
                            end
                        elseif u == "Mink" then
                            while true do
                                task.wait()
                                if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Speed"].Position).Magnitude <= 1000 then
                                    toTarget(game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
                                end
                                local B = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                local y = if B then m:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Speed").Position) > 1000 else not B
                                if y then
                                    break
                                end
                            end
                        elseif u == "Ghoul" then
                            while true do
                                task.wait()
                                local B = TrialGhoul()
                                if B then
                                    while true do
                                        task.wait()
                                        sizepart(B)
                                        if Settings["Select Weapon"] == "Blox Fruit" then
                                            toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                        else
                                            toTarget(CFrame.new(B.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                        end
                                        UsedualFlock()
                                        ClickM1(B)
                                        local y = IsMobAlive(B)
                                        local J = (if y then not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible else not y) or m:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000
                                        if J then
                                            break
                                        end
                                    end
                                end
                                B = game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                                local y = if B then m:DistanceFromCharacter(game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage").Position) > 1000 else not B
                                if y then
                                    break
                                end
                            end
                        elseif u == "Cyborg" then
                            repeat
                                task.wait()
                                toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
                            until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
                        end
                    else
                        if not _ then
                            return
                        end
                        local u = _[m.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
                        if m:DistanceFromCharacter(u.Position) > 8 then
                            toTarget(u.CFrame)
                        end
                        if Settings["Multi Trial"] then
                            if CheckMultiTeleDoor() then
                                if m:DistanceFromCharacter(u.Position) <= 8 then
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
                    if not (Settings["Multi Trial"]) then
                        if not (Settings["Auto Reset Character"]) then
                            Settings["Auto Trial"] = false
                            ToggleAutoTrial:SetStage(false)
                        end
                    end
                    getgenv().VerifyTrial = false
                end
            end
        end
    end,

-- [91/132] [66] | General Helper | 113 tokens
--   Strings : 'HumanoidRootPart'
    [66] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            return function(_)
                local u, B, y = next, game.Workspace.Characters:GetChildren()
                for J, J in u, B, y do
                    if J.Name ~= m.Name then
                        if J:FindFirstChild("HumanoidRootPart") then
                            if (J.HumanoidRootPart.Position - _.Position).Magnitude <= 300 then
                                return false
                            end
                        end
                    end
                end
                return true
            end
        end
    end,

-- [92/132] [22] | General Helper | 134 tokens
--   Strings : 'Select Skills '
    [22] = function(_, _)
        return function(_)
            return function(_, m)
                local u, B = "Select Skills " .. _, {}
                for y, y in ipairs(m) do
                    B[y] = false
                end
                EnsureAllTrueDefaults(u, m)
                _ = PrepareMultiSelectList(B, Settings[u], true)
                m, B = SelectSkillsSection.CreateDropdown, {Title = u, List = _, Search = true, Selected = true}
                B.Default = Settings[u] or nil
                m(B, function(_, m)
                    SaveSettings(u, _, m)
                end)
            end
        end
    end,

-- [93/132] [70] | General Helper | 376 tokens
--   Strings : 'Portal-Portal', 'Humanoid', 'Gateway', 'MainContent', 'ScrollingFrame'
    [70] = function(_, _)
        return function(_, m, m, m)
            local m = _[1]
            local u = _[2]
            return function(_)
                local B = m.Character:FindFirstChild("Portal-Portal") or m.Backpack:FindFirstChild("Portal-Portal")
                if not (B) then
                    return nil
                end
                if B.Parent ~= m.Character then
                    m.Character:FindFirstChildOfClass("Humanoid"):EquipTool(B)
                end
                B = m.PlayerGui.Main:FindFirstChild("Gateway")
                if not B then
                    return nil
                end
                for m = 1, 3, 1 do
                    if B.Visible then
                        break
                    end
                    local y, J = Enum.KeyCode, game
                    u:SendKeyEvent(true, y.C, false, J)
                    task.wait(0.06)
                    y, J = Enum.KeyCode, game
                    u:SendKeyEvent(false, y.C, false, J)
                    m = tick() + 1.2
                    repeat
                        task.wait(0.1)
                    until B.Visible or tick() > m
                end
                if not (B.Visible) then
                    return nil
                end
                local m = B:FindFirstChild("MainContent")
                local u = m and (m:FindFirstChild("ScrollingFrame"))
                for y, y in ipairs(_) do
                    m = u and u:FindFirstChild(tostring(y))
                    if m and (m:IsA("GuiButton")) then
                        for _, _ in pairs(getconnections(m.MouseButton1Click)) do
                            pcall(function()
                                _.Function()
                            end)
                        end
                        return y
                    end
                end
                for _, _ in pairs(getconnections(B.Header.Exit.MouseButton1Click)) do
                    pcall(function()
                        _.Function()
                    end)
                end
                return nil
            end
        end
    end,

-- [94/132] [11019] | Mirage Island / Full Moon | 601 tokens
--   Settings: 'Hop Server [Trial Or Pull Lever]'
--   Remotes : 'CheckTempleDoor', 'RaceV4Progress'
--   Strings : 'Valkyrie Helm', 'Mirror Fractal', 'Banana Cat Hub', 'Not Valkyrie Helm or not Mirror Fractal', 'Remotes'
    [11019] = function(_, _, _)
        return function(_, _, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            return function()
                local _ = CheckItemInventory("Valkyrie Helm")
                if if _ then not CheckItemInventory("Mirror Fractal") else not _ then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Not Valkyrie Helm or not Mirror Fractal", ShowTime = 5})
                    wait(5)
                    return
                end
                if game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("CheckTempleDoor") then
                    _ = GetTempleOfTime()
                    if not _ then
                        toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
                        return
                    end
                    if _.Lever.Lever.CFrame.Z > B.Z + y or _.Lever.Lever.CFrame.Z < B.Z - y then
                        if (u.Character.HumanoidRootPart.Position - _.Lever.Part.Position).Magnitude > 10 then
                            toTarget(_.Lever.Part.CFrame)
                        else
                            fireproximityprompt(_.Lever.Prompt.ProximityPrompt, 1)
                        end
                    else
                        m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Pull Lever", ShowTime = 5})
                        wait(5)
                    end
                else
                    local _ = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
                    if _ == 1 then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Begin")
                        return
                    elseif _ == 2 then
                        toTarget(CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375))
                        if (CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375).Position - u.Character.HumanoidRootPart.Position).Magnitude < 8 then
                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport")
                        end
                        return
                    elseif _ == 3 then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Continue")
                        return
                    end
                    if game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and CheckClockTime() == "Night" then
                        CollectBlueGear()
                    elseif game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and CheckClockTime() ~= "Night" then
                        if not (getHighestPoint()) then
                            _ = DetectNpc("Advanced Fruit Dealer")
                            if _ then
                                toTarget(_.HumanoidRootPart.CFrame)
                                return
                            end
                        end
                        if getHighestPoint() then
                            if (getHighestPoint().CFrame * CFrame.new(0, 211.88, 0).Position - u.Character.HumanoidRootPart.Position).Magnitude > 10 then
                                toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
                            end
                        end
                    elseif not (game:GetService("Workspace").Map:FindFirstChild("MysticIsland")) then
                        if Settings["Hop Server [Trial Or Pull Lever]"] then
                            SpecialHop("Mirage")
                        end
                    end
                end
            end
        end
    end,

-- [95/132] [11259] | General Helper | 136 tokens
--   Strings : 'ScreenGuiFly', 'Humanoid'
    [11259] = function(_, _, _, _, _)
        return function(_)
            local m = _[1]
            return function()
                FLYING = false
                if game.Players.LocalPlayer.PlayerGui:FindFirstChild("ScreenGuiFly") then
                    game.Players.LocalPlayer.PlayerGui.ScreenGuiFly:Destroy()
                end
                if flyKeyDown or flyKeyUp then
                    flyKeyDown:Disconnect()
                    flyKeyUp:Disconnect()
                end
                if m.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                    m.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
                end
                pcall(function()
                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                end)
            end
        end
    end,

-- [96/132] [15229] | General Helper | 153 tokens
--   Strings : 'Spirit Tree', 'Level', 'FruitType'
    [15229] = function(_, _)
        return function(_, _)
            return function()
                local _, m, u = next, game:GetService("Workspace").Enemies:GetChildren()
                for B, B in _, m, u do
                    if B.Name ~= "Spirit Tree" then
                        if B:GetAttribute("Level") then
                            if B:GetAttribute("FruitType") then
                                return B
                            end
                        end
                    end
                end
                m, u, _ = next, game:GetService("ReplicatedStorage"):GetChildren()
                for B, B in m, u, _ do
                    if B.Name ~= "Spirit Tree" then
                        if B:GetAttribute("Level") then
                            if B:GetAttribute("FruitType") then
                                return B
                            end
                        end
                    end
                end
            end
        end
    end,

-- [97/132] [11803] | General Helper | 497 tokens
--   Settings: 'Select Weapon', 'Auto Yama'
--   Remotes : 'EliteHunter', 'AbandonQuest'
--   Strings : 'EliteHunter', 'Progress', 'Select Weapon', 'Blox Fruit', 'Auto Yama'
    [11803] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
                    local _ = DetectEliteHunter()
                    if string.find(GetQuestText(), _.Name, 1, true) then
                        while true do
                            task.wait()
                            sizepart(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            UsedualFlock()
                            ClickM1(_)
                            local u = IsMobAlive(_)
                            if if u then not Settings["Auto Yama"] else not u then
                                break
                            end
                        end
                    else
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                    end
                else
                    local _ = game.Workspace.Map:FindFirstChild("Waterfall")
                    if if _ then not game.Workspace.Map.Waterfall:FindFirstChild("SealedKatana") else not _ then
                        toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
                        return
                    end
                    if (game.Workspace.Map.Waterfall.SealedKatana.WorldPivot.Position - m.Character.HumanoidRootPart.Position).Magnitude > 50 then
                        toTarget(game.Workspace.Map.Waterfall.SealedKatana.WorldPivot)
                    elseif game.Workspace.Enemies:FindFirstChild("Ghost") then
                        _ = DetectMob("Ghost")
                        if _ then
                            while true do
                                task.wait()
                                sizepart(_)
                                BringMob(_)
                                UsedualFlock()
                                ClickM1(_)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local m = IsMobAlive(_)
                                if if m then not Settings["Auto Yama"] else not m then
                                    break
                                end
                            end
                        end
                    else
                        fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
                    end
                end
            end
        end
    end,

-- [98/132] [8098] | General Helper | 294 tokens
--   Strings : 'table', '-', 'Blox Fruit'
    [8098] = function(_, _)
        return function(_)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                local _, y, J, O = {}, {}, m() or {}, ipairs
                for m, F in O(J) do
                    if type(F) == "table" then
                        m = u(F.Name or "")
                        local u = if m ~= "" then if m:find("-", 1, true) then m:split("-")[1] else m else m
                        if F.Type == "Blox Fruit" then
                            local J = tonumber(getgenv().tablefruitausea3[m])
                            if J then
                                if J >= B.FruitMinValue then
                                    table.insert(_, {Name = u, Value = J})
                                end
                            end
                        else
                            local J = GetWeaponRarity(m)
                            if J >= B.ItemMinRarity then
                                table.insert(y, {Name = u, Rarity = J})
                            end
                        end
                    end
                end
                table.sort(_, function(m, u)
                    return (m.Value or 0) > (u.Value or 0)
                end)
                table.sort(y, function(m, u)
                    return (m.Rarity or 0) > (u.Rarity or 0)
                end)
                return _, y
            end
        end
    end,

-- [99/132] [1407] | General Helper | 370 tokens
--   Strings : 'Shark Anchor', 'Banana Cat Hub', 'Done Shark Anchor', 'Monster Magnet', 'Shark Tooth Necklace'
    [1407] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            return function()
                if CheckItemInventory("Shark Anchor") then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done Shark Anchor", ShowTime = 5})
                    wait(5)
                    return
                end
                if not (CheckItemInventory("Monster Magnet")) then
                    local _ = CheckItemInventory("Shark Tooth Necklace")
                    if (if _ then not _ else CheckCountItem("Mutant Tooth", 1)) and CheckCountItem("Shark Tooth", 5) then
                        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/Craft"):InvokeServer(unpack({[1] = "Craft", [2] = "ToothNecklace", [3] = 1, [4] = {}}))
                    else
                        local _ = CheckItemInventory("Terror Jaw")
                        if (if _ then not _ else CheckCountItem("Mutant Tooth", 2)) and CheckCountItem("Shark Tooth", 5) and CheckCountItem("Terror Eyes", 1) and CheckCountItem("Fool's Gold", 10) then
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
        end
    end,

-- [100/132] [1726] | General Helper | 131 tokens
--   Strings : 'Waterfall', 'IslandModel', 'Hitbox'
    [1726] = function(_, _, _)
        return function()
            return function()
                local _ = workspace.Map:FindFirstChild("Waterfall") and game.Workspace.Map.Waterfall:FindFirstChild("IslandModel") and workspace.Map.Waterfall.IslandModel:FindFirstChild("Hitbox", true)
                if _ then
                    return _
                end
                local _, m, u = next, getnilinstances()
                for B, B in _, m, u do
                    if B.Name == "Hitbox" then
                        if (B.Position - Vector3.new(5713.53759765625, 38.38311767578125, 255.2017059326172)).Magnitude == 0 then
                            return B
                        end
                    end
                end
            end
        end
    end,

-- [101/132] [12802] | Race V4 Trial | 138 tokens
--   Strings : 'Trial of Carnage'
    [12802] = function(_, _)
        return function(_)
            return function()
                if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage") then
                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position).Magnitude <= 1000 then
                        for _, _ in pairs(game.Workspace.Enemies:GetChildren()) do
                            if IsMobAlive(_) then
                                if (_.HumanoidRootPart.Position - game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position).Magnitude <= 1000 then
                                    return _
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [102/132] [2354] | General Helper | 386 tokens
--   Strings : 'MeshPart', 'rbxassetid://87519803677536', 'rbxassetid://9664674474', 'rbxassetid://14130842310', 'rbxassetid://15672470777'
    [2354] = function(_, _, _)
        return function()
            return function()
                local _, m, u, B = {[1] = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull.Position}, next, workspace.Map.PrehistoricIsland:GetDescendants()
                for y, y in m, u, B do
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://87519803677536" then
                            if math.floor(y.Position.Y) == 293 then
                                _[2] = y.Position
                            end
                        end
                    end
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://9664674474" then
                            if math.floor(y.Position.Y) == 234 then
                                _[3] = y.Position
                            end
                        end
                    end
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://14130842310" then
                            if math.floor(y.Position.Y) == 266 then
                                _[4] = y.Position
                            end
                        end
                    end
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://15672470777" then
                            if math.floor(y.Position.Y) == 86 then
                                _[5] = y.Position
                            end
                        end
                    end
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://5159878936" then
                            if math.floor(y.Position.Y) == 261 then
                                _[6] = y.Position
                            end
                        end
                    end
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://138849514693209" then
                            if math.floor(y.Position.Y) == 242 then
                                _[7] = y.Position
                            end
                        end
                    end
                    if y:IsA("MeshPart") then
                        if y.MeshId == "rbxassetid://87519803677536" then
                            if math.floor(y.Position.Y) == 279 then
                                _[8] = y.Position
                            end
                        end
                    end
                end
                return _
            end
        end
    end,

-- [103/132] [5879] | Soul Guitar Puzzle | 1457 tokens
--   Settings: 'Select Weapon', 'Auto Soul Guitar'
--   Remotes : 'soulGuitarBuy', 'TravelZou', 'TravelDressrosa'
--   Strings : 'soulGuitarBuy', '[You already own this item.]', 'Banana Cat Hub', 'Frag >= 5k', 'Dark Fragment'
    [5879] = function(_, _, _, _)
        return function(_, _, _, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true) == "[You already own this item.]" then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "[You already own this item.]", ShowTime = 5})
                    task.wait(5)
                    return
                end
                if u.Data.Fragments.Value < 5000 then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Frag >= 5k", ShowTime = 5})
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
                    local _, m, y = DetectRequestSoulGuitar()
                    WarnOnce("SoulGuitarFarm", "Soul Guitar: dang farm nguyen lieu (" .. tostring(_[1]) .. ").")
                    if game.PlaceId == m then
                        local m = DetectMob(_)
                        if m then
                            while true do
                                task.wait()
                                sizepart(m)
                                BringMob(m)
                                UsedualFlock()
                                ClickM1(m)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(m.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(m.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                local J = IsMobAlive(m)
                                if if J then not Settings["Auto Soul Guitar"] else not J then
                                    break
                                end
                            end
                        elseif typeof(_) == "table" then
                            if#B[6][B[5]] >= #_ then
                                B[6][B[5]] = {}
                                return
                            end
                            local m = DetectPartSpawnMob(DetectNameTablePart(_))
                            if m then
                                table.insert(B[6][B[5]], DetectNameTablePart(_))
                                while true do
                                    wait()
                                    toTarget(m.CFrame * CFrame.new(0, 60, 0))
                                    local B, J = m.Position, u.Character.HumanoidRootPart
                                    if (B - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto Soul Guitar"] then
                                        break
                                    end
                                end
                                wait(1)
                            end
                        else
                            local m = DetectPartSpawnMob(_, true)
                            if m then
                                Instance.new("IntValue", m).Name = "Ignored"
                                while true do
                                    wait()
                                    toTarget(m.CFrame * CFrame.new(0, 60, 0))
                                    local B, J = m.Position, u.Character.HumanoidRootPart
                                    if (B - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto Soul Guitar"] then
                                        break
                                    end
                                end
                                wait(1)
                            else
                                DeleteIgnoredMobSpawn()
                            end
                        end
                    else
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(y)
                    end
                else
                    WarnOnce("SoulGuitarDark", "Soul Guitar: thieu Dark Fragment, can lam Darkbeard o Sea 2.")
                    if game.PlaceId == getgenv().CheckPlaceId2 then
                        if CheckNameBoss("Darkbeard") then
                            local _ = CheckNameBoss("Darkbeard")
                            if _ then
                                while true do
                                    task.wait()
                                    sizepart(_)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    UsedualFlock()
                                    ClickM1(_)
                                    local m = IsMobAlive(_)
                                    if if m then not Settings["Auto Soul Guitar"] else not m then
                                        break
                                    end
                                end
                            end
                        elseif u.Character:FindFirstChild("Fist of Darkness") or u.Backpack:FindFirstChild("Fist of Darkness") then
                            if (game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.Position - u.Character.HumanoidRootPart.Position).Magnitude <= 5 then
                                equiptool("Fist of Darkness")
                                firetouchinterest(game.Players.LocalPlayer.Character["Fist of Darkness"].Handle, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 0)
                                firetouchinterest(game.Players.LocalPlayer.Character["Fist of Darkness"].Handle, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 1)
                                firetouchinterest(u.Character.HumanoidRootPart, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 0)
                                firetouchinterest(u.Character.HumanoidRootPart, game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection, 1)
                            else
                                toTarget(game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.CFrame)
                            end
                        else
                            local _ = GetNearestChest()
                            if _ then
                                local m
                                while true do
                                    task.wait()
                                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - _.Position).Magnitude <= 5 then
                                        if m then
                                            if tick() - m >= 5 then
                                                Instance.new("IntValue", _).Name = "Ignored"
                                                wait(0.5)
                                            end
                                        else
                                            m = tick()
                                        end
                                        local m, B = game, game
                                        m:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, B)
                                        wait()
                                        B, m = game, game
                                        B:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, m)
                                        TweenManager.CancelCurrent()
                                    else
                                    end
                                    toTarget(_.CFrame, true)
                                    local m = (if _ then not _.Parent else not _) or not Settings["Auto Soul Guitar"] or u.Character:FindFirstChild("Fist of Darkness") or u.Backpack:FindFirstChild("Fist of Darkness")
                                    if m or _:GetAttribute("IsDisabled") or _:FindFirstChild("Ignored") or not _:FindFirstChild("TouchInterest") then
                                        break
                                    end
                                end
                            else
                                local _ = PathFindChest()
                                if _ then
                                    toTarget(_.Part.CFrame)
                                    if (_.Part.Position - u.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                                        Instance.new("IntValue", _).Name = "Ignored"
                                    end
                                else
                                    print("delete")
                                    for _, _ in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                                        if _:FindFirstChild("Ignored") then
                                            _:FindFirstChild("Ignored"):Destroy()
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
        end
    end,

-- [104/132] [76] | General Helper | 73 tokens
--   Remotes : 'GetFruits'
--   Strings : 'GetFruits'
    [76] = function(_, _)
        return function(_)
            return function(_)
                local m, u, B = next, game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
                for y, y in m, u, B do
                    if y.Name == _ then
                        return y
                    end
                end
            end
        end
    end,

-- [105/132] [104] | General Helper | 98 tokens
--   Strings : 'Mesh'
    [104] = function(_, _, _)
        return function(_, m)
            local m = _[1]
            return function(_)
                local u = m(_)
                if not (u) then
                    return nil
                end
                local m = u:FindFirstChild("Mesh")
                if m then
                    if m.Scale.X / 2 >= (u.Position - _).Magnitude then
                        return u
                    else
                        return nil
                    end
                end
                return u
            end
        end
    end,

-- [106/132] [11495] | Cyborg / Law Raid | 1110 tokens
--   Settings: 'Auto Get Fully Cyborg', 'Auto Get Cyborg Hop Collect Chest', 'Auto Get Cyborg', 'Select Weapon'
--   Remotes : 'CyborgTrainer'
--   Strings : 'CyborgTrainer', 'Check', 'Banana Cat Hub', 'Plz Turn Off', 'TravelDressrosa'
    [11495] = function(_, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            local J = _[5]
            return function()
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check") == 2 then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5})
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
                if if u[6][u[5]] then not u[6][u[5]] else not DetectItemPlr("Core Brain") then
                    repeat
                        wait(1)
                        fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
                    until DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") or DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}") or DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}")
                    if DetectkeyCyborg("{color1_Red}Microchip not found.{color1_/}") then
                        B[6][B[5]] = false
                    elseif DetectkeyCyborg("{color1_Green}Please supply a {item1} to continue.{color1_/}") then
                        B[6][B[5]] = true
                    elseif DetectkeyCyborg("{color1_Green}Supply a {item1} to continue.{color1_/}") then
                        B[6][B[5]] = true
                    end
                    u[6][u[5]] = true
                end
                if Settings["Auto Get Fully Cyborg"] and not CheckNameBoss("Order") and not B[6][B[5]] then
                    if DetectItemPlr("Fist of Darkness") then
                        wait(1)
                        repeat
                            wait()
                            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
                        until not DetectItemPlr("Fist of Darkness")
                        wait(0.5)
                        ToggleAutoGetFullyCyborg:SetStage(false)
                        B[6][B[5]] = true
                    else
                        if y[6][y[5]] >= 20 then
                            if Settings["Auto Get Cyborg Hop Collect Chest"] then
                                if not (getgenv().DelayHop) then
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
                        local _ = GetNearestChest()
                        if _ then
                            y[6][y[5]] += 1
                            local m
                            repeat
                                task.wait()
                                if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - _.Position).Magnitude <= 5 then
                                    if m then
                                        if tick() - m >= 5 then
                                            Instance.new("IntValue", _).Name = "Ignored"
                                            wait(0.5)
                                        end
                                    else
                                        m = tick()
                                    end
                                    local m, u = game, game
                                    m:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, u)
                                    wait()
                                    m, u = game, game
                                    m:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, u)
                                    TweenManager.CancelCurrent()
                                else
                                end
                                toTarget(_.CFrame, true)
                            until (if _ then not _.Parent else not _) or not Settings["Auto Get Cyborg"] or _:GetAttribute("IsDisabled") or _:FindFirstChild("Ignored") or not _:FindFirstChild("TouchInterest")
                        else
                            local _ = PathFindChest()
                            if _ then
                                toTarget(_.Part.CFrame)
                                if (_.Part.Position - J.Character.HumanoidRootPart.Position).Magnitude <= 100 or GetNearestChest() then
                                    Instance.new("IntValue", _).Name = "Ignored"
                                end
                            else
                                print("delete")
                                for _, _ in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
                                    if _:FindFirstChild("Ignored") then
                                        _:FindFirstChild("Ignored"):Destroy()
                                    end
                                end
                            end
                        end
                    end
                    return
                end
                if B[6][B[5]] then
                    if DetectItemPlr("Core Brain") then
                        fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
                        return
                    end
                    local _ = CheckNameBoss("Order")
                    if _ then
                        while true do
                            task.wait()
                            sizepart(_)
                            UsedualFlock()
                            ClickM1(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            local m = IsMobAlive(_)
                            if if m then not Settings["Auto Get Cyborg"] else not m then
                                break
                            end
                        end
                    else
                        local _ = DetectItemPlr("Microchip")
                        if if _ then not _ else game.Players.LocalPlayer.Data.Fragments.Value >= 1000 then
                            BuyChipLaw()
                            wait(2)
                        elseif DetectItemPlr("Microchip") then
                            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
                        end
                    end
                end
            end
        end
    end,

-- [107/132] [63] | General Helper | 114 tokens
--   Strings : 'GoldenVortex'
    [63] = function(_, _, _)
        return function(_, _)
            return function()
                local _, m, u = next, workspace.ActiveFishingSpots:GetChildren()
                local B, y = 1 / 0
                for J, O in _, m, u do
                    if O.Name == "GoldenVortex" then
                        J = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - O.Position).Magnitude
                        if J < B then
                            B, y = J, O
                        else
                        end
                    else
                    end
                end
                return y
            end
        end
    end,

-- [108/132] [5218] | Sea Event / Boat | 1021 tokens
--   Settings: 'Auto Sea Event With Friend', 'Auto Sea Event', 'Select Friend', 'Reset Character Buy Boat', 'Select Boat', 'Tween Until Have Sea Event'
--   Remotes : 'BuyBoat'
--   Strings : 'Auto Sea Event With Friend', 'Auto Sea Event', 'Select Friend', 'Reset Character Buy Boat', 'CurrentLocation'
    [5218] = function(_, _, _, _, _)
        return function(_, _, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function(_)
                local y = checkboat()
                if Settings["Auto Sea Event With Friend"] then
                    if Settings["Auto Sea Event"] then
                        toTarget(game:GetService("Players")[Settings["Select Friend"]].Character.HumanoidRootPart.CFrame)
                        return
                    end
                end
                if Settings["Auto Sea Event"] then
                elseif _ then
                else
                    return
                end
                local J = not y or y and m:DistanceFromCharacter(y.VehicleSeat.Position) >= 4000
                if J then
                    local J = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
                    J = if game.PlaceId == getgenv().CheckPlaceId then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375) else J
                    if (J.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                        if (J.Position - m.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                            if game.PlaceId == getgenv().CheckPlaceId then
                                if Settings["Reset Character Buy Boat"] then
                                    local O = m:GetAttribute("CurrentLocation")
                                    if if O then m:GetAttribute("CurrentLocation") ~= "Tiki Outpost" else not O then
                                        if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2" then
                                            m.Character.Humanoid.Health = 0
                                            return
                                        end
                                    end
                                end
                            end
                        end
                        toTarget(J)
                    else
                        local J = Settings["Select Boat"]
                        if not (J) then
                            WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
                            return
                        end
                        J = if J == "Brigade" then "Pirate" .. J else if J == "GrandBrigade" then "Pirate" .. J else J
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", J)
                        task.wait(3)
                    end
                else
                    task.spawn(function()
                        NoclipBoat(y)
                    end)
                    if Settings["Tween Until Have Sea Event"] then
                        local J = CFrame.new(-118834.515625, y.WorldPivot.Y, 999920.0494155884)
                        if m.Character.Humanoid.Sit then
                            u(y, J, 150)
                        else
                            toTarget(y.VehicleSeat.CFrame)
                        end
                    else
                        local J, O = CFrame.new(654.3875732421875, y.WorldPivot.Y, 6321.95947265625), DecectPartRoughSea()
                        if O then
                            task.wait(1)
                            B[6][B[5]] = if B[6][B[5]] == 0 then 7000 else 0
                            Instance.new("IntValue", O).Name = "Ignored"
                            task.wait(0.5)
                        end
                        getgenv().RoughSea = Settings["Teleport Boat Other CFrame if Rough Sea"] and B[6][B[5]] or 0
                        J = if game.PlaceId == getgenv().CheckPlaceId then SelectedZoneCFrame() * CFrame.new(0, y.WorldPivot.Y, 0 + RoughSea) else J
                        if (y.VehicleSeat.Position - J.Position).Magnitude > 200 then
                            O = CFrame.new(J.Position.X, y.WorldPivot.Y, J.Position.Z)
                            if m.Character.Humanoid.Sit then
                                u(y, O, 150)
                            else
                                toTarget(y.VehicleSeat.CFrame)
                            end
                        else
                            if Settings["Auto Repair Ur Ship"] then
                                if m.PlayerGui.Main.BottomHUDList.ShipHealthBar.Visible then
                                    local B = string.gsub(game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.ShipHealthBar.TextLabel.Text, "Ship ", "")
                                    B = string.split(B, "/")
                                    if tonumber(B[1]) < tonumber(B[2]) then
                                        if m:DistanceFromCharacter(y.PrimaryPart.Position) < 20 then
                                            if m.Character.Humanoid.Sit then
                                                m.Character.Humanoid.Sit = false
                                            elseif m.Character:FindFirstChild("_RepairHammer") then
                                                if m.Character._RepairHammer:FindFirstChild("M1UP") then
                                                    m.Character._RepairHammer.M1UP:Destroy()
                                                elseif not (m.Character._RepairHammer:GetAttribute("Repairing")) then
                                                    m.Character._RepairHammer.M1Down:FireServer("Default")
                                                    task.wait(0.5)
                                                end
                                            else
                                                game:GetService("ReplicatedStorage").Remotes.SubclassNetwork.UseSubclass:InvokeServer(unpack({[1] = {Action = "RequestHammer"}}))
                                                task.wait(3)
                                            end
                                        else
                                            m.Character.Humanoid.Sit = false
                                        end
                                        return
                                    end
                                end
                            end
                            if not (_) then
                                if not (m.Character.Humanoid.Sit) then
                                    toTarget(y.VehicleSeat.CFrame)
                                end
                                local _ = CFrame.new(J.Position.X, y.WorldPivot.Y, J.Position.Z)
                                if m.Character.Humanoid.Sit then
                                    u(y, _, 150)
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [109/132] [2049] | Berry Collector | 131 tokens
--   Strings : 'CollectionService', 'BerryBush', 'IgnoredBerry', 'CFrame'
    [2049] = function(_, _)
        return function(_, _, _, m, m, m)
            local m = _[1]
            return function()
                local _, u, B = next, game:GetService("CollectionService"):GetTagged("BerryBush")
                local y, J = 1 / 0
                for O, F in _, u, B do
                    if F.Parent:FindFirstChild("IgnoredBerry") then
                    else
                        O = m:DistanceFromCharacter(F.Parent:GetAttribute("CFrame").Position)
                        if y > O then
                            y, J = O, F
                        else
                        end
                    end
                end
                return J
            end
        end
    end,

-- [110/132] [577] | Cursed Dual Katana (CDK) | 1113 tokens
--   Settings: 'Select Weapon', 'Auto CDK'
--   Strings : 'AutoCDKEvilHell', 'Auto CDK: dang lam Evil Trial 5/5.', 'Hell Dimension', 'Soul Reaper', 'AutoCDKEvilSoulReaper'
    [577] = function(_, _, _, _, _)
        return function(_, _, m, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                WarnOnce("AutoCDKEvilHell", "Auto CDK: dang lam Evil Trial 5/5.")
                if (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - m.Character.HumanoidRootPart.Position).Magnitude > 1000 then
                    if CheckNameBoss("Soul Reaper") then
                        local _ = CheckNameBoss("Soul Reaper")
                        WarnOnce("AutoCDKEvilSoulReaper", "Auto CDK: dang danh Soul Reaper.")
                        while true do
                            task.wait()
                            toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
                            local y = m.Character.Humanoid.Health <= 0 or (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - m.Character.HumanoidRootPart.Position).Magnitude < 1000
                            if y then
                                break
                            end
                        end
                        TweenManager.CancelCurrent()
                        _ = tick()
                        while true do
                            task.wait()
                            local y = tick() - _ >= 5 or (game:GetService("Workspace")._WorldOrigin.Locations["Hell Dimension"].Position - m.Character.HumanoidRootPart.Position).Magnitude < 1000
                            if y then
                                break
                            end
                        end
                    else
                        local _ = m.Character:FindFirstChild("Hallow Essence")
                        if if _ then not _ else not m.Backpack:FindFirstChild("Hallow Essence") then
                            WarnOnce("AutoCDKEvilBones", "Auto CDK: dang farm Bones de lay Hallow Essence.")
                            local _ = DetectMob(u)
                            if _ then
                                while true do
                                    task.wait()
                                    sizepart(_)
                                    BringMob(_)
                                    equiptool(NameWeapon("Sword"))
                                    ClickM1(_)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    local y = IsMobAlive(_)
                                    if if y then not Settings["Auto CDK"] else not y then
                                        break
                                    end
                                end
                            elseif typeof(u) == "table" then
                                if#B[6][B[5]] >= #u then
                                    B[6][B[5]] = {}
                                    return
                                end
                                local _ = DetectPartSpawnMob(DetectNameTablePart(u))
                                if _ then
                                    table.insert(B[6][B[5]], DetectNameTablePart(u))
                                    while true do
                                        wait()
                                        toTarget(_.CFrame * CFrame.new(0, 60, 0))
                                        local B, y = _.Position, m.Character.HumanoidRootPart
                                        if (B - y.Position).Magnitude <= 100 or DetectMob(u) or not Settings["Auto CDK"] then
                                            break
                                        end
                                    end
                                    wait(1)
                                end
                            else
                                local _ = DetectPartSpawnMob(u, true)
                                if _ then
                                    Instance.new("IntValue", _).Name = "Ignored"
                                    while true do
                                        wait()
                                        toTarget(_.CFrame * CFrame.new(0, 60, 0))
                                        local B, y = _.Position, m.Character.HumanoidRootPart
                                        if (B - y.Position).Magnitude <= 100 or DetectMob(u) or not Settings["Auto CDK"] then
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
                            if (m.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.Position).Magnitude > 8 then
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
                            local _ = DetectMobHell()
                            sizepart(_)
                            toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            equiptool(NameWeapon("Sword"))
                            getgenv().ClickM1(_)
                        until not DetectMobCDK()
                    else
                        local _ = TourchEvil5()
                        if _ then
                            WarnOnce("AutoCDKEvilTorch", "Auto CDK: dang kich hoat Torch " .. _ .. " trong Hell Dimension.")
                            repeat
                                task.wait()
                                if (m.Character.HumanoidRootPart.Position - game:GetService("Workspace").Map.HellDimension["Torch" .. _].Position).Magnitude > 5 then
                                    toTarget(game:GetService("Workspace").Map.HellDimension["Torch" .. _].CFrame)
                                else
                                    fireproximityprompt(game:GetService("Workspace").Map.HellDimension["Torch" .. _].ProximityPrompt, 0)
                                    fireproximityprompt(game:GetService("Workspace").Map.HellDimension["Torch" .. _].ProximityPrompt, 1)
                                end
                            until DetectMobCDK()
                            m.Character.HumanoidRootPart.CFrame = m.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
                        else
                            WarnOnce("AutoCDKEvilHellWait", "Auto CDK: dang cho enemy hoac Torch trong Hell Dimension.")
                        end
                    end
                end
            end
        end
    end,

-- [111/132] [8337] | Skill Cooldown | 95 tokens
--   Strings : 'Cooldown', 'ZCooldown', 'XCooldown', 'CCooldown', 'VCooldown'
    [8337] = function(_, _, _, _)
        return function(_)
            return function(_)
                if not (_) then
                    return false
                end
                if _:find("Cooldown") then
                    if _:find("ZCooldown") then
                        return true
                    elseif _:find("XCooldown") then
                        return true
                    elseif _:find("CCooldown") then
                        return true
                    elseif _:find("VCooldown") then
                        return true
                    end
                end
                return false
            end
        end
    end,

-- [112/132] [16] | General Helper | 179 tokens
    [16] = function(_, _)
        return function(_, _)
            return function(_, m)
                local u, B, y, J, O, F, t = require(game:GetService("ReplicatedStorage").Modules.CombatUtil), getgenv().getBladeHits, _.Character, {_.Character.HumanoidRootPart}, 1 / 0
                for V, a in B(y, J, m, true) do
                    V = u:GetRigOfHitPart(a)
                    if V then
                        if u:IsVulnerable(V) then
                            local m = (_.Character.HumanoidRootPart.Position - a.Position).Magnitude
                            if m < O then
                                O, F, t = m, V, a
                            else
                            end
                        else
                        end
                    else
                    end
                end
                if F then
                    if t then
                        return {F, t}
                    end
                end
                return nil
            end
        end
    end,

-- [113/132] [14522] | General Helper | 96 tokens
--   Strings : 'DragonEgg', 'Molten', 'ProximityPrompt'
    [14522] = function(_, _, _)
        return function()
            return function()
                if#workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() > 0 then
                    for _, _ in workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() do
                        if _.Name == "DragonEgg" then
                            if _:FindFirstChild("Molten") then
                                if _.Molten:FindFirstChild("ProximityPrompt") then
                                    return _
                                end
                            end
                        end
                    end
                end
            end
        end
    end,

-- [114/132] [601] | Kitsune Island / Azure Ember | 1176 tokens
--   Settings: 'Use Click M1 Fruit For Sea Event', 'Use Dragonstorm For Sea Event', 'Use Click M1 Skull Guitar For Sea Event', 'Auto Change Dragonstorm When Kill Boat', 'Auto Change Dragonstorm With Skull Guitar', 'Auto Sea Event'
--   Strings : 'Select Sea Events', 'Only Farm Ship Brigade', 'NoSeaEvent', 'Chua chon su kien nao o Sea Event > Sele', 'Terrorshark'
    [601] = function(_, _, _, _)
        return function(_, _)
            local m = _[1]
            local u = _[2]
            return function()
                if not (StackFarmOther) then
                    return
                end
                local _ = false
                for B, y in next, SafeMultiSelect("Select Sea Events"), nil do
                    if y and B ~= "Only Farm Ship Brigade" then
                        _ = true
                        break
                    end
                end
                if not (_) then
                    WarnOnce("NoSeaEvent", "Chua chon su kien nao o Sea Event > Select Sea Events.")
                    return
                end
                local _ = DetectSeaEvents()
                if _ then
                    m()
                    if _.Name == "Terrorshark" then
                        getgenv().PathTerrorshark = _
                    end
                    getgenv().PathSpinBoat = _
                    repeat
                        task.wait()
                        local m, B = _:FindFirstChild("HumanoidRootPart"), _:FindFirstChildWhichIsA("Humanoid")
                        local y
                        if Settings["Use Click M1 Fruit For Sea Event"] then
                            if Settings["Use Dragonstorm For Sea Event"] then
                            else
                                if NameWeapon("Blox Fruit") == "Kitsune-Kitsune" then
                                    if m then
                                        if B then
                                            if B.Health > 0 then
                                                local J = m.CFrame.LookVector * Vector3.new(1, 0, 1)
                                                y = CFrame.new(m.Position + Vector3.new(0, 17.39, 0) + (J.Magnitude > 0.01 and J.Unit or Vector3.new(0, 0, -1)) * 4.66)
                                            else
                                            end
                                        else
                                        end
                                    else
                                    end
                                else
                                end
                            end
                        else
                        end
                        m = _:FindFirstChild("Engine") and _:FindFirstChild("Health") and not Settings["Use Dragonstorm For Sea Event"] and not Settings["Use Click M1 Skull Guitar For Sea Event"] and not Settings["Auto Change Dragonstorm When Kill Boat"]
                        TeleportSeaEvents(_, y, m)
                        if _:FindFirstChildWhichIsA("Humanoid") then
                            if Settings["Use Dragonstorm For Sea Event"] then
                                if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                                    B = NameWeapon("Gun")
                                    if if B then NameWeapon("Gun") ~= "Dragonstorm" else not B then
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                                    end
                                end
                                equiptool(NameWeapon("Gun"))
                                SpamGunDragonStorm(_.HumanoidRootPart)
                                if u:DistanceFromCharacter(_.HumanoidRootPart.Position) < 400 then
                                    UseSkillGun()
                                end
                            elseif Settings["Use Click M1 Fruit For Sea Event"] then
                                equiptool(NameWeapon("Blox Fruit"))
                                local B = NameWeapon("Blox Fruit")
                                if u.Character:FindFirstChild(B) then
                                    if u.Character[B]:FindFirstChild("LeftClickRemote") then
                                        getgenv().UseFruitM1(_, nil, y)
                                    end
                                end
                            else
                                UsedualFlock()
                                ClickM1(_, true)
                            end
                        else
                            local B = _:FindFirstChild("HumanoidRootPart") or _:FindFirstChild("Engine")
                            if B then
                                if _.Name == "SeaBeast1" then
                                    getgenv().PathSeaBeast = _
                                    getgenv().AimPos = CFrame.new(B.Position.X, 40, B.Position.Z)
                                else
                                    getgenv().AimPos = m and CFrame.new(B.Position.X, math.max(B.Position.Y + 10, 8), B.Position.Z) or CFrame.new(u.Character.HumanoidRootPart.Position.X, -58, u.Character.HumanoidRootPart.Position.Z)
                                end
                                if Settings["Use Dragonstorm For Sea Event"] then
                                    if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                                        local m = NameWeapon("Gun")
                                        if if m then NameWeapon("Gun") ~= "Dragonstorm" else not m then
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                                        end
                                    end
                                    equiptool(NameWeapon("Gun"))
                                    SpamGunDragonStorm(B)
                                    if u:DistanceFromCharacter(B.Position) < 400 then
                                        UseSkillGun()
                                    end
                                elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
                                    if Settings["Auto Change Dragonstorm With Skull Guitar"] then
                                        local m = NameWeapon("Gun")
                                        if if m then NameWeapon("Gun") ~= "Skull Guitar" else not m then
                                            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Skull Guitar"}))
                                        end
                                    end
                                    equiptool(NameWeapon("Gun"))
                                    SpamGunSkullGuitar(B)
                                    if u:DistanceFromCharacter(B.Position) < 400 then
                                        UseSkillGun()
                                    end
                                elseif Settings["Auto Change Dragonstorm When Kill Boat"] and _:FindFirstChild("Health") and _.Health.Value > 0 and _:FindFirstChild("Engine") then
                                    local m = NameWeapon("Gun")
                                    if if m then NameWeapon("Gun") ~= "Dragonstorm" else not m then
                                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "LoadItem", [2] = "Dragonstorm"}))
                                    end
                                    equiptool(NameWeapon("Gun"))
                                    SpamGunDragonStorm(B)
                                    if u:DistanceFromCharacter(B.Position) < 400 then
                                        UseSkillGun()
                                    end
                                elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" and _.Name == "SeaBeast1" then
                                    equiptool(NameWeapon("Blox Fruit"))
                                    local m = NameWeapon("Blox Fruit")
                                    if u.Character:FindFirstChild(m) then
                                        if u.Character[m]:FindFirstChild("LeftClickRemote") then
                                            getgenv().UseFruitM1(_)
                                        end
                                    end
                                elseif Settings["Use Click M1 Fruit For Sea Event"] and NameWeapon("Blox Fruit") ~= "Kitsune-Kitsune" then
                                    if u:DistanceFromCharacter(B.Position) < 400 then
                                        AutoAllSkill()
                                    end
                                elseif u:DistanceFromCharacter(B.Position) < 400 then
                                    AutoUseSkillSeabeast()
                                end
                            end
                        end
                    until (if _ then not _.Parent else not _) or not Settings["Auto Sea Event"] or _:FindFirstChild("Health") and _.Health.Value == 0 or _:FindFirstChildWhichIsA("Humanoid") and _.Humanoid.Health == 0 or not StackFarmOther
                else
                    getgenv().PathSeaBeast = false
                    getgenv().PathTerrorshark = false
                    getgenv().PathSpinBoat = false
                    BuyBoatAndTeleBoat()
                end
            end
        end
    end,

-- [115/132] [16110] | General Helper | 161 tokens
--   Settings: 'Select Players Multi'
--   Strings : 'Select Players Multi'
    [16110] = function(_, m)
        return function(m, m, u, u)
            local u = m[1]
            return function(m)
                local B = {}
                if Settings["Select Players Multi"] and not m then
                    for m, y in next, Settings["Select Players Multi"], nil do
                        if y then
                            B[m] = true
                        end
                    end
                end
                local m, y = pairs, table.pack(game:GetService("Players"):GetChildren())
                for J, J in m(table.unpack(y, 1, y.n)) do
                    if J.Name ~= u.Name then
                        if not (table.find(B, J.Name)) then
                            B[J.Name] = false
                        end
                    end
                end
                return B
            end
        end
    end,

-- [116/132] [7457] | General Helper | 214 tokens
--   Settings: 'Speed Boat Auto Drive'
--   Strings : 'Speed Boat Auto Drive'
    [7457] = function(_, _, _)
        return function(_)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                local _ = ipairs
                for y, J in _(m) do
                    while _G.autoDrive and task.wait(0.1) do
                        local _ = checkboatFind()
                        if not _ then
                            return
                        end
                        y = u(_, J)
                        if (_.PrimaryPart.Position - J).Magnitude < 10 then
                            _.PrimaryPart.ThrottleFloat = 0
                            _.PrimaryPart.Throttle = 0
                            break
                        end
                        spawn(function()
                            _.VehicleSeat.MaxSpeed = Settings["Speed Boat Auto Drive"] or 300
                            NoclipBoat(_)
                        end)
                        if math.abs(y) > 5 then
                            B(_, J)
                            _.PrimaryPart.ThrottleFloat = 0
                            _.PrimaryPart.Throttle = 0
                        else
                            _.PrimaryPart.ThrottleFloat = 1
                            _.PrimaryPart.Throttle = 1
                        end
                    end
                end
            end
        end
    end,

-- [117/132] [15793] | Mirage Island / Gear | 91 tokens
--   Strings : 'MysticIsland', 'MeshPart', 'rbxassetid://6745037796'
    [15793] = function(_, _)
        return function(_, _, _)
            return function()
                if not (game.workspace.Map:FindFirstChild("MysticIsland")) then
                    return nil
                end
                for _, _ in pairs(game:GetService("Workspace").Map.MysticIsland:GetDescendants()) do
                    if _:IsA("MeshPart") then
                        if _.MeshId == "rbxassetid://6745037796" then
                            return _
                        end
                    end
                end
            end
        end
    end,

-- [118/132] [116] | General Helper | 163 tokens
--   Strings : 'HumanoidRootPart', 'Humanoid', 'BasePart', 'FloatForce'
    [116] = function(_, _, _)
        return function(_, m, m)
            local m = _[1]
            return function(_)
                getgenv().noclip = _
                local u = m.Character
                if not (u) then
                    return
                end
                local m, B = u:FindFirstChild("HumanoidRootPart"), u:FindFirstChildOfClass("Humanoid")
                if not (_) then
                    for _, _ in ipairs(u:GetDescendants()) do
                        if _:IsA("BasePart") then
                            _.CanCollide = true
                        end
                    end
                    if B then
                        B.PlatformStand = false
                    end
                    if m then
                        if m:FindFirstChild("FloatForce") then
                            if not (ToggleNoclip()) then
                                m.FloatForce:Destroy()
                            end
                        end
                    end
                end
            end
        end
    end,

-- [119/132] [16154] | Ghoul / Race | 947 tokens
--   Settings: 'Select Weapon', 'Auto Get Ghoul', 'Hop Server Get Ghoul'
--   Remotes : 'Ectoplasm'
--   Strings : 'TravelDressrosa', 'Ghoul', 'Ectoplasm', 'BuyCheck', 'Change'
    [16154] = function(_, _)
        return function(_, _, _)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            return function()
                if game.PlaceId ~= getgenv().CheckPlaceId2 then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "TravelDressrosa"}))
                    return
                end
                if game:GetService("Players").LocalPlayer.Data.Race.Value == "Ghoul" or game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", 4, true) == 2 or game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4, true) == 1 then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Plz Turn Off", ShowTime = 5})
                    wait(5)
                    return
                end
                if not (CheckCountItem("Ectoplasm", 100)) then
                    local _ = {"Ship Deckhand", "Ship Steward", "Ship Officer", "Ship Engineer"}
                    local y = DetectMob(_)
                    if y then
                        while true do
                            task.wait()
                            sizepart(y)
                            BringMob(y)
                            UsedualFlock()
                            ClickM1(y)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(y.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            local J = IsMobAlive(y)
                            if if J then not Settings["Auto Get Ghoul"] else not J then
                                break
                            end
                        end
                    elseif typeof(_) == "table" then
                        if#u[6][u[5]] >= #_ then
                            u[6][u[5]] = {}
                            return
                        end
                        local y = DetectPartSpawnMob(DetectNameTablePart(_))
                        if y then
                            table.insert(u[6][u[5]], DetectNameTablePart(_))
                            while true do
                                wait()
                                toTarget(y.CFrame * CFrame.new(0, 60, 0))
                                local u, J = y.Position, B.Character.HumanoidRootPart
                                if (u - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto Get Ghoul"] then
                                    break
                                end
                            end
                            wait(1)
                        end
                    else
                        local u = DetectPartSpawnMob(_, true)
                        if u then
                            Instance.new("IntValue", u).Name = "Ignored"
                            while true do
                                wait()
                                toTarget(u.CFrame * CFrame.new(0, 60, 0))
                                local y, J = u.Position, B.Character.HumanoidRootPart
                                if (y - J.Position).Magnitude <= 100 or DetectMob(_) or not Settings["Auto Get Ghoul"] then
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
                    if (CFrame.new(918.615234, 122.202454, 33454.3789, -0.999998808, 0, 0.00172644004, 0, 1, 0, -0.00172644004, 0, -0.999998808).Position - B.Character.HumanoidRootPart.Position).Magnitude <= 8 then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({[1] = "Ectoplasm", [2] = "BuyCheck", [3] = 4}))
                        v352 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 4)
                    else
                        toTarget(CFrame.new(918.615234, 122.202454, 33454.3789, -0.999998808, 0, 0.00172644004, 0, 1, 0, -0.00172644004, 0, -0.999998808))
                    end
                else
                    local _ = CheckNameBoss("Cursed Captain")
                    if _ then
                        while true do
                            task.wait()
                            sizepart(_)
                            UsedualFlock()
                            ClickM1(_)
                            if Settings["Select Weapon"] == "Blox Fruit" then
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                            else
                                toTarget(CFrame.new(_.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                            end
                            local u = IsMobAlive(_)
                            if if u then not Settings["Auto Get Ghoul"] else not u then
                                break
                            end
                        end
                        wait(5)
                    else
                        if Settings["Hop Server Get Ghoul"] then
                            SpecialHop("Cursed Captain")
                        end
                        m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Wating Boss Spawn", ShowTime = 5})
                        wait(5)
                    end
                end
            end
        end
    end,

-- [120/132] [13173] | General Helper | 143 tokens
--   Strings : 'Temple of Time', 'Corridor'
    [13173] = function(_, _)
        return function(_, _)
            return function()
                local _, m, u = next, game.Workspace.Characters:GetChildren()
                local B = 0
                for y, J in _, m, u do
                    y = GetOtherPlayerRaces()[J.Name]
                    B = if y then if DetectNameAbility(J.HumanoidRootPart) then if (J.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][y .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude < 100 then B + 1 else B else B else B
                end
                if B >= 2 then
                    return true
                end
            end
        end
    end,

-- [121/132] [12460] | Cursed Dual Katana (CDK) | 1248 tokens
--   Settings: 'Select Weapon', 'Auto CDK'
--   Remotes : 'LoadItem', 'CDKQuest', 'Bones'
--   Strings : 'Tushita', 'Yama', 'AutoCDKItems', 'Auto CDK: can ca Tushita va Yama truoc.', 'AutoCDKMastery'
    [12460] = function(_, _)
        return function(_, _, _, m, m)
            local m = _[1]
            local u = _[2]
            return function()
                local _ = CheckItemInventory("Tushita")
                if if _ then not CheckItemInventory("Yama") else not _ then
                    WarnOnce("AutoCDKItems", "Auto CDK: can ca Tushita va Yama truoc.")
                    wait(5)
                    return
                end
                if CheckItemInventory("Tushita") and CheckItemInventory("Yama") then
                    _ = CheckMasterSword("Yama", 350)
                    if if _ then not CheckMasterSword("Tushita", 350) else not _ then
                        WarnOnce("AutoCDKMastery", "Auto CDK: nang mastery ca Yama va Tushita len 350.")
                        wait(5)
                        return
                    end
                    if not (m.Character:FindFirstChild("Tushita")) then
                        if not (m.Backpack:FindFirstChild("Tushita")) then
                            if not (m.Character:FindFirstChild("Yama")) then
                                if not (m.Backpack:FindFirstChild("Yama")) then
                                    WarnOnce("AutoCDKLoadSword", "Auto CDK: dang load Tushita de bat dau trial.")
                                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", "Tushita")
                                    return
                                end
                            end
                        end
                    end
                    getgenv().Good = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Good
                    getgenv().Evil = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Evil
                    local _ = if getgenv().Good == 4 and getgenv().Evil == 3 then "Pedestal2" else if getgenv().Good == 3 then if getgenv().Evil == 4 then "Pedestal1" else nil else nil
                    if _ then
                        WarnOnce("AutoCDKPedestal", "Auto CDK: dang dat thanh kiem vao " .. _ .. ".")
                        if (game:GetService("Workspace").Map.Turtle.Cursed[_].Position - m.Character.HumanoidRootPart.Position).Magnitude < 10 then
                            fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed[_].ProximityPrompt)
                        else
                            toTarget(game:GetService("Workspace").Map.Turtle.Cursed[_].CFrame)
                        end
                    end
                    if require(game.ReplicatedStorage.DialogueController).Active then
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
                    end
                    if getgenv().Good == 4 and getgenv().Evil == 4 then
                        local _, B, y, J = game:GetService("Workspace").Map.Turtle.Cursed, next, game.Workspace.Enemies:GetChildren()
                        local O
                        for F, F in B, y, J do
                            if F.Name == "Cursed Skeleton Boss" then
                                if IsMobAlive(F) then
                                    O = F
                                    break
                                end
                            end
                        end
                        if O then
                            WarnOnce("AutoCDKFinalBoss", "Auto CDK: dang danh Cursed Skeleton Boss.")
                            while true do
                                task.wait()
                                sizepart(O)
                                equiptool(NameWeapon("Sword"))
                                ClickM1(O)
                                if Settings["Select Weapon"] == "Blox Fruit" then
                                    toTarget(CFrame.new(O.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                else
                                    toTarget(CFrame.new(O.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                end
                                y = IsMobAlive(O)
                                if if y then not Settings["Auto CDK"] else not y then
                                    break
                                end
                            end
                            return
                        end
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
                        if _.PlacedGem.Transparency == 0 then
                            CDKGemSeenAt = CDKGemSeenAt or os.clock()
                        else
                            CDKGemSeenAt = nil
                        end
                        J = CDKGemSeenAt
                        if if J then os.clock() - CDKGemSeenAt < 1 else not J then
                            WarnOnce("AutoCDKFinalPedestal", "Auto CDK: ca hai trial xong; dang den Pedestal3 de dat gem.")
                            if (_.Pedestal3.Position - m.Character.HumanoidRootPart.Position).Magnitude > 10 then
                                toTarget(_.Pedestal3.CFrame)
                            elseif not (CDKGemSeenAt) then
                                if os.clock() - (CDKPromptAt or 0) > 2 then
                                    CDKPromptAt = os.clock()
                                    WarnOnce("AutoCDKPlaceGem", "Auto CDK: dang kich hoat Pedestal3 de dat gem.")
                                    fireproximityprompt(_.Pedestal3.ProximityPrompt)
                                end
                            end
                            return
                        end
                        WarnOnce("AutoCDKFinalBossWait", "Auto CDK: gem da dat; dang cho Cursed Skeleton Boss xuat hien.")
                        toTarget(_.BossSpawn.CFrame)
                        if os.clock() - (CDKEntranceAt or 0) > 2 then
                            CDKEntranceAt = os.clock()
                            u.TouchPortalPart(m.Character.HumanoidRootPart, _.EntranceTouch)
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
        end
    end,

-- [122/132] [53] | General Helper | 577 tokens
--   Strings : 'Gun', 'CFrame', 'Instance', 'BasePart', 'HumanoidRootPart'
    [53] = function(_, m)
        return function(m, m, u)
            return function(u, B)
                spawn(function()
                    local y = m[1].Character
                    B = B or NameWeapon("Gun")
                    local J = y and B and y:FindFirstChild(B)
                    local O = typeof(u) == "CFrame" and {CFrame = u, Position = u.Position} or typeof(u) == "Instance" and (u:IsA("BasePart") and u or u:FindFirstChild("HumanoidRootPart") or u:FindFirstChild("Hitbox") or u:IsA("Model") and u.PrimaryPart) or type(u) == "table" and (u.HumanoidRootPart or u.CFrame and u.Position and u)
                    if not J or not O then
                        return
                    elseif require(m[2].CombatUtil):IsGunReloading(J) then
                        return
                    end
                    local u = getupvalues(require(m[3].Controllers.CombatController).Attack)[9]
                    if type(u) ~= "function" then
                        return
                    end
                    if B == "Dragonstorm" then
                        local F, t = m[4](u)
                        m[3].Remotes.Validator2:FireServer(F, t)
                        m[2].Net:FindFirstChild("RE/ShootGunEvent"):FireServer(O.Position, {O})
                        task.wait(J.Cooldown.Value)
                        return
                    end
                    local F, t = ipairs, table.pack(getupvalues(u))
                    local V
                    for a, a in F(table.unpack(t, 1, t.n)) do
                        if type(a) == "table" then
                            if type(m[5](a, "getTargetInfo")) == "function" then
                                V = a
                                break
                            end
                        end
                    end
                    if not (V) then
                        return
                    end
                    F, t = V.getTargetInfo, game:GetService("UserInputService")
                    V.getTargetInfo = function()
                        return {Part = O}
                    end
                    local _ = {}
                    _.UserInputType = t.TouchEnabled and not t.MouseEnabled and Enum.UserInputType.Touch or Enum.UserInputType.MouseButton1
                    _.Position = Vector3.new(0.0, 0.0, 0.0)
                    if B == "Skull Guitar" or B == "Cannon" then
                        if type(getthreadidentity) ~= "function" then
                            V.getTargetInfo = F
                            return
                        elseif type(setthreadidentity) ~= "function" then
                            V.getTargetInfo = F
                            return
                        end
                        t, y = pcall(getthreadidentity)
                        if t then
                            if y == nil then
                                V.getTargetInfo = F
                                return
                            end
                        else
                            V.getTargetInfo = F
                            return
                        end
                        pcall(function()
                            setthreadidentity(2)
                            u(J, _)
                        end)
                        pcall(setthreadidentity, y)
                    else
                        ShootGunGeneric(u, J, _)
                    end
                    V.getTargetInfo = F
                end)
            end
        end
    end,

-- [123/132] [484] | General Helper | 105 tokens
    [484] = function(_, _, _, _)
        return function(_, m, m, m)
            local m = _[1]
            return function()
                local _, u = m:GetNearestNPC(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, 2600)[1], math.floor
                local B = (m:GetDistance(_) - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude / 10
                return (u(B))
            end
        end
    end,

-- [124/132] [47] | General Helper | 283 tokens
--   Strings : 'Lv.', ' %pLv. %d+%p', 'Part'
    [47] = function(_, _)
        return function(_, _, _)
            return function(_, m, u, B)
                local y, J = {}, if string.find(_, "Lv.") then _:gsub(" %pLv. %d+%p", "") else nil
                for O, F in pairs(TableMobSpawn) do
                    O = if string.find(F.Name, "Lv.") then F.Name:gsub(" %pLv. %d+%p", "") else nil
                    if F:IsA("Part") then
                        if O and O == _ then
                            table.insert(y, F)
                        elseif _ == F.Name then
                            table.insert(y, F)
                        elseif J then
                            if F.Name == J then
                                table.insert(y, F)
                            end
                        end
                    end
                end
                if u then
                    local u, J = 1 / 0
                    for O, F in next, y, nil do
                        O = (m.HumanoidRootPart.Position - F.Position).Magnitude
                        if u > O then
                            u, J = O, F
                        else
                        end
                    end
                    return J
                else
                    _ = {}
                    for m, m in next, y, nil do
                        if (B.Position - m.Position).Magnitude <= 200 then
                            table.insert(_, m)
                        end
                    end
                    if#_ < #y then
                        return true
                    end
                end
            end
        end
    end,

-- [125/132] [68] | General Helper | 63 tokens
    [68] = function(_, _, _)
        return function(_, _)
            return function(_, m)
                for u, u in pairs(_:GetChildren()) do
                    if string.match(u.Name, m) then
                        return u
                    end
                end
                return nil
            end
        end
    end,

-- [126/132] [12639] | Race V4 Trial | 76 tokens
--   Strings : 'TouchInterest', 'TrialTeleport'
    [12639] = function(_, _, _)
        return function()
            return function()
                local _, m, u = next, workspace.Map.PrehistoricIsland:GetDescendants()
                for B, B in _, m, u do
                    if B.Name == "TouchInterest" then
                        if B.Parent.Name ~= "TrialTeleport" then
                            return true
                        end
                    end
                end
            end
        end
    end,

-- [127/132] [37] | Server Hop | 205 tokens
--   Settings: 'Time Hop Server'
--   Strings : 'Time Hop Server', '<Color=Red>Banana Cat Hub : ', 'Chờ ', 'Wait ', ' giây [Đổi máy chủ]'
    [37] = function(_, _)
        return function(_, _)
            return function(_, m, u)
                local B = not u
                if B and HoldingChalice() then
                    task.wait(1)
                    return
                end
                local function y()
                    HopToRandomServer(nil, u)
                end
                local u = _ or (Settings["Time Hop Server"] or 5)
                require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : " .. (getgenv().__BF_UiVietnamese and "Chờ " or "Wait ") .. u .. (getgenv().__BF_UiVietnamese and " giây [Đổi máy chủ]" or "s [Hop Server]") .. "<Color=/>"):Display()
                while wait(u) do
                    if m and (m()) then
                        return
                    elseif B then
                        if HoldingChalice() then
                            return
                        end
                    elseif B then
                        return
                    end
                    require(game:GetService("ReplicatedStorage").Notification).new("<Color=Red>Banana Cat Hub : " .. (getgenv().__BF_UiVietnamese and "Đổi máy chủ" or "Hop Server") .. "<Color=/>"):Display()
                    y()
                end
            end
        end
    end,

-- [128/132] [4581] | Weapon Upgrade | 1331 tokens
--   Settings: 'Select Weapon', 'Auto Upgrade Race V2-V3 Draco'
--   Remotes : 'BuyBoat'
--   Strings : 'Draco', 'Banana Cat Hub', 'Change Race Draco plz', 'Primordial Reign', 'Done V3 Draco'
    [4581] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            local u = _[2]
            local B = _[3]
            local y = _[4]
            return function()
                if game.Players.LocalPlayer.Data.Race.Value ~= "Draco" then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Change Race Draco plz", ShowTime = 5})
                    wait(5)
                    return
                elseif DetectItemPlr("Primordial Reign") then
                    m[6][m[5]].CreateNoti({Title = "Banana Cat Hub", Desc = "Done V3 Draco", ShowTime = 5})
                    wait(5)
                    return
                end
                local _, m = workspace.NPCs:FindFirstChild("Dragon Wizard") or game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Wizard") or NPCManager.getNPCsByName("Dragon Wizard")[1]._modelState._instance, getgenv().QuestDraco
                local J = if m then getgenv().QuestDraco and not table.find(u, getgenv().QuestDraco.AvailableVQuest) else not m
                if J then
                    if B:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                        toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                    else
                        getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Speak"})
                        wait(1)
                        if getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V2" or getgenv().QuestDraco.AvailableVQuest == "V3" then
                            game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Begin"})
                            getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Speak"})
                        end
                    end
                elseif getgenv().QuestDraco.AvailableVQuest == "V2TurnInReady" then
                    game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
                    getgenv().QuestDraco = nil
                elseif getgenv().QuestDraco.AvailableVQuest == "V3TurnInReady" then
                    game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
                    getgenv().QuestDraco = nil
                elseif getgenv().QuestDraco.AvailableVQuest == "V2InProgress" then
                    if CheckCountItem("Fire Flower", 5) then
                        if B:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                            toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                        else
                            game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
                            getgenv().QuestDraco = nil
                        end
                    else
                        m = DetectFireFlower()
                        if m then
                            toTarget(m.PrimaryPart.CFrame)
                            if B:DistanceFromCharacter(m.PrimaryPart.Position) < 8 then
                                fireproximityprompt(m.ProximityPrompt, 1)
                            end
                        else
                            local m = DetectMob("Forest Pirate")
                            if m then
                                while true do
                                    task.wait()
                                    sizepart(m)
                                    BringMob(m)
                                    UsedualFlock()
                                    ClickM1(m)
                                    if Settings["Select Weapon"] == "Blox Fruit" then
                                        toTarget(CFrame.new(m.HumanoidRootPart.Position) * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                                    else
                                        toTarget(CFrame.new(m.HumanoidRootPart.Position) * CFrame.new(7, 20, 0))
                                    end
                                    local u = IsMobAlive(m)
                                    if if u then not Settings["Auto Upgrade Race V2-V3 Draco"] else not u then
                                        break
                                    end
                                end
                            else
                                local m = DetectPartSpawnMob("Forest Pirate", true)
                                if m then
                                    Instance.new("IntValue", m).Name = "Ignored"
                                    while true do
                                        wait()
                                        toTarget(m.CFrame * CFrame.new(0, 60, 0))
                                        local u, J = m.Position, B.Character.HumanoidRootPart
                                        if (u - J.Position).Magnitude <= 100 or DetectMob("Forest Pirate") or not Settings["Auto Upgrade Race V2-V3 Draco"] or wait(1) then
                                            break
                                        end
                                    end
                                else
                                    DeleteIgnoredMobSpawn()
                                end
                            end
                        end
                    end
                elseif getgenv().QuestDraco.AvailableVQuest == "V3InProgress" then
                    SaveSettings("V3InProgress", true)
                    if getgenv().KilledTerroshark then
                        if B:DistanceFromCharacter(_.HumanoidRootPart.Position) > 8 then
                            toTarget(_.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
                        else
                            game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete"})
                            getgenv().QuestDraco = nil
                            getgenv().KilledTerroshark = false
                        end
                    else
                        local _, m = CheckNameBoss("Terrorshark"), checkboat()
                        if _ then
                            while true do
                                task.wait()
                                TeleportSeaEvents(_)
                                local u = _:FindFirstChild("HumanoidRootPart")
                                getgenv().AimPos = CFrame.new(u.Position.X, 40, u.Position.Z)
                                UsedualFlock()
                                ClickM1(_, true)
                                u = IsMobAlive(_)
                                if if u then not Settings["Auto Upgrade Race V2-V3 Draco"] else not u then
                                    break
                                end
                            end
                            getgenv().KilledTerroshark = true
                        elseif m then
                            local _ = DecectPartRoughSea()
                            if _ then
                                wait(1)
                                y[6][y[5]] = if y[6][y[5]] == 0 then 7000 else 0
                                Instance.new("IntValue", _).Name = "Ignored"
                                wait(0.5)
                            end
                            getgenv().RoughSea = y[6][y[5]]
                            _ = CFrame.new(-32975.9921875, m.WorldPivot.Y, 25963.7109375) * CFrame.new(0, m.WorldPivot.Y, 0 + RoughSea)
                            if B.Character.Humanoid.Sit then
                                manageTween(m.VehicleSeat, _, 150, "TweenBoat")
                            else
                                toTarget(m.VehicleSeat.CFrame)
                            end
                        else
                            local _ = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
                            if (_.Position - B.Character.HumanoidRootPart.Position).Magnitude > 8 then
                                toTarget(_)
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
                            end
                        end
                    end
                end
            end
        end
    end,

-- [129/132] [5040] | General Helper | 153 tokens
--   Strings : 'BasePart', 'Part', 'MeshPart', 'Collision', 'part dang bat va cham : '
    [5040] = function(_, _, _, _)
        return function(_, m)
            local m = _[1]
            return function(_)
                local u, B = 0
                for y, J in ipairs(_:GetDescendants()) do
                    if J:IsA("BasePart") or J:IsA("Part") or J:IsA("MeshPart") then
                        if J.CanCollide then
                            y = u + 1
                            B = B or J
                            J.CanCollide = false
                            u = y
                        else
                        end
                    else
                    end
                end
                if u > 0 then
                    if m(_, "Collision") then
                        print("part dang bat va cham : ", _:GetFullName(), "so luong:", u, "part mau:", B:GetFullName())
                    end
                end
            end
        end
    end,

-- [130/132] [7667] | Kitsune Island / Azure Ember | 510 tokens
--   Settings: 'Hop Server Kitsune Island', 'Select Boat'
--   Remotes : 'BuyBoat'
--   Strings : 'Hop Server Kitsune Island', 'Full Moon', 'Next Night', 'Select Boat', 'SelectBoat'
    [7667] = function(_, _)
        return function(_, m, m, m)
            local m = _[1]
            return function()
                local _, u = game.Lighting.ClockTime, checkboat()
                if Settings["Hop Server Kitsune Island"] then
                    local B = CheckMoon()
                    if not (B == "Full Moon" and math.floor(18 - _) <= 5 and math.floor(18 - _) >= 0) then
                        if not (B == "Next Night") then
                            if B == "Full Moon" then
                                if _ <= 5 then
                                    if not (math.floor(5 - _) >= 11) then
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
                if not (u) then
                    local B = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
                    B = if game.PlaceId == getgenv().CheckPlaceId then CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375) else B
                    if (B.Position - m.Character.HumanoidRootPart.Position).Magnitude > 8 then
                        toTarget(B)
                    else
                        local B = Settings["Select Boat"]
                        if not (B) then
                            WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
                            return
                        end
                        B = if B == "Brigade" then "Pirate" .. B else if B == "GrandBrigade" then "Pirate" .. B else B
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", B)
                        task.wait(3)
                    end
                    return
                end
                NoclipBoat(u)
                local B = u.WorldPivot.Y
                local y = CFrame.new(-32975.9921875, B, 25963.7109375) * CFrame.new(0, 0, 1000)
                if CheckMoon() == "Full Moon" and math.floor(18 - _) <= 0 then
                    if (u.VehicleSeat.Position - y.Position).Magnitude > 200 then
                        if m.Character.Humanoid.Sit then
                            manageTween(u.VehicleSeat, y, 150, "TweenBoat")
                        else
                            toTarget(u.VehicleSeat.CFrame)
                        end
                    elseif not (m.Character.Humanoid.Sit) then
                        toTarget(u.VehicleSeat.CFrame)
                    end
                elseif (u.VehicleSeat.Position - y.Position).Magnitude > 200 then
                    if m.Character.Humanoid.Sit then
                        manageTween(u.VehicleSeat, y, 150, "TweenBoat")
                    else
                        toTarget(u.VehicleSeat.CFrame)
                    end
                else
                    toTarget(y * CFrame.new(0, 2000, 0))
                end
            end
        end
    end,

-- [131/132] [94] | Teleport / Travel | 120 tokens
--   Strings : 'Sea1', 'Sea2', 'Sea3'
    [94] = function(_, _)
        return function(_, _)
            return function(_)
                local m = Realm.safeGetCurrentSeaAsync()
                local u, B = if m == "Sea1" then {2753915549, 85211729168715} else if m == "Sea2" then {4442272183,
                79091703265657} else if m == "Sea3" then {7449423635, 100117331123089} else {}, {done = false}
                for m, m in ipairs(u) do
                    task.spawn(function()
                        if not (B.done) then
                            tryTeleport(m, _, B)
                        end
                    end)
                end
            end
        end
    end,

-- [132/132] [126] | Chest Collector | 138 tokens
--   Strings : 'CollectionService', '_ChestTagged', 'IsDisabled', 'Ignored'
    [126] = function(_, _)
        return function(_, _, m)
            local m = _[1]
            return function()
                local _, u, B = next, game:GetService("CollectionService"):GetTagged("_ChestTagged")
                local y, J, O = 1 / 0
                for F, t in _, u, B do
                    if t:GetAttribute("IsDisabled") then
                    else
                        if t:FindFirstChild("Ignored") then
                        else
                            F = m:DistanceFromCharacter(t.Position)
                            if F < y then
                                local _ = i
                                y, J, O = F, _, t
                            else
                            end
                        end
                    end
                end
                return O
            end
        end
    end

}
