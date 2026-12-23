#!/usr/bin/env bash
# Checks that every entry folder is listed in README.md, has README.md, Makefile,
# a .lean and a .cpp file named after the folder, and that every entry listed in
# README.md exists. Exit status 1 if something is missing.
set -euo pipefail
cd "$(dirname "$0")/.."
status=0
for d in */; do
  d=${d%/}
  case "$d" in scripts|.lake) continue ;; esac
  grep -q "](${d}/)" README.md || { echo "not in README.md: $d"; status=1; }
  for f in README.md Makefile "$d.lean" "$d.cpp"; do
    [ -f "$d/$f" ] || { echo "no $f in: $d"; status=1; }
  done
done
for d in $(grep -o '](\([a-z0-9-]*\)/)' README.md | sed 's/](\(.*\)\/)/\1/' | sort -u); do
  [ -d "$d" ] || { echo "listed in README.md but missing: $d"; status=1; }
done
[ $status -eq 0 ] && echo "index complete: $(ls -d */ | grep -vc '^scripts/') entries"
exit $status
