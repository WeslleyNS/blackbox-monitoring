# ============================================================
# logs.ps1 — Exibe logs dos containers
# ============================================================
# Uso:
#   .\logs.ps1                    → logs de todos os serviços
#   .\logs.ps1 blackbox           → logs do Blackbox Exporter
#   .\logs.ps1 victoriametrics    → logs do VictoriaMetrics
#   .\logs.ps1 vmalert            → logs do vmalert
#   .\logs.ps1 alertmanager       → logs do Alertmanager
#   .\logs.ps1 grafana            → logs do Grafana
# ============================================================

param(
    [string]$Service = "",
    [int]$Lines = 100
)

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Magenta
Write-Host "║       Blackbox Monitoring Stack — Logs               ║" -ForegroundColor Magenta
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Magenta
Write-Host ""

$validServices = @("blackbox", "victoriametrics", "vmalert", "alertmanager", "grafana")

if ($Service -ne "" -and $validServices -notcontains $Service) {
    Write-Host "[ERRO] Serviço inválido: $Service" -ForegroundColor Red
    Write-Host "Opções: $($validServices -join ', ')" -ForegroundColor Yellow
    exit 1
}

if ($Service -eq "") {
    Write-Host "[INFO] Exibindo logs de todos os serviços (últimas $Lines linhas)..." -ForegroundColor Yellow
    Write-Host ""
    docker compose logs --tail=$Lines --follow
} else {
    Write-Host "[INFO] Exibindo logs de '$Service' (últimas $Lines linhas)..." -ForegroundColor Yellow
    Write-Host ""
    docker compose logs --tail=$Lines --follow $Service
}
