@echo off
TITLE CyberSec Lab - Inicio
echo ============================================
echo   ADVERTENCIA: ENTORNO DE HACKING ETICO
echo   NO EXPONER A INTERNET
echo ============================================
echo.
echo Iniciando CyberSec Lab...
docker-compose up -d
echo.
echo Servicios disponibles:
echo - DVWA: http://localhost:8082 (admin/password)
echo - Juice Shop: http://localhost:3001
echo.
pause
