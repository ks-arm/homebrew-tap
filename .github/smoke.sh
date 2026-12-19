#!/bin/bash
# Smoke-test the cask before it is pushed: install it into a temp appdir, check the
# app without launching it (no Gatekeeper flakiness), then uninstall.
# Usage: .github/smoke.sh <expected-version> [cask]   (the cask's tap must be tapped)
set -euo pipefail
want=$1
cask=${2:-ks-arm/tap/ks-cache-cleaner}
dir=$(mktemp -d)
trap 'brew uninstall --cask "$cask" >/dev/null 2>&1 || true; rm -rf "$dir"' EXIT

brew install --cask --appdir="$dir" "$cask"   # also fails on a sha256 mismatch or a DMG that won't mount
app="$dir/KS Cache Cleaner.app"
plist="$app/Contents/Info.plist"
got=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$plist")
[[ $got == "$want" ]] || { echo "Info.plist version $got != $want" >&2; exit 1; }
codesign -v --verbose=2 "$app"
bin="$app/Contents/MacOS/$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$plist")"
archs=" $(lipo -archs "$bin") "
[[ $archs == *" arm64 "* && $archs == *" x86_64 "* ]] || { echo "not universal:$archs" >&2; exit 1; }

brew uninstall --cask "$cask"
[[ ! -e $app ]] || { echo "uninstall left $app" >&2; exit 1; }
echo "Smoke test passed: $cask $want"
