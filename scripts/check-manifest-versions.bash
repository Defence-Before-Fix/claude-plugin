#!/usr/bin/env bash
#
# Fails when the marketplace entry does not declare the same version as the
# plugin manifest.

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

plugin="$(jq -er '.version' "$root/.claude-plugin/plugin.json")"
listed="$(jq -er --arg name "$(jq -er '.name' "$root/.claude-plugin/plugin.json")" \
  '.plugins[] | select(.name == $name) | .version' "$root/.claude-plugin/marketplace.json")"

if [[ "$plugin" != "$listed" ]]; then
  echo "FAIL plugin.json says $plugin, marketplace.json says $listed"
  exit 1
fi
echo "ok   version $plugin"
