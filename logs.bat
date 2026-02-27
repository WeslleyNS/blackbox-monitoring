@echo off
chcp 65001 >nul
echo.
echo ==================================================
echo   Blackbox Monitoring Stack - Logs
echo ==================================================
echo.
echo Escolha o servico:
echo   1. Todos os servicos
echo   2. Blackbox Exporter
echo   3. VictoriaMetrics
echo   4. vmalert
echo   5. Alertmanager
echo   6. Grafana
echo.
set /p OPCAO="Opcao [1-6]: "

if "%OPCAO%"=="1" (
    docker compose logs --tail=100 --follow
) else if "%OPCAO%"=="2" (
    docker compose logs --tail=100 --follow blackbox
) else if "%OPCAO%"=="3" (
    docker compose logs --tail=100 --follow victoriametrics
) else if "%OPCAO%"=="4" (
    docker compose logs --tail=100 --follow vmalert
) else if "%OPCAO%"=="5" (
    docker compose logs --tail=100 --follow alertmanager
) else if "%OPCAO%"=="6" (
    docker compose logs --tail=100 --follow grafana
) else (
    echo [ERRO] Opcao invalida.
    pause
)
