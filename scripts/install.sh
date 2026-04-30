#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="${1:-${CODEX_HOME:-$HOME/.codex}/skills}"

mkdir -p "$target"

for skill_dir in "$repo_root"/skills/*; do
  [ -d "$skill_dir" ] || continue
  skill_name="$(basename "$skill_dir")"
  rm -rf "$target/$skill_name"
  cp -R "$skill_dir" "$target/$skill_name"
  echo "Installed $skill_name -> $target/$skill_name"
done

echo "Done. Restart Codex or reload skills if needed."
