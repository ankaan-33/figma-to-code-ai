#!/usr/bin/env bash
# Check the AI's work: right file, right components, right limits, no hard-coded styles.
# Usage: ./scripts/verify.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDS="$ROOT/workspace/sds"
DEMO="src/examples/Demo.tsx"
FAILED=0
cd "$SDS"

check() { # description, command...
  local NAME="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "PASS  $NAME"; else echo "FAIL  $NAME"; FAILED=1; fi
}
has()     { grep -Eq -- "$1" "$DEMO"; }
has_not() { ! grep -Eq -- "$1" "$DEMO"; }
only_demo_changed() { [ "$(git status --porcelain)" = " M $DEMO" ]; }
# SDS has type errors of its own, so only look for errors in this file
no_type_errors() { ! npx tsc --noEmit -p . 2>/dev/null | grep -q "^$DEMO"; }

check "Only Demo.tsx changed"                  only_demo_changed
check "Uses the existing SliderField"          has '<SliderField'
check "Uses the existing Card"                 has '<Card'
check "Minimum is 1 (from the annotation)"     has 'minValue=\{1\}'
check "Maximum is 10 (from the annotation)"    has 'maxValue=\{10\}'
check "Default is 4 (from the annotation)"     has 'defaultValue=\{4\}'
check "Names use the Subheading style"         has '<TextSubheading'
check "Sits inside a padded Section"           has '<Section[^>]*padding='
check "No hard-coded colours"                  has_not '#[0-9a-fA-F]{3,8}|rgba?\('
check "No type errors in Demo.tsx"             no_type_errors

[ "$FAILED" -eq 0 ] && echo "All checks passed. Now compare it with the design by eye." || exit 1
