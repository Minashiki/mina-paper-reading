#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="mina-paper-reading"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

TARGETS=(
  "$HOME/.gemini/config/skills"  # Antigravity
  "$HOME/.claude/skills"         # Claude Code
  "$HOME/.agents/skills"         # Codex / Universal Agent Skills
  "$HOME/.cursor/skills"         # Cursor
)

MODE="auto"
for arg in "$@"; do
  case "$arg" in
    --all) MODE="all" ;;
    --uninstall) MODE="uninstall" ;;
    -h|--help)
      echo "Usage: ./install.sh [--all | --uninstall]"
      echo "  (default)    Symlink $SKILL_NAME into all existing local agent skills directories"
      echo "  --all        Create missing agent skills directories and symlink into all of them"
      echo "  --uninstall  Remove symlinks created by this script (keeps repo & profile.md intact)"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

if [[ "$MODE" == "uninstall" ]]; then
  for dir in "${TARGETS[@]}"; do
    link="$dir/$SKILL_NAME"
    if [[ -L "$link" ]]; then
      rm "$link"
      echo "Removed symlink: $link"
    fi
  done
  exit 0
fi

# Initialize local profile.md if missing (kept gitignored, shared by all symlinked agents)
if [[ ! -f "$REPO_DIR/profile.md" && -f "$REPO_DIR/profile.example.md" ]]; then
  cp "$REPO_DIR/profile.example.md" "$REPO_DIR/profile.md"
  echo "Created local profile.md from profile.example.md (gitignored, shared across local agents)."
fi

linked=0
for dir in "${TARGETS[@]}"; do
  if [[ "$MODE" == "all" ]]; then
    mkdir -p "$dir"
  fi
  if [[ -d "$dir" ]]; then
    link="$dir/$SKILL_NAME"
    if [[ -e "$link" && ! -L "$link" ]]; then
      echo "Skipped (non-symlink already exists): $link"
      continue
    fi
    ln -sfn "$REPO_DIR" "$link"
    echo "Linked: $link -> $REPO_DIR"
    linked=$((linked + 1))
  fi
done

if [[ "$linked" -eq 0 ]]; then
  mkdir -p "$HOME/.agents/skills"
  ln -sfn "$REPO_DIR" "$HOME/.agents/skills/$SKILL_NAME"
  echo "Linked: $HOME/.agents/skills/$SKILL_NAME -> $REPO_DIR"
fi

echo "Done! All linked agents now share $REPO_DIR (including local profile.md)."
