#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="pre-launch-site-auditor"
REPO_URL="https://github.com/AlexSavy/pre-launch-site-auditor.git"
TARGET="${1:-claude}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_to() {
  local dest="$1"
  mkdir -p "$dest"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete --exclude='.git' --exclude='__pycache__' "$SCRIPT_DIR/" "$dest/"
  else
    rm -rf "$dest"
    mkdir -p "$dest"
    cp -R "$SCRIPT_DIR/." "$dest/"
    rm -rf "$dest/.git"
  fi
  echo "Installed $SKILL_NAME -> $dest"
}

case "$TARGET" in
  claude|--claude)
    install_to "$HOME/.claude/skills/$SKILL_NAME"
    ;;
  antigravity|--antigravity)
    install_to "$HOME/.gemini/config/skills/$SKILL_NAME"
    ;;
  both|--both|all|--all)
    install_to "$HOME/.claude/skills/$SKILL_NAME"
    install_to "$HOME/.gemini/config/skills/$SKILL_NAME"
    ;;
  *)
    echo "Usage: ./install.sh [claude|antigravity|both]"
    exit 1
    ;;
esac

echo "Done! Source: $REPO_URL"
