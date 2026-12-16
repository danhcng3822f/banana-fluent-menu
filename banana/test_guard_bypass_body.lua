-- Self-check body for banana/bf_main.guard_bypass.lua
-- Run via: bash banana/run_test_guard_bypass.sh  (concatenates the module first)
local Bypass = assert(BypassModule, "BypassModule missing")

-- 1. defer/delay must queue, not run.
local env = { task = {}, coroutine = coroutine }
local hit = 0
Bypass.install(env)
env.task.defer(function() hit = hit + 1 end)
env.task.delay(1, function() hit = hit + 1 end)
assert(hit == 0, "defer/delay ran eagerly: " .. hit)
assert(Bypass.pending() == 2, "queue len " .. Bypass.pending())

-- 2. pump drains.
local r = Bypass.pump(16)
assert(hit == 2, "pump ran " .. hit)
assert(r.left == 0, "pump left " .. r.left)

-- 3. task.wait re-queues the running thread instead of nesting.
local seq = {}
env.task.spawn(function()
    seq[#seq + 1] = "a"
    env.task.wait(0.1)
    seq[#seq + 1] = "b"
end)
Bypass.pump(16)
assert(table.concat(seq, ",") == "a,b", "wait sequence: " .. table.concat(seq, ","))

-- 4. forceReturn aborts an infinite spinner and returns the fallback.
local spins = 0
local packed, aborted = Bypass.forceReturn(
    function() while true do spins = spins + 1; coroutine.yield() end end,
    function(step) return step >= 25 end,
    1000,
    function() return "forced" end)
assert(aborted, "spinner was not aborted")
assert(packed[1] == "forced", "fallback not returned: " .. tostring(packed[1]))
assert(spins >= 25 and spins <= 26, "spun " .. spins)

-- 5. forceReturn passes a real return value through untouched.
local p2, ab2 = Bypass.forceReturn(function(a, b) return a + b end, nil, 10, nil, 2, 3)
assert(not ab2 and p2[1] == true and p2[2] == 5, "passthrough broken")

-- 6. maxSteps aborts even without an onStep predicate.
local p3, ab3 = Bypass.forceReturn(function() while true do coroutine.yield() end end, nil, 7, function() return "cap" end)
assert(ab3 and p3[1] == "cap", "maxSteps cap failed")

print("guard_bypass self-check: 6/6 ok")
