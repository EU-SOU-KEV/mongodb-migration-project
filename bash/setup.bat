@echo off
title MongoDB Migration Project

echo ==========================================
echo MongoDB Migration Project Setup
echo ==========================================
echo.

REM Crear carpeta logs si no existe
if not exist "..\logs" (
    mkdir "..\logs"
    echo Carpeta logs creada.
)

echo Verificando Docker...
docker --version

if %errorlevel% neq 0 (
    echo ERROR: Docker no esta instalado.
    pause
    exit
)

echo.
echo Docker detectado correctamente.
echo.

echo Buscando archivos SQL...

dir /s /b "..\sql\*.sql"

echo.
echo Buscando archivos JSON...

dir /s /b "..\mongo\*.json"

echo.
echo ==========================================
echo ENTORNO VALIDADO CORRECTAMENTE
echo ==========================================

pause