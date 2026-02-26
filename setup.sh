#!/bin/bash
# setup.sh - SAP Claude Skills セットアップスクリプト
# 使用方法: ./setup.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMANDS_DIR="$HOME/.claude/commands"

echo "=== SAP Claude Skills Setup ==="
echo "Source: $SCRIPT_DIR"
echo ""

# 1. コマンドディレクトリを作成
mkdir -p "$COMMANDS_DIR"

# 2. 既存のリンクをクリア（このリポジトリからのもののみ）
echo "Cleaning old links..."
for link in "$COMMANDS_DIR"/*.md; do
  if [ -L "$link" ]; then
    target=$(readlink "$link")
    if [[ "$target" == *"sap-claude-skills"* ]] || [[ "$target" == *"$SCRIPT_DIR"* ]]; then
      rm "$link"
    fi
  fi
done

# 3. スキルをシンボリックリンク
echo "Linking skills..."
count=0
for skill in "$SCRIPT_DIR"/skills/**/*.md; do
  if [ -f "$skill" ]; then
    filename=$(basename "$skill")
    ln -sf "$skill" "$COMMANDS_DIR/$filename"
    echo "  ✓ $filename"
    ((count++))
  fi
done

echo ""
echo "=== Setup Complete ==="
echo "Linked $count skills to $COMMANDS_DIR"
echo ""
echo "Available commands:"
ls -1 "$COMMANDS_DIR"/*.md 2>/dev/null | xargs -I {} basename {} .md | sed 's/^/  \//'
echo ""
echo "To update later: cd $SCRIPT_DIR && git pull && ./setup.sh"
