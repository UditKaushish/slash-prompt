#!/usr/bin/env bash
# slash-prompt installer
# Installs /prompt and /prompt-review for Claude Code and/or Codex CLI.
# Safe to re-run: it just overwrites the two command files with the latest version.
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/UditKaushish/slash-prompt/main"
# Directory of this script when it is run from a file (a clone of the repo).
# Left empty when the script is piped into bash (curl | bash): there is no
# script file then, and the current directory must not be mistaken for a clone.
SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || echo "")"
fi

installed_any=false

# Fetch a file either from the local repo checkout (if running from a clone)
# or from GitHub raw (if running via curl | bash).
fetch() { # fetch <relative-path> <destination>
  local rel="$1" dest="$2"
  if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/$rel" ]; then
    cp "$SCRIPT_DIR/$rel" "$dest"
  else
    curl -fsSL "$REPO_RAW/$rel" -o "$dest"
  fi
}

# --- Claude Code ---
if command -v claude >/dev/null 2>&1 || [ -d "$HOME/.claude" ]; then
  mkdir -p "$HOME/.claude/commands"
  fetch "claude-code/prompt.md"        "$HOME/.claude/commands/prompt.md"
  fetch "claude-code/prompt-review.md" "$HOME/.claude/commands/prompt-review.md"
  echo "✓ Claude Code: installed /prompt and /prompt-review  (~/.claude/commands/)"
  installed_any=true
fi

# --- Codex CLI ---
if command -v codex >/dev/null 2>&1 || [ -d "$HOME/.codex" ]; then
  mkdir -p "$HOME/.codex/prompts"
  fetch "codex/prompt.md"        "$HOME/.codex/prompts/prompt.md"
  fetch "codex/prompt-review.md" "$HOME/.codex/prompts/prompt-review.md"
  echo "✓ Codex CLI: installed /prompt and /prompt-review  (~/.codex/prompts/)"
  installed_any=true
fi

if [ "$installed_any" = false ]; then
  echo "Neither Claude Code (~/.claude) nor Codex CLI (~/.codex) was found."
  echo "Install one of them first, or copy the .md files manually — see README."
  exit 1
fi

echo ""
echo "Done. Open a NEW session in your CLI and type:  /prompt <your rough prompt>"
