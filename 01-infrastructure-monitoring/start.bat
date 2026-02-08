@echo off
TITLE Infrastructure Monitoring - Inicio
echo Iniciando Infrastructure Monitoring...
docker-compose up -d
echo.
echo Servicios disponibles:
echo - Grafana: http://localhost:3000 (admin/admin)
echo - Prometheus: http://localhost:9090
echo.
pause
