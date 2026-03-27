#!/bin/bash
# sync.sh — Atualiza o repo com os skills e settings locais atuais

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Sincronizando ~/.claude/ para o repositório..."

# Copia skills locais para o repo
if [ -d "$CLAUDE_DIR/commands" ] && [ "$(ls -A "$CLAUDE_DIR/commands" 2>/dev/null)" ]; then
  cp -v "$CLAUDE_DIR/commands/"*.md "$REPO_DIR/commands/" 2>/dev/null || true
  echo "Skills copiados para commands/"
else
  echo "Nenhum skill local encontrado em ~/.claude/commands/"
fi

# Copia settings.json se existir
if [ -f "$CLAUDE_DIR/settings.json" ]; then
  cp -v "$CLAUDE_DIR/settings.json" "$REPO_DIR/settings/settings.json"
  echo "Settings copiado para settings/"
fi

echo "Pronto! Faça commit e push para salvar no GitHub."
