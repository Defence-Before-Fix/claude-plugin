#!/usr/bin/env bash
#
# Fails when an agent is told to write a file but is not given the Write tool.
# Without it the only way to produce the file is a shell redirect, which the
# host project's guards on written content never see.

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

status=0
checked=0
for agent in "$root"/agents/*.md; do
  checked=$((checked + 1))
  if ! grep -q -i -E '\bwrites?\b.*\bfile\b' "$agent"; then
    echo "ok   ${agent#"$root"/}: writes no file"
  elif grep -q -E '^tools:.*\bWrite\b' "$agent"; then
    echo "ok   ${agent#"$root"/}: has Write"
  else
    echo "FAIL ${agent#"$root"/}: told to write a file, but 'tools:' has no Write"
    status=1
  fi
done

if [[ "$checked" -eq 0 ]]; then
  echo "FAIL no agent files found under agents/" >&2
  exit 1
fi
exit "$status"
