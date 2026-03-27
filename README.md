# claudenardi — Claude Code Skills & Settings

Repositório de skills (slash commands) e configurações do Claude Code.

## Estrutura

```
commands/   → Skills personalizados (.md) → sincronizados em ~/.claude/commands/
settings/   → settings.json do Claude Code
```

## Instalar

```bash
git clone https://github.com/vitornarddi-cmyk/claudenardi.git
cd claudenardi
bash install.sh
```

## Atualizar o repo com skills locais

```bash
bash sync.sh
git add .
git commit -m "update skills"
git push
```
