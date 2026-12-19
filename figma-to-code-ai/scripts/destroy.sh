#!/usr/bin/env bash
# Delete the cloned design system and its packages.
# Usage: ./scripts/destroy.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
rm -rf "$ROOT/workspace"
echo "Deleted workspace/"
