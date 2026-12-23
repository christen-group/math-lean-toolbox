#!/usr/bin/env bash
# Checks every entry's Lean file: builds the Mathlib and CSLib modules the
# entries import, then elaborates each file. Prints the output of #eval lines.
# Exit status 1 if a file has an error.
set -euo pipefail
cd "$(dirname "$0")/.."
files=$(ls */*.lean)
# Modules imported by the entries, built once (Mathlib from the cache).
mods=$(grep -h '^import ' $files | awk '{print $2}' | sort -u)
[ -n "$mods" ] && lake build $mods
status=0
for f in $files; do
  echo "== $f"
  lake env lean "$f" || status=1
done
exit $status
