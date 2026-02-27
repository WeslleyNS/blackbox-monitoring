@echo off
chcp 65001 >nul
echo.
echo ==================================================
echo   Blackbox Monitoring Stack - Parando...
echo ==================================================
echo.

set /p CONFIRMA="Deseja parar a stack? (s/N): "
if /i "%CONFIRMA%" NEQ "s" (
    echo [CANCELADO] Stack continua rodando.
    pause
    exit /b 0
)

echo.
echo Parando containers...
docker compose down

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] Stack parada com sucesso.
    echo Os dados estao preservados nos volumes Docker.
    echo.
    echo Para remover TUDO incluindo dados, rode:
    echo   docker compose down -v
) else (
    echo.
    echo [ERRO] Falha ao parar a stack.
)

echo.
pause
