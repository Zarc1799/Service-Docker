@echo off
TITLE Web Development Stack - Inicio
echo Iniciando Web Development Stack...
docker-compose up -d
echo.
echo Servicios disponibles:
echo - Web: http://proyecto.local (configurar hosts)
echo - phpMyAdmin: http://db.local
echo - Traefik Dashboard: http://localhost:8080
echo.
pause
