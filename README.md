# Banana Cat Hub — Reconstructed Core & Fluent UI Menu

Static reconstruction of the **Banana Cat Hub** (`bf_main.lua`) lifted functions paired with a **Fluent** (`dawid-scripts/Fluent`) menu interface and compatibility adapter.

## Repository Contents

| File | Description |
| --- | --- |
| [`banana/bf_main.fluent_menu.lua`](banana/bf_main.fluent_menu.lua) | Standalone **Fluent** UI menu (10 tabs, 158 `Settings` controls, `SaveManager` / `InterfaceManager`, Banana-to-Fluent adapter for `Options`, `CreateNoti`, `HoldSkillsSection`, `SelectSkillsSection`, 6 `:SetStage()` handles, `Upval[67][1]` flags, and `pcall`-guarded `Hub.*` scheduler). |
| [`banana/bf_main.reconstructed.lua`](banana/bf_main.reconstructed.lua) | Readable static reconstruction grouping all 132 lifted functions into 11 `Hub.*` modules + `Hub.ByKey`. |
| [`banana/bf_main.functions.lua`](banana/bf_main.functions.lua) | Raw uncurried Lua output of the 132 lifted closures. |
| [`banana/bf_main.recovery_report.md`](banana/bf_main.recovery_report.md) | Static analysis and verification notes explaining what was recovered vs. what resides in external/VM helpers. |
| [`tools/deobfuscate_banana.py`](tools/deobfuscate_banana.py) | Static analysis / extraction helper script. |

## Usage

Run `banana/bf_main.fluent_menu.lua` inside a Roblox Lua executor supporting `game:HttpGet` (for `dawid-scripts/Fluent`) and optional `isfile`/`readfile` to auto-load `banana/bf_main.reconstructed.lua`:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/thespikevolleyball8888-debug/banana-fluent-menu/main/banana/bf_main.fluent_menu.lua"))()
```

If `banana/bf_main.reconstructed.lua` is present locally in the executor workspace (or passed via `getgenv().BananaHub`), the menu binds toggles directly to the corresponding `Hub.*` runners and patches `Upval` entries when `debug.getupvalue` / `getupvalue` is available; otherwise it launches cleanly in standalone UI + `Settings` mode.

## Notes

- Static recovery only: see [`banana/bf_main.recovery_report.md`](banana/bf_main.recovery_report.md) for details on external runtime helper functions not lifted from `bf_main.lua`.
