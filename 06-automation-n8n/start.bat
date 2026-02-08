@echo off
TITLE Automation n8n - Inicio
echo Iniciando n8n Automation...
docker-compose up -d
echo.
echo Servicio disponible:
echo - n8n: http://localhost:5678 (admin/admin)
echo.
echo Ideal para:
echo - Bots de Trading
echo - Integraciones con APIs
echo - Automatizacion de tareas
echo.
pause
