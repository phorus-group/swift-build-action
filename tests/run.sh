#!/bin/bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d "$here/work.XXXXXX")"
trap 'rm -rf "$work"' EXIT
fail=0

check() {
  local name="$1"
  shift
  if "$@"; then echo "ok   $name"; else echo "FAIL $name"; fail=1; fi
}

cd "$here/fixture"
OUTPUT_DIR="$work/release" "$here/../scripts/build.sh" > /dev/null 2>&1
check "the release build copies the executable to the output" test "$("$work/release/Fixture")" = hello

OUTPUT_DIR="$work/debug" CONFIGURATION=debug PRODUCTS=Fixture "$here/../scripts/build.sh" > /dev/null 2>&1
check "a named product builds in debug" test -x "$work/debug/Fixture"

if OUTPUT_DIR="$work/missing" PRODUCTS=NoSuchProduct "$here/../scripts/build.sh" > /dev/null 2>&1; then
  check "a missing product fails the script" false
else
  check "a missing product fails the script" true
fi

exit "$fail"
