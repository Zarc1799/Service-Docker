# 03 - Personal Cloud Storage

## ☁️ Descripción
Servidor de nube privada basado en **Nextcloud**, la alternativa open-source a Google Drive/Dropbox. Incluye **MariaDB** como base de datos.

## 🎯 Casos de Uso
- Almacenar archivos personales de forma segura
- Sincronizar entre dispositivos (apps disponibles para móvil/desktop)
- Compartir archivos con enlaces
- Calendario y contactos sincronizados

## 🔧 Configuración

### Primera Instalación
1. Accede a http://localhost:8081
2. Crea una cuenta de administrador
3. Configura la base de datos:
   - **Tipo**: MySQL/MariaDB
   - **Usuario**: `nextcloud`
   - **Contraseña**: `nextcloud_user_pass`
   - **Base de datos**: `nextcloud`
   - **Host**: `db`

### Cambiar Puerto
Edita `docker-compose.yml`:
```yaml
ports:
  - "9000:80"  # Cambiar de 8081 a 9000
```

### Aumentar Límite de Subida
Crea un archivo `upload.ini` en la carpeta:
```ini
upload_max_filesize = 2G
post_max_size = 2G
```

Modifica `docker-compose.yml`:
```yaml
app:
  volumes:
    - ./upload.ini:/usr/local/etc/php/conf.d/upload.ini
```

### Habilitar HTTPS (Producción)
Usa un proxy inverso como Nginx o Traefik con certificados Let's Encrypt.

## 🚀 Uso
```bash
docker-compose up -d
```
- **Nextcloud**: http://localhost:8081

### Apps Recomendadas
Desde el panel de Nextcloud:
- **Deck**: Gestión de tareas estilo Trello
- **Notes**: Notas sincronizadas
- **Talk**: Videollamadas

## 🛠️ Troubleshooting
**Problema**: "Error al conectar con la base de datos"
- Espera 30 segundos a que MariaDB termine de iniciar
- Verifica logs: `docker logs nextcloud-db`

**Problema**: Advertencias de seguridad en el panel
- Ejecuta: `docker exec -u www-data nextcloud-app php occ maintenance:repair`
