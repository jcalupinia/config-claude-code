# Configuración de Claude Code

> Última actualización: 2026-05-21
> Estado: completa y funcional

## Resumen

- **9 plugins** activos (todos enabled)
- **MCP servers** conectados: context7, playwright, firecrawl, n8n-mcp-skills, serena
- **4 marketplaces** configurados
- **2 skills locales** conservadas

## Marketplaces (4)

| Marketplace | Origen GitHub | Tipo |
|---|---|---|
| `claude-plugins-official` | `anthropics/claude-plugins-official` | Oficial |
| `superpowers-marketplace` | `obra/superpowers-marketplace` | Comunidad (autorizado) |
| `n8n-mcp-skills` | `czlonkowski/n8n-skills` | Comunidad |
| `365-skills` | `Agents365-ai/365-skills` | Comunidad |

## Plugins (9)

| Plugin | Marketplace | Versión | MCP server | Función |
|---|---|---|---|---|
| `superpowers` | superpowers-marketplace | 5.1.0 | — | TDD, debugging, patrones de colaboración |
| `feature-dev` | claude-plugins-official | d68033bd1a25 | — | Workflow de desarrollo de features |
| `claude-md-management` | claude-plugins-official | 1.0.0 | — | Mantenimiento de archivos CLAUDE.md |
| `firecrawl` | claude-plugins-official | 1.0.8 | sí | Web scraping y crawling |
| `playwright` | claude-plugins-official | d68033bd1a25 | sí | Browser automation / testing E2E |
| `context7` | claude-plugins-official | d68033bd1a25 | sí | Documentación actualizada de librerías |
| `serena` | claude-plugins-official | d68033bd1a25 | sí | Análisis semántico de código |
| `n8n-mcp-skills` | n8n-mcp-skills | 1.9.0 | sí | Workflows de automatización n8n |
| `excalidraw` | 365-skills | 1.0.0 | — | Generación de diagramas |

## Skills locales conservadas (2)

Ubicación: `~/.claude/skills/`

- `frontend-design` — Diseño de interfaces frontend
- `webapp-testing` — Testing de apps web con Playwright

## Cómo reproducir esta configuración

### Opción A — Script automático

Ejecutar el script `setup.ps1` (Windows) o `setup.sh` (Linux/Mac) incluido en esta carpeta.

### Opción B — Comandos manuales

Dentro del prompt de Claude Code, ejecutar:

```
# 1. Agregar marketplaces
/plugin marketplace add anthropics/claude-plugins-official
/plugin marketplace add obra/superpowers-marketplace
/plugin marketplace add czlonkowski/n8n-skills
/plugin marketplace add Agents365-ai/365-skills

# 2. Instalar plugins
/plugin install superpowers@superpowers-marketplace
/plugin install feature-dev@claude-plugins-official
/plugin install claude-md-management@claude-plugins-official
/plugin install firecrawl@claude-plugins-official
/plugin install playwright@claude-plugins-official
/plugin install context7@claude-plugins-official
/plugin install serena@claude-plugins-official
/plugin install n8n-mcp-skills@n8n-mcp-skills
/plugin install excalidraw@365-skills
```

Reiniciar Claude Code después de instalar para que carguen los MCP servers.

## Verificación

```
/plugin
```

Todos los plugins deben aparecer con estado `enabled`.
