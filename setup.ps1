# ============================================================
# Setup de Claude Code - reproduce la configuracion completa
# Ejecutar en PowerShell: .\setup.ps1
# ============================================================

$ErrorActionPreference = "Stop"

# Localizar el ejecutable de claude
$claude = (Get-Command claude -ErrorAction SilentlyContinue).Source
if (-not $claude) {
    $candidate = Get-ChildItem "$env:APPDATA\claude\claude-code" -Filter claude.exe -Recurse -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending | Select-Object -First 1
    if ($candidate) { $claude = $candidate.FullName }
}
if (-not $claude) { Write-Error "No se encontro claude.exe"; exit 1 }
Write-Output "Usando: $claude"

# 1. Marketplaces
$marketplaces = @(
    "anthropics/claude-plugins-official",
    "obra/superpowers-marketplace",
    "czlonkowski/n8n-skills",
    "Agents365-ai/365-skills"
)
foreach ($m in $marketplaces) {
    Write-Output "=== Marketplace add: $m ==="
    & $claude plugin marketplace add $m
}

# 2. Plugins
$plugins = @(
    "superpowers@superpowers-marketplace",
    "feature-dev@claude-plugins-official",
    "claude-md-management@claude-plugins-official",
    "firecrawl@claude-plugins-official",
    "playwright@claude-plugins-official",
    "context7@claude-plugins-official",
    "serena@claude-plugins-official",
    "n8n-mcp-skills@n8n-mcp-skills",
    "excalidraw@365-skills"
)
foreach ($p in $plugins) {
    Write-Output "=== Plugin install: $p ==="
    & $claude plugin install $p
}

# 3. Verificacion
Write-Output "=== Plugins instalados ==="
& $claude plugin list

Write-Output ""
Write-Output "Listo. Reinicia Claude Code para cargar los MCP servers."
