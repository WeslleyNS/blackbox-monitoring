@echo off
chcp 65001 >nul
echo.
echo ==================================================
echo   Blackbox Monitoring Stack - Iniciando...
echo ==================================================
echo.

docker compose up -d

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERRO] Falha ao iniciar a stack.
    echo Verifique o Docker Desktop e tente novamente.
    pause
    exit /b 1
)

echo.
echo [OK] Stack iniciada com sucesso!
echo.
echo --------------------------------------------------
echo   URLs de Acesso:
echo --------------------------------------------------
echo   Blackbox Exporter  -^>  http://localhost:9115
echo   VictoriaMetrics    -^>  http://localhost:8428/vmui
echo   vmalert            -^>  http://localhost:8880/vmalert
echo   Alertmanager       -^>  http://localhost:9093
echo   Grafana            -^>  http://localhost:3000
echo   Login Grafana: admin / blackbox123
echo --------------------------------------------------
echo.
pause
