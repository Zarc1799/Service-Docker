@echo off
TITLE Personal Cloud Storage - Inicio
echo Iniciando Nextcloud...
docker-compose up -d
echo.
echo Servicio disponible:
echo - Nextcloud: http://localhost:8081
echo.
echo Primera vez: Configura admin y base de datos
echo - DB Host: db
echo - DB User: nextcloud
echo - DB Pass: nextcloud_user_pass
echo - DB Name: nextcloud
echo.
pause
