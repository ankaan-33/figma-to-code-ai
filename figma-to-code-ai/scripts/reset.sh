#!/usr/bin/env bash
# Put the empty Demo.tsx back, ready for another run.
# Usage: ./scripts/reset.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
git -C "$ROOT/workspace/sds" checkout -- src/examples/Demo.tsx
echo "Demo.tsx is empty again"
