#!/usr/bin/env bash
# Copies shared skills from skills/ into plugin directories that are installed
# on their own. Marketplaces copy only the plugin directory, so a symlink out of
# it would dangle; the copy is committed instead.
#
#   scripts/sync-plugin-skills.sh          update the copies
#   scripts/sync-plugin-skills.sh --check  fail if a copy is out of date
set -euo pipefail

cd "$(dirname "$0")/.."

# plugin copies of skills/<name>
copies=(
  grok/skills/kernel-mcp
)

case "${1:-}" in
  "") check=false ;;
  --check) check=true ;;
  *) echo "usage: $0 [--check]" >&2; exit 2 ;;
esac

status=0
for dst in "${copies[@]}"; do
  src="skills/$(basename "$dst")"
  [[ -d $src ]] || { echo "$src does not exist" >&2; exit 1; }
  if $check; then
    if ! diff -ru "$src" "$dst" >&2; then
      echo "$dst is out of date with $src. Run: scripts/sync-plugin-skills.sh" >&2
      status=1
    fi
  else
    rm -rf "$dst"
    mkdir -p "$(dirname "$dst")"
    cp -R "$src" "$dst"
    echo "copied $src -> $dst"
  fi
done
exit $status
