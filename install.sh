#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/cf-pages-preview"

if [[ ! -d "$SRC_DIR" ]]; then
  echo "ERROR: cf-pages-preview directory not found next to install.sh" >&2
  exit 1
fi

mkdir -p "$HOME/.codex/skills"
rm -rf "$HOME/.codex/skills/cf-pages-preview"
cp -R "$SRC_DIR" "$HOME/.codex/skills/cf-pages-preview"

if [[ -d "$HOME/.claude" ]]; then
  mkdir -p "$HOME/.claude/skills"
  rm -rf "$HOME/.claude/skills/cf-pages-preview"
  cp -R "$SRC_DIR" "$HOME/.claude/skills/cf-pages-preview"
fi

echo "Installed cf-pages-preview skill."
echo "For non-skill AI tools, copy PROMPT.md or AGENTS.md/CLAUDE.md/GEMINI.md into the target project."
echo "Restart Codex / Claude Code / your IDE to reload skill routing."
