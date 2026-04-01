@echo off
setlocal
cd /d "%~dp0"
title Reflux v9 - Final
echo ============================================
echo   Reflux v9 - Solucao Definitiva
echo ============================================
echo.
echo [DICA] Se o addon aparecer sem conteudo:
echo 1. Acesse https://redecanais.cafe no seu navegador.
echo 2. Resolva o "Just a moment" se aparecer.
echo 3. Aperte F12 -> Application -> Cookies.
echo 4. Copie o valor do cookie 'cf_clearance'.
echo 5. Cole no arquivo .env: CLOUDFLARE_COOKIE="cf_clearance=VALOR_AQUI"
echo.
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Node.js nao encontrado.
    pause
    exit /b 1
)
if not exist "node_modules" (
    echo [INFO] Instalando dependencias...
    call npm install --omit=dev --legacy-peer-deps
)
echo [INFO] Iniciando servidor...
node dist/src/main.js
if %errorlevel% neq 0 (
    echo [ERRO] Servidor parou com codigo %errorlevel%
    pause
)
