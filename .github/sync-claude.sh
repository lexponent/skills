#!/usr/bin/env bash
# Copies the shared files into claude/, the folder submitted to Claude's plugin directory.
# Claude's directory scans every file in the submitted folder and refuses other hosts'
# files (for example the OpenAI sign-in block in mcp.json), so the Claude plugin has its
# own folder. It also refuses symlinks, so these are real copies. --check fails on drift.
set -euo pipefail
cd "$(dirname "$0")/.."

rm -rf claude/skills
cp -R skills claude/skills
cp assets/logo.png claude/.claude-plugin/icon.png
cp README.md LICENSE claude/

generated=(claude/skills claude/.claude-plugin/icon.png claude/README.md claude/LICENSE)
drift=$(git diff --name-only -- "${generated[@]}"; git ls-files --others --exclude-standard -- "${generated[@]}")
if [[ "${1:-}" == "--check" && -n "$drift" ]]; then
  echo "$drift" >&2
  echo "claude/ is out of sync with the root. Run .github/sync-claude.sh and commit the result." >&2
  exit 1
fi
