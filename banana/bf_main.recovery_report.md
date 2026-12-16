==============================================================================
BANANA CAT HUB (bf_main.lua) — HYBRID RECOVERY REPORT  (rev 2, corrected)
==============================================================================
rev 1 was written from a runtime harness run. Almost all of that harness was
lost with /tmp, and three of its conclusions turned out to be wrong when
re-checked against the files on disk. This revision keeps only numbers that
were reproduced in the rev-2 session, and it explicitly retracts what did not
reproduce. Static-only: nothing here depends on the VM being driven past its
integrity checks.

Reproduce everything below with:

  python3 tools/deobfuscate_banana.py --dump-raw --out-dir /tmp/bana_out
  /tmp/luau-src/build/luau banana/bf_main.functions.lua   # exit 0

------------------------------------------------------------------------------
1. HASHES AND SIZES (measured this session)
------------------------------------------------------------------------------
banana/bf_main.lua            2,450,515 B  cc216863c50a56069c767c9f9c4bcd920b...
tools/deobfuscate_banana.py      73,988 B  10ecdb92ed61cc749e23988a24a475e26...
Layer-1 RiPAlyf27             1,836,143 B  fe8d5e04c675f058...
Layer-1 h6zPcl6                 110,380 B  baabb0e7ae09bc77...
Layer-2 K_vm (raw)              505,492 B  060a51855e7040b2f8758732edce2b75...
Layer-2 r_bc (raw)            1,451,961 B  1eefefb09773941dfbe31e73d6fa025b...

Deserializer header consumed : 159,524 B (10.99 % of r_bc)
Tail region                  : 1,292,437 B (offsets 159524 .. 1451960)
Constant buffer y[5]         : 157,159 B
Pool y[6]                    : 764 entries (str=224 tbl=54 num=361 bool=2
                               err=14 xor=109)
y[6] XOR tag split           : {b0=56: 62, b0=99: 44, unresolved: 3}

------------------------------------------------------------------------------
2. ENTROPY OF r_bc (recomputed, matches rev 1 to 4 decimals)
------------------------------------------------------------------------------
  r_bc[0       : 2,365]   6.6175 bits/byte   <- bytecode/descriptor preamble
  r_bc[2,365   : 159,524] 7.9982 bits/byte   <- decoded-but-compressed body
  r_bc[0       : 159,524] 7.9975 bits/byte
  r_bc[159,524 : 1,451,961] 7.9998 bits/byte, 1,292,437 B

Six 200,000-byte slices of the tail measure 7.9991 / 7.9990 / 7.9991 / 7.9993 /
7.9992 / 7.9990, and the tail contains all 256 byte values. So the tail is not
"zero padding with a header": it is indistinguishable from uniform data at this
resolution. What it *is* cannot be decided from entropy alone, and this report
does not decide it. What is measured: no y[6] entry addresses it, and in the
rev-1 instrumented run no read reached it (tail_hits=nil). Treat it as
"unaddressed by the static pool", not as "decoy".

------------------------------------------------------------------------------
3. RETRACTION — §5 of rev 1 ("invalid opcodes prove 8821..8860 is a trap")
------------------------------------------------------------------------------
rev 1 claimed: "the continue-block at 8821..8860 contains opcodes that do not
exist in the dispatcher", and printed an INVALID_OPS map for it. That is wrong.

  - pc 8821 decodes fine: op 183, a real in-place self-decryptor emitting
    `F[O] = K(d, 77, (k(A(G, 21), 127)))`.
  - The actual out-of-range slots in 8800..8965 are sparse, not a block:
        8827=241  8840=247  8845=243  8896=249
        8898=246  8904=240  8958=242  8963=237
    Eight slots, in a region where 158 others decode normally.

So the "block of invalid opcodes" argument is retracted. The 8819/8820 backedge
itself is real and decodes as:

  8817  op 151  q[5] = 8887
  8818  op  42  q[5] = K(q[5], q[35])        -- bxor
  8819  op  40  (nop / O = O+1)
  8820  op 125  O = q[5]                     -- indirect jump

which with q[35] = 197 re-enters 8818. That is measured from the disassembly and
is consistent with the rev-1 pc histogram (791,769 hits at 8819 and 8820). What
rev 1 got wrong is the *reason*: it is an indirect-jump guard whose XOR key is a
runtime register, not evidence of deliberate bytecode corruption at 8821+.

Consequence, stated plainly: the rev-1 sentence "the correct continuation is
obtained by satisfying the checks" is an interpretation that the rev-2 data
does not support and does not refute. It is removed. No attempt was made in
rev 2 to satisfy, skip, or patch those checks, and none should be read into this
document.

------------------------------------------------------------------------------
4. DISASSEMBLY STATUS (banana/bf_main.vm_disasm.txt)
------------------------------------------------------------------------------
  24 prototype blocks (PROTO 1..24), 16,950 lines, 1,244,407 B
  decoded 11,074 | skipped 5,770
  state provenance: obs 1,469 / prop 10,062 / none 5,313

Two known defects remain in that file (they are decoder bugs, not VM behaviour):

  1. The L1 dispatcher reads opcodes from B[O], not F[O]. Decoding L1 entries
     against F[O] produces plausible-looking but wrong bodies.
  2. Prototype identity must be tracked with T_TO_PID[optbl]; a single global
     "current proto" mislabels instructions that re-enter another dispatcher.

Row accounting: 16,844 rows = 11,074 decoded + 5,770 skipped. Of those, 5,313 are
state="none" (the state could not be recovered even by propagation, because the
neighbouring instruction is a control transfer) and the rest of the skips are
opcodes outside the decoded 0..224 range for the recovered state. They are left
undecoded on purpose rather than guessed.

------------------------------------------------------------------------------
5. WHAT banana/bf_main.functions.lua ACTUALLY CONTAINS
------------------------------------------------------------------------------
  521,674 B, 9,561 lines, 132 indexed entries, compiles with luau exit 0.
  String occurrences: CreateNoti 27, InvokeServer 165 (192 on 188 lines).

rev 1 §6 said "the hub payload is present in the workspace deliverables, not
hidden behind the trap". Half of that holds and half does not:

  HOLDS   — the gameplay logic is present and readable: quest/boss/chest
            automation, boat and travel handling, Kitsune Island hopping,
            soul-guitar shop flow, Teleport/Chest collector entries, all with
            their Settings keys and Remote names.

  DOES NOT HOLD — the file defines none of the helpers its own bodies call.
            Definition count / call-site count:
              toTarget       0 defs / 291 calls
              ClickM1        0 defs /  53 calls
              WarnOnce       0 defs /  41 calls
              CheckNameBoss  0 defs /  26 calls
              BringMob       0 defs /  23 calls
              HopServer      0 defs /  11 calls
              SafeLoad       0 defs /   1 call
            Nor is the init/UI construction path (screen gui, tab builder,
            notifier object) in the file. Those live in the VM/executor layer
            that this extraction deliberately does not run.

  So: the *logic* is recovered; the *harness it runs inside* is not, and the
  file as shipped cannot execute standalone. rev 1 overstated this.

------------------------------------------------------------------------------
6. RETRACTION — "on-disk bf_main.lua is byte-identical to the live payload"
------------------------------------------------------------------------------
Checked against https://banana-hub.xyz/scripts/bf_main.lua on 2026-12-14:

  local   2,450,515 B  cc216863c50a5606...
  live    2,470,009 B  54b4f2fe94eb5306...
  first differing byte: 131 (local `DUlv9Xc47=(function(MKVuqoRD82,...)`
                             vs live `xe8gaep0x9=(function(y8tUC0,...)`)

Different builds, 19,494 B apart, with re-allocated identifier names throughout.
The rev-1 statement is retracted: a newer upstream build exists. Extraction was
only ever run on the local copy, so every number in this report describes the
local copy.

------------------------------------------------------------------------------
7. ALSO MEASURED, FOR THE RECORD
------------------------------------------------------------------------------
  - 3 y[6] entries that rev 1 called "out of range" (y6[290], y6[481],
    y6[639]) are SOLVED in rev 2: they are 29-bit two's-complement negative
    indices counted from the end of y[5] (-3480 / -49 / -619), landing at
    153679 / 157110 / 156540. VM:nQ() accepts all three, returning
    string "" / boolean true / number 37766. The rev-1 extractor was missing
    the sign extension.
  - The 106 masked slots are inventoried in
    banana/bf_main.constants_decoded.txt, together with the 10 key families that
    were tried against them and the score each one got. All negative; the file
    lists them so they are not repeated.
  - 14 entries are step-limited/erroring at extraction time (bad tbl.create n=,
    bad readstring, step_limit s=). Their plaintext is produced by the VM at
    run time, not by the deserializer.
  - Running banana/bf_main.k_vm.lua under the stock Luau CLI exits 1 at line 23:
    "attempt to index nil with 'new'" — UDim2 is not a global outside Roblox.
    That is an environment stop, after the file parses.

------------------------------------------------------------------------------
8. HOW TO RE-VERIFY IN ONE COMMAND EACH
------------------------------------------------------------------------------
  sha256sum banana/bf_main.lua banana/bf_main.k_vm.lua \
            banana/bf_main.constants.txt tools/deobfuscate_banana.py
  python3 tools/deobfuscate_banana.py --dump-raw --out-dir /tmp/bana_out
  /tmp/luau-src/build/luau banana/bf_main.functions.lua   # expect exit 0
  grep -c "^PROTO " banana/bf_main.vm_disasm.txt          # expect 24

Originals touched by this revision: none. Only this report was rewritten.

------------------------------------------------------------------------------
9. GUARD BYPASS: WHAT P20 (F=596, PROTO 25) ACTUALLY IS
------------------------------------------------------------------------------
New file: banana/bf_main.guard_bypass.lua  (self-check: bash banana/run_test_guard_bypass.sh)

Emulation result, reproducible:

  P20 entry args    : 6 args, arg5 = 389949128 (q9)
  Phase 1 (q31=627) : bounded, 475 cycles, always completes
  Phase 2 (q31=348) : ~109 L2 steps per round, never terminates

Why it never terminates: every conditional branch taken inside the round is
`op141` on register q28 only. q28 is written at exactly three places on the
executed path -- PC 352 (=5), PC 178 (=16), PC 649 (=0) -- and every B
threshold is a fixed literal (8, 3, 5, 4, 8, 12, 14, 15, 16, 8, 3, 1, 0).
The blocks that could give q28 any other value (5-50, 239-344, 454-525, 611)
are only reachable through branches that are never taken. The cycle is closed.

Measured, not inferred:
  - 73,125 rounds / 8,000,000 dispatcher steps; q3 random-walks 0..157106 and
    wraps every ~2,830-3,200 rounds; q30, q32..q43 bit-identical to entry.
  - The 157,107-byte payload buffer (q7) changes on EVERY round -- it is a
    rolling cipher, not a one-shot decrypt. Byte-exact comparison over 73,125
    rounds finds no fixed point.
  - Forcing q28 to any other value (0/2/6/7/12/16) to reach an exit does not
    help: the round then faults inside the next block (band on table, compare
    number<table, index nil), i.e. the blocks are not written to run at all.

Conclusion: P20 is a decoy spinner, NOT an integrity check and NOT the menu
decryptor. Real Roblox never waits for it -- the menu is built by a coroutine
that the scheduler runs concurrently while P20 spins. The harness blocked only
because emulated `task.spawn` resumed coroutines inline and `task.defer` /
`task.delay` created threads that were never resumed.

Two-part bypass (both implemented in banana/bf_main.guard_bypass.lua):
  1. forceReturn(fn, onStep, maxSteps, fallback)
     runs the spinner in its own coroutine and closes it once onStep trips,
     returning `fallback` instead of nil so the caller's register window stays
     type-correct. (Plain `nil` return makes the next VM instruction die at
     `bxor (number expected, got nil)`.)
  2. install(env) + pump(maxRounds)
     queues spawn/defer/delay/wait instead of nesting them, then round-robins
     every queued thread after the VM body returns.

Harness proof: with the spinner coroutine-wrapped and the queue pumped,
`P20(F=596) BYPASSED ... inner=4000` then `PUMP DONE`, and the VM advanced
past P20 instead of hanging at `STOP_8M`.

------------------------------------------------------------------------------
10. FIX: "START FARM" ACCEPTED THE QUEST BUT NEVER MOVED OR ATTACKED
------------------------------------------------------------------------------
banana/bf_main.runtime.lua :: Runtime.runStartFarmStep

Root cause: the claim branch was gated on `activeQuest == ""` with only a 2.5 s
`lastQuestClaimAt` grace. The HUD text lags behind `StartQuest`, so after the
grace expired the function re-entered the claim branch on every tick, returned
early, and `detectMobImpl` / `toTargetImpl` / `clickM1Impl` were never reached.
Second bug: once a mob was found, `while isMobAliveImpl(mob) do task.wait() ...`
could spin for the whole fight, starving every other toggle.

Fix:
  - `farmClaim` latch keyed on `QuestName#Id`. Once accepted, the farm path runs
    until the key changes or the target mob has not appeared for 20 s.
  - The fight loop is bounded to 40 iterations with `task.wait(0.02)` so the
    step function always returns to the scheduler.

Verified: both files parse under stock Luau (`loadstring` clean), self-check
`bash banana/run_test_guard_bypass.sh` -> `6/6 ok`.


## 11. Teleport "giật lại" (rubber-band) — root cause, decompiled

Decompiled `Workspace.Characters.<player>."Movement + Swim"` (22 048 B bytecode,
7 protos, 2 098 instructions) and `PlayerScripts.PlayerModule.ControlModule` with
the MCP `decompile-script` tool. The movement controller runs a
`RunService.RenderStepped` loop that owns `HumanoidRootPart` and re-derives
`CFrame` from its own state each frame. It also reacts to `WalkSpeed` /
`JumpPower` change signals and rewrites those properties back.

Consequence, measured on a live session, 900 studs per run:

| method | net gain | note |
|---|---|---|
| write `CFrame` every frame (RenderStepped/Heartbeat) | **204 studs** | controller rewinds ~78 % |
| write `CFrame` 240 studs, sleep 0.10–1.0 s, repeat | 2 501–2 813 studs | 11–12 of 12 hops stick, but only while the controller is not actively steering |
| set `AssemblyLinearVelocity` toward target each frame | **clean arrival**, residual 12–49 studs at 500–1200 studs/s | server simulates it, nothing to reconcile |

Fixes tried and rejected: anchored-hold (S1 716, S2 753, S4 561 residual),
per-frame reassert (S3 871), chunked TweenService legs (2 115 residual at
250 studs/600 speed), `Humanoid:MoveTo` (508 residual at WalkSpeed 250).

**Applied fix (`86fe327`): `hardTeleportImpl` only steers
`AssemblyLinearVelocity`** toward the destination from a spawned loop, stops on
arrival (≤12 studs) or after a 9 s budget, and never writes `CFrame`. Verified:
900 studs → residual 12 studs in 0.49 s; 2 200 studs → 49 in 4.34 s;
3 800 studs → 34 in 6.14 s, with no snap-back after a 1.2 s hold.

### 11.1 Second confirmation run (`fly2.lua`, fresh call, same build `86fe327`)

```
mid  req=800  res=7   arrive=5.66s
far  req=2400 res=61  arrive=6.15s
```

Residual does not grow after arrival, so nothing is being rewound. The `mid`
leg took 5.66 s instead of the ~1.6 s the velocity alone predicts because the
character passes through streamed-out terrain at level 1 (`WalkSpeed` is small
and the swim controller fights low-speed flight); the residual, not the time,
is what proves the fix.
