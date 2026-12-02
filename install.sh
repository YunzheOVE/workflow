#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WITH_AGENTS_MD=0

for arg in "$@"; do
  case "$arg" in
    --with-agents-md) WITH_AGENTS_MD=1 ;;
    -h|--help)
      echo "Usage: ./install.sh [--with-agents-md]"
      echo "  Installs the 'workflow' skill via Skillshare (if available) or directly into ~/.claude, ~/.codex, and ~/.cursor."
      echo "  --with-agents-md  Also install templates/AGENTS.md to ~/.codex/AGENTS.md (never overwrites existing file)."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

install_direct() {
  local targets=("$HOME/.claude/skills" "$HOME/.codex/skills" "$HOME/.cursor/skills")
  local installed=0
  for base in "${targets[@]}"; do
    local parent
    parent="$(dirname "$base")"
    if [ -d "$parent" ]; then
      mkdir -p "$base/workflow"
      rm -rf "$base/workflow/references"
      cp "$SCRIPT_DIR/SKILL.md" "$base/workflow/SKILL.md"
      cp -R "$SCRIPT_DIR/references" "$base/workflow/references"
      echo "Installed workflow skill -> $base/workflow"
      installed=$((installed + 1))
    fi
  done
  if [ "$installed" -eq 0 ]; then
    mkdir -p "$HOME/.claude/skills/workflow"
    cp "$SCRIPT_DIR/SKILL.md" "$HOME/.claude/skills/workflow/SKILL.md"
    cp -R "$SCRIPT_DIR/references" "$HOME/.claude/skills/workflow/references"
    echo "Installed workflow skill -> $HOME/.claude/skills/workflow"
  fi
}

if command -v skillshare >/dev/null 2>&1; then
  echo "Skillshare detected — installing from local folder..."
  skillshare install "$SCRIPT_DIR" --name workflow --force
  skillshare sync
else
  echo "Skillshare not found — installing directly into detected agent skill folders..."
  install_direct
fi

if [ "$WITH_AGENTS_MD" -eq 1 ]; then
  mkdir -p "$HOME/.codex" "$HOME/.claude"
  if [ -f "$HOME/.codex/AGENTS.md" ]; then
    echo "Skipped ~/.codex/AGENTS.md (already exists)."
  else
    cp "$SCRIPT_DIR/templates/AGENTS.md" "$HOME/.codex/AGENTS.md"
    echo "Installed starter AGENTS.md -> $HOME/.codex/AGENTS.md"
  fi
  if [ ! -f "$HOME/.claude/CLAUDE.md" ]; then
    printf '@~/.codex/AGENTS.md\n' > "$HOME/.claude/CLAUDE.md"
    echo "Created ~/.claude/CLAUDE.md importing ~/.codex/AGENTS.md"
  fi
fi

echo "Done! Try: \"Use workflow Stage 1 (Research) for <your app idea>.\""
