#!/usr/bin/env bash
# Claude Scaffold installer (macOS/Linux/WSL)
# Usage:
#   ./install.sh /path/to/project
#   curl -fsSL https://raw.githubusercontent.com/HusseinSKhazem/ClaudeScafold/main/install.sh | bash -s -- /path/to/project
set -euo pipefail

TARGET="${1:?Usage: install.sh /path/to/project}"
REPO_RAW="${SCAFFOLD_REPO:-https://github.com/HusseinSKhazem/ClaudeScafold}"

[ -d "$TARGET" ] || { echo "✗ Target does not exist: $TARGET"; exit 1; }

# Resolve source: local checkout (template/ next to this script) or download
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || echo "")"
if [ -n "$SRC_DIR" ] && [ -d "$SRC_DIR/template" ]; then
  SRC="$SRC_DIR/template"
else
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  echo "↓ Downloading scaffold..."
  curl -fsSL "$REPO_RAW/archive/refs/heads/main.tar.gz" | tar -xz -C "$TMP" --strip-components=1
  SRC="$TMP/template"
fi

# Copy .claude/, never clobbering an existing memory bank
mkdir -p "$TARGET/.claude"
if [ -d "$TARGET/.claude/memory" ]; then
  echo "⚠ Existing memory bank found — preserving it."
  rsync -a --exclude 'memory' "$SRC/.claude/" "$TARGET/.claude/"
else
  rsync -a "$SRC/.claude/" "$TARGET/.claude/"
fi

# CLAUDE.md: don't overwrite
if [ -f "$TARGET/CLAUDE.md" ]; then
  echo "⚠ CLAUDE.md exists — left untouched. Template: $SRC/CLAUDE.md"
else
  cp "$SRC/CLAUDE.md" "$TARGET/CLAUDE.md"
fi
cp -n "$SRC/CLAUDE.local.md.example" "$TARGET/CLAUDE.local.md.example" 2>/dev/null || true

# .gitignore entry
grep -qs "CLAUDE.local.md" "$TARGET/.gitignore" || printf "\n# Claude Scaffold — personal files\nCLAUDE.local.md\n" >> "$TARGET/.gitignore"

chmod +x "$TARGET"/.claude/hooks/scripts/*.py 2>/dev/null || true
echo "✅ Installed into $TARGET"
echo "→ Next: cd $TARGET && claude   then run: /onboard"
