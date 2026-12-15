--[[
  ============================================================================
  BANANA CAT HUB (Blox Fruits) — UNIFIED SINGLE-CALL LOADER
  ============================================================================
  Runs both `banana/bf_main.reconstructed.lua` (11 Hub modules, 132 lifted
  functions) and `banana/bf_main.fluent_menu.lua` (Fluent UI + Adapter)
  with a single `loadstring(game:HttpGet(...))()` call.
  ============================================================================
--]]

local REPO_RAW_BASE = "https://raw.githubusercontent.com/thespikevolleyball8888-debug/banana-fluent-menu/main"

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
local LoaderOpts = ...
if type(LoaderOpts) ~= "table" then
    LoaderOpts = Env.BananaLoaderConfig or {}
end

local RawBase = LoaderOpts.RawBase or REPO_RAW_BASE

-- Cleanly stop any prior `TaskScheduler` loops before re-loading.
if type(Env.BananaFluent) == "table" and type(Env.BananaFluent.Unload) == "function" then
    pcall(Env.BananaFluent.Unload)
end
if Env.__BananaLoaderSetHub then
    Env.BananaHub = nil
    Env.__BananaLoaderSetHub = nil
end
if Env.__BananaLoaderSetRuntime then
    Env.BananaRuntime = nil
    Env.__BananaLoaderSetRuntime = nil
end

local function fetchSource(relPath)
    local hasLocal = type(isfile) == "function" and type(readfile) == "function" and isfile(relPath)
    if LoaderOpts.PreferLocal and hasLocal then
        local okRead, content = pcall(readfile, relPath)
        if okRead and type(content) == "string" and #content > 0 then
            return content, "local:" .. relPath
        end
    end

    if game and type(game.HttpGet) == "function" and not LoaderOpts.LocalOnly then
        local url = RawBase .. "/" .. relPath
        local okHttp, body = pcall(function()
            return game:HttpGet(url)
        end)
        if okHttp and type(body) == "string" and #body > 0 then
            return body, "remote:" .. url
        end
    end

    if hasLocal then
        local okRead, content = pcall(readfile, relPath)
        if okRead and type(content) == "string" and #content > 0 then
            return content, "local:" .. relPath
        end
    end

    return nil, "unable to load " .. tostring(relPath)
end

local function compileChunk(source, chunkName)
    local loader = loadstring or load
    return loader(source, chunkName)
end

local function loadCoreHub()
    if type(LoaderOpts.Hub) == "table" then
        return LoaderOpts.Hub, nil
    end

    local coreSrc, originOrErr = fetchSource("banana/bf_main.reconstructed.lua")
    if not coreSrc then
        return nil, originOrErr
    end

    local coreFn, compileErr = compileChunk(coreSrc, "@bf_main.reconstructed.lua")
    if not coreFn then
        return nil, "compile error (" .. tostring(originOrErr) .. "): " .. tostring(compileErr)
    end

    local okRun, res = pcall(coreFn)
    if not okRun then
        return nil, "runtime error (" .. tostring(originOrErr) .. "): " .. tostring(res)
    end
    if type(res) ~= "table" then
        return nil, "unexpected core return type (" .. type(res) .. ")"
    end

    Env.BananaHub = res
    Env.__BananaLoaderSetHub = true
    return res, nil
end

local function loadRuntimeLayer()
    if type(LoaderOpts.Runtime) == "table" then
        return LoaderOpts.Runtime, nil
    end
    local rtSrc, originOrErr = fetchSource("banana/bf_main.runtime.lua")
    if not rtSrc then
        return nil, originOrErr
    end
    local rtFn, compileErr = compileChunk(rtSrc, "@bf_main.runtime.lua")
    if not rtFn then
        return nil, "compile error (" .. tostring(originOrErr) .. "): " .. tostring(compileErr)
    end
    local okRun, res = pcall(rtFn)
    if not okRun or type(res) ~= "table" then
        return nil, "runtime error (" .. tostring(originOrErr) .. "): " .. tostring(res)
    end
    Env.BananaRuntime = res
    Env.__BananaLoaderSetRuntime = true
    if type(res.installGlobals) == "function" then
        pcall(res.installGlobals, Env.Options, nil)
    end
    return res, nil
end

local runtimeMod, rtWarn = loadRuntimeLayer()
if not runtimeMod and rtWarn then
    local msg = "[BananaLoader] Runtime layer warning: " .. tostring(rtWarn)
    if type(warn) == "function" then warn(msg) else print(msg) end
end

local hubCore, coreWarn = loadCoreHub()
if not hubCore and coreWarn then
    local msg = "[BananaLoader] Core fallback to UI Mode: " .. tostring(coreWarn)
    if type(warn) == "function" then
        warn(msg)
    else
        print(msg)
    end
end

local menuSrc, menuOriginOrErr = fetchSource("banana/bf_main.fluent_menu.lua")
if not menuSrc then
    error("[BananaLoader] Failed to load banana/bf_main.fluent_menu.lua: " .. tostring(menuOriginOrErr))
end

local menuFn, menuCompileErr = compileChunk(menuSrc, "@bf_main.fluent_menu.lua")
if not menuFn then
    error("[BananaLoader] Failed to compile banana/bf_main.fluent_menu.lua (" .. tostring(menuOriginOrErr) .. "): " .. tostring(menuCompileErr))
end

local menuOpts = {}
if type(Env.BananaFluentConfig) == "table" then
    for k, v in pairs(Env.BananaFluentConfig) do
        menuOpts[k] = v
    end
end
if type(LoaderOpts.MenuConfig) == "table" then
    for k, v in pairs(LoaderOpts.MenuConfig) do
        menuOpts[k] = v
    end
end
if hubCore then
    menuOpts.Hub = hubCore
end
if runtimeMod then
    menuOpts.Runtime = runtimeMod
    menuOpts.AutoLoadRuntime = false
end
menuOpts.AutoLoadHub = false

local menuInstance = menuFn(menuOpts)
Env.BananaFluent = menuInstance

if coreWarn and menuInstance and menuInstance.Fluent and type(menuInstance.Fluent.Notify) == "function" then
    pcall(function()
        menuInstance.Fluent:Notify({
            Title = "Banana Cat Hub",
            Content = "Chay UI Mode (Core khong nap duoc: " .. tostring(coreWarn) .. ")",
            Duration = 6,
        })
    end)
end

return menuInstance
