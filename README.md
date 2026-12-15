# Banana Cat Hub — Reconstructed Core & Fluent UI Menu

Static reconstruction of the **Banana Cat Hub** (`bf_main.lua`) lifted functions paired with a **Fluent** (`dawid-scripts/Fluent`) menu interface and compatibility adapter.

## Repository Contents

| File | Description |
| --- | --- |
| [`loader.lua`](loader.lua) | **Single-call entrypoint** that loads `bf_main.runtime.lua`, `bf_main.reconstructed.lua`, and launches `bf_main.fluent_menu.lua` together. |
| [`banana/bf_main.runtime.lua`](banana/bf_main.runtime.lua) | Blox Fruits runtime helper layer providing `TweenManager`, `toTarget`, Noclip, combat/M1 (`CombatUtil`/`RegisterHit`), item/boss/boat/raid/ESP helpers, `CheckPlaceId*`, all 68 `Upval[pid][slot]` entries, and utility runners (`Start Farm`, `Teleport Player`, `Follow Player`, `Teleport To Fruit`, `Bring Mob`). |
| [`banana/bf_main.fluent_menu.lua`](banana/bf_main.fluent_menu.lua) | Standalone **Fluent** UI menu (10 tabs, 158 `Settings` controls, `SaveManager` / `InterfaceManager`, Banana-to-Fluent adapter for `Options`, `CreateNoti`, `HoldSkillsSection`, `SelectSkillsSection`, 6 `:SetStage()` handles, `Upval[67][1]` flags, and `pcall`-guarded `Hub.*` scheduler). |
| [`banana/bf_main.reconstructed.lua`](banana/bf_main.reconstructed.lua) | Readable static reconstruction grouping all 132 lifted functions into 11 `Hub.*` modules + `Hub.ByKey`. |
| [`banana/bf_main.functions.lua`](banana/bf_main.functions.lua) | Raw uncurried Lua output of the 132 lifted closures. |
| [`banana/bf_main.recovery_report.md`](banana/bf_main.recovery_report.md) | Static analysis and verification notes explaining what was recovered vs. what resides in external/VM helpers. |
| [`tools/deobfuscate_banana.py`](tools/deobfuscate_banana.py) | Static analysis / extraction helper script. |

## Usage

Run everything with a single `loadstring` call inside a Roblox Lua executor supporting `game:HttpGet`:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/thespikevolleyball8888-debug/banana-fluent-menu/main/loader.lua"))()
```

You can also launch only the Fluent UI directly (auto-loading `banana/bf_main.reconstructed.lua` from executor workspace if present, otherwise running UI Mode):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/thespikevolleyball8888-debug/banana-fluent-menu/main/banana/bf_main.fluent_menu.lua"))()
```

## Notes

- Static recovery only: see [`banana/bf_main.recovery_report.md`](banana/bf_main.recovery_report.md) for details on external runtime helper functions not lifted from `bf_main.lua`.
