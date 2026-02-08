@echo off
TITLE Network Defense - Inicio
echo Iniciando AdGuard Home...
docker-compose up -d
echo.
echo Servicio disponible:
echo - Setup inicial: http://localhost:3002 (solo primera vez)
echo - Panel Admin: http://localhost:8083
echo - DNS: Puerto 53
echo.
echo NOTA: Configura tus dispositivos para usar este servidor como DNS
echo       IP del servidor: [Tu IP local]
echo.
pause
