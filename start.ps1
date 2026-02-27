# ============================================================
# start.ps1 — Inicia a stack Blackbox Monitoring
# ============================================================

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║       Blackbox Monitoring Stack — Iniciando          ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Verifica se Docker está disponível
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "[ERRO] Docker não encontrado. Instale o Docker Desktop primeiro." -ForegroundColor Red
    exit 1
}

# Sobe a stack
Write-Host "[INFO] Subindo containers..." -ForegroundColor Yellow
docker compose up -d

if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERRO] Falha ao iniciar a stack. Verifique os logs com: .\logs.ps1" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[OK] Stack iniciada com sucesso!" -ForegroundColor Green
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
Write-Host "  URLs de Acesso:" -ForegroundColor White
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
Write-Host "  🔍 Blackbox Exporter  → http://localhost:9115" -ForegroundColor Cyan
Write-Host "  📊 VictoriaMetrics    → http://localhost:8428/vmui" -ForegroundColor Cyan
Write-Host "  🔔 vmalert            → http://localhost:8880/vmalert" -ForegroundColor Cyan
Write-Host "  🚨 Alertmanager       → http://localhost:9093" -ForegroundColor Cyan
Write-Host "  📈 Grafana            → http://localhost:3000" -ForegroundColor Green
Write-Host "     Login: admin / blackbox123" -ForegroundColor DarkGray
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
Write-Host ""
Write-Host "[DICA] Para ver os logs: .\logs.ps1" -ForegroundColor Yellow
Write-Host "[DICA] Para parar:       .\stop.ps1" -ForegroundColor Yellow
Write-Host ""
