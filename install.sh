#!/bin/bash
# install.sh — Sincroniza skills e settings do claudenardi para ~/.claude/

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Instalando skills do claudenardi..."

# Cria diretório de commands se não existir
mkdir -p "$CLAUDE_DIR/commands"

# Copia skills (commands)
if [ "$(ls -A "$REPO_DIR/commands" 2>/dev/null)" ]; then
  cp -v "$REPO_DIR/commands/"*.md "$CLAUDE_DIR/commands/" 2>/dev/null || true
  echo "Skills instalados em $CLAUDE_DIR/commands/"
else
  echo "Nenhum skill encontrado em commands/"
fi

# Copia settings.json se existir
if [ -f "$REPO_DIR/settings/settings.json" ]; then
  cp -v "$REPO_DIR/settings/settings.json" "$CLAUDE_DIR/settings.json"
  echo "Settings copiado para $CLAUDE_DIR/settings.json"
fi

echo "Pronto!"
