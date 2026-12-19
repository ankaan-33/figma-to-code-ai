#!/usr/bin/env bash
# Clone Figma's Simple Design System (SDS), install it and add the Figma MCP server.
# Usage: ./scripts/setup.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDS="$ROOT/workspace/sds"
# Pinned to the version this project was built with
SDS_COMMIT="05525f75192a3aa5d5690c5e41277ebd19d2efe1"

for TOOL in git node npm; do
  command -v "$TOOL" >/dev/null || { echo "$TOOL is not installed"; exit 1; }
done

if [ ! -d "$SDS/.git" ]; then
  echo "==> Cloning the Simple Design System"
  mkdir -p "$ROOT/workspace"
  git clone --quiet https://github.com/figma/sds.git "$SDS"
  git -C "$SDS" checkout --quiet "$SDS_COMMIT"
fi

echo "==> Installing packages"
(cd "$SDS" && npm ci --no-audit --no-fund)

echo "==> Adding the Figma MCP server"
mkdir -p "$SDS/.vscode"
cp "$ROOT/mcp/mcp.json" "$SDS/.vscode/mcp.json"

echo "Done. Start the site with ./scripts/start.sh, then open workspace/sds in VS Code."
