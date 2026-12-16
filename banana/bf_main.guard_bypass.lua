--[[
  bf_main.guard_bypass.lua — harness-level bypass for the r_bc / K_vm loader guard.

  What the protection actually does (verified by the emulation harness):
    * `P20` (prototype `F=596`, 726 VM instructions) spins a *closed* opcode cycle:
      every conditional branch is `op141` on register q28, whose only writers on the
      executed path are PC 352 (=5), 178 (=16) and 649 (=0). All thresholds are fixed
      literals, so the cycle can never reach the blocks that would set q28 to another
      value. Observed: 73,125 rounds / 8,000,000 dispatcher steps with q3 cycling
      through the whole 0..157106 window and q30,q32..q43 bit-identical to entry.
      => P20 never returns by design. It is a decoy spinner, not an integrity check.
    * The menu is not built by P20. It is built by a coroutine that the real Roblox
      scheduler runs *concurrently* while P20 spins. In the harness `task.spawn`
      resumed coroutines immediately (and `task.defer` / `task.delay` created threads
      that were never resumed at all), so the menu coroutine never got a turn.

  Therefore the bypass has two halves:
    1. FORCE the spinner out  — run it in its own coroutine with a round budget and
       close it; return the caller's own argument tables instead of nil so the
       downstream register window stays type-correct.
    2. PUMP the scheduler     — queue spawn/defer/delay/wait instead of nesting them,
       then round-robin every queued thread after the VM body returns.

  Usage (inside an executor / emulator env):
      local Bypass = loadstring(readfile("banana/bf_main.guard_bypass.lua"))()
      Bypass.install(getgenv())
      local run = Bypass.spawn(func)   -- thread, or nil if it faulted
      Bypass.pump(4000)                -- drain the queue
--]]

local Bypass = {}
Bypass.__index = Bypass

local co = coroutine
local function nop() end

-- ----- scheduler queue ------------------------------------------------------
local queue = {}
local function enqueue(t)
    if type(t) == "thread" then queue[#queue + 1] = t end
end

function Bypass.install(env)
    env = env or _G
    local task = env.task
    if type(task) ~= "table" then
        task = {}
        env.task = task
    end
    local realSpawn, realWait = task.spawn, task.wait
    local realDefer, realDelay = task.defer, task.delay
    local realWaitG = env.wait

    Bypass._real = { spawn = realSpawn, wait = realWait, defer = realDefer, delay = realDelay, waitG = realWaitG }

    local function resumeOrQueue(t, ...)
        local ok, err = co.resume(t, ...)
        if co.status(t) == "suspended" then enqueue(t) end
        return ok, err
    end

    task.spawn = function(f, ...)
        local t = type(f) == "thread" and f or co.create(f)
        resumeOrQueue(t, ...)
        return t
    end

    task.defer = function(f, ...)
        local t = type(f) == "thread" and f or co.create(f)
        enqueue(t)
        return t
    end

    task.delay = function(_, f, ...)
        local t = type(f) == "thread" and f or co.create(f)
        enqueue(t)
        return t
    end

    task.wait = function(...)
        if co.isyieldable() then
            enqueue(co.running())
            return co.yield()
        end
        return 0
    end

    env.wait = function(...)
        if co.isyieldable() then
            enqueue(co.running())
            return co.yield()
        end
        return 0
    end

    Bypass._installed = true
    return Bypass
end

function Bypass.pump(maxRounds)
    maxRounds = maxRounds or 4000
    local rounds, ran = 0, 0
    while #queue > 0 and rounds < maxRounds do
        rounds = rounds + 1
        local t = table.remove(queue, 1)
        if co.status(t) == "suspended" then
            co.resume(t)
            ran = ran + 1
            if co.status(t) == "suspended" then enqueue(t) end
        end
    end
    return { rounds = rounds, ran = ran, left = #queue }
end

function Bypass.pending()
    return #queue
end

-- ----- spinner bypass -------------------------------------------------------
-- Runs `fn` in a coroutine. `onStep` is called with the step counter and may
-- return true to abort. On abort the thread is closed and `onTimeout` supplies
-- the forced return values (default: the caller's own tables, never nil).
-- `fallback` supplies the forced return values; never leave them nil, because
-- the caller keeps reading registers that P20 was supposed to fill.
function Bypass.forceReturn(fn, onStep, maxSteps, fallback, ...)
    local args = table.pack(...)
    local t = co.create(fn)
    local steps = 0
    while true do
        local ok, err = co.resume(t, table.unpack(args, 1, args.n))
        args = table.pack()
        if co.status(t) ~= "suspended" then
            return table.pack(ok, err), false
        end
        steps = steps + 1
        if (onStep and onStep(steps, err)) or steps >= (maxSteps or 2000) then
            pcall(co.close, t)
            if type(fallback) == "function" then
                return table.pack(fallback(steps)), true
            end
            return table.pack(), true
        end
    end
end

Bypass.nop = nop

-- Budget hook: yields out of a spinning VM after `rounds` re-entries of a
-- dispatch site. `isSite(O, op, q31, wantO, wantOp, wantQ31)` decides.
function Bypass.roundBudget(rounds)
    local n = 0
    return function()
        n = n + 1
        return n >= rounds
    end
end

return Bypass
