#!/bin/sh
# Builds the Swift client for macOS and runs it against the real Node F26 server from a BellTeam checkout.
# Usage: BELLTEAM_ROOT=/path/to/BellTeam scripts/interop/run.sh   (needs node and swiftc)
set -eu
: "${BELLTEAM_ROOT:?set BELLTEAM_ROOT to a BellTeam checkout}"
root=$(cd "$(dirname "$0")/../.." && pwd)
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
swiftc -O -o "$out/interop" "$root/Shared/DirectEntryProtocol.swift" "$root/scripts/interop/main.swift"
"$out/interop" "$root"
