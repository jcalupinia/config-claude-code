#!/usr/bin/env bash
# ============================================================
# Setup de Claude Code - reproduce la configuracion completa
# Ejecutar: bash setup.sh
# ============================================================
set -e

# Localizar el ejecutable de claude
CLAUDE="$(command -v claude || true)"
if [ -z "$CLAUDE" ]; then
  CLAUDE="$(find "$HOME/AppData/Roaming/claude/claude-code" -name claude.exe 2>/dev/null | sort -r | head -1)"
fi
if [ -z "$CLAUDE" ]; then
  echo "No se encontro el ejecutable de claude" >&2
  exit 1
fi
echo "Usando: $CLAUDE"

# 1. Marketplaces
for m in \
  "anthropics/claude-plugins-official" \
  "obra/superpowers-marketplace" \
  "czlonkowski/n8n-skills" \
  "Agents365-ai/365-skills"
do
  echo "=== Marketplace add: $m ==="
  "$CLAUDE" plugin marketplace add "$m"
done

# 2. Plugins
for p in \
  "superpowers@superpowers-marketplace" \
  "feature-dev@claude-plugins-official" \
  "claude-md-management@claude-plugins-official" \
  "firecrawl@claude-plugins-official" \
  "playwright@claude-plugins-official" \
  "context7@claude-plugins-official" \
  "serena@claude-plugins-official" \
  "n8n-mcp-skills@n8n-mcp-skills" \
  "excalidraw@365-skills"
do
  echo "=== Plugin install: $p ==="
  "$CLAUDE" plugin install "$p"
done

# 3. Verificacion
echo "=== Plugins instalados ==="
"$CLAUDE" plugin list

echo ""
echo "Listo. Reinicia Claude Code para cargar los MCP servers."
