#!/usr/bin/env bash
# Concatenates the bypass module with its self-check body (Luau CLI has no `io`).
set -e
cd "$(dirname "$0")/.."
out=/tmp/_bypass_selftest.lua
{
  echo "local BypassModule = (function()"
  cat banana/bf_main.guard_bypass.lua
  echo "end)()"
  cat banana/test_guard_bypass_body.lua
} > "$out"
/tmp/luau "$out"
