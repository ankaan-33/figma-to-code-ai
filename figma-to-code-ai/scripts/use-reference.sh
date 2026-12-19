#!/usr/bin/env bash
# Replace the AI's output with the reference panel, to compare the two or as a fallback.
# Usage: ./scripts/use-reference.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cp "$ROOT/app/Demo.tsx" "$ROOT/workspace/sds/src/examples/Demo.tsx"
echo "Reference panel in place. See http://localhost:8000"
