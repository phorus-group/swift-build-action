#!/bin/bash
set -euo pipefail

configuration="${CONFIGURATION:-release}"
output="${OUTPUT_DIR:-build}"
mkdir -p "$output"
output="$(cd "$output" && pwd)"

if [ -n "${XCODE_PROJECT:-}" ]; then
  xcodebuild -project "$XCODE_PROJECT" -scheme "$XCODE_SCHEME" -configuration "$(printf '%s' "${configuration:0:1}" | tr '[:lower:]' '[:upper:]')${configuration:1}" \
    -derivedDataPath "$output/DerivedData" CODE_SIGNING_ALLOWED=NO build
  find "$output/DerivedData/Build/Products" -maxdepth 2 -name '*.app' -exec cp -R {} "$output/" \;
else
  read -r -a products <<< "${PRODUCTS:-}"
  if [ "${#products[@]}" -eq 0 ]; then
    swift build -c "$configuration"
  else
    for product in "${products[@]}"; do
      swift build -c "$configuration" --product "$product"
    done
  fi
  bin="$(swift build -c "$configuration" --show-bin-path)"
  find "$bin" -maxdepth 1 -type f -perm -u+x -exec cp {} "$output/" \;
  find "$bin" -maxdepth 1 -name '*.bundle' -exec cp -R {} "$output/" \;
fi
