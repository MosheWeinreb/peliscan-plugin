#!/usr/bin/env bash
# Build the ZIP for the OpenAI plugin directory (ChatGPT + Codex).
# Codex reads .codex-plugin/plugin.json; .claude-plugin/ is left out of this package.
# The OpenAI .mcp.json example has no "type" field, so it is written without one here.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/plugins/peliscan"
out="${1:-$root/dist/peliscan-openai.zip}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/peliscan" "$(dirname "$out")"
cp -R "$src/.codex-plugin" "$src/skills" "$src/assets" "$work/peliscan/"
python3 - "$src/.mcp.json" "$work/peliscan/.mcp.json" <<'PY'
import json, sys
cfg = json.load(open(sys.argv[1]))
for server in cfg["mcpServers"].values():
    server.pop("type", None)
json.dump(cfg, open(sys.argv[2], "w"), indent=2)
PY
rm -f "$out"
(cd "$work/peliscan" && zip -qrX "$out" .)
echo "$out"
