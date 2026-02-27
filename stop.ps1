# ============================================================
# stop.ps1 — Para a stack Blackbox Monitoring
# ============================================================

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Yellow
Write-Host "║       Blackbox Monitoring Stack — Parando            ║" -ForegroundColor Yellow
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Yellow
Write-Host ""

$confirm = Read-Host "Deseja parar a stack? (s/N)"
if ($confirm -ne "s" -and $confirm -ne "S") {
    Write-Host "[CANCELADO] Stack continua rodando." -ForegroundColor Cyan
    exit 0
}

Write-Host "[INFO] Parando containers..." -ForegroundColor Yellow
docker compose down

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "[OK] Stack parada com sucesso." -ForegroundColor Green
    Write-Host "[DICA] Os dados estão preservados nos volumes Docker." -ForegroundColor DarkGray
    Write-Host "[DICA] Para remover TUDO (incluindo dados): docker compose down -v" -ForegroundColor Red
} else {
    Write-Host "[ERRO] Falha ao parar a stack." -ForegroundColor Red
}
Write-Host ""
