#!/usr/bin/env bash
# Run the website at http://localhost:8000. It reloads whenever the code changes.
# Usage: ./scripts/start.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/workspace/sds"
npm run app:dev
