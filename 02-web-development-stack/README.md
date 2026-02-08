# 02 - Web Development Stack

## 🌐 Descripción
Entorno de desarrollo web completo con **Traefik** (proxy inverso automático), **Apache/PHP 8.2**, **MariaDB**, **Redis** (caché) y **phpMyAdmin**.

## 🎯 Casos de Uso
- Desarrollar aplicaciones PHP localmente con dominios personalizados
- Probar configuraciones de base de datos
- Simular entornos de producción

## 🔧 Configuración

### Usar Dominios Personalizados
1. Edita `docker-compose.yml` en la sección `web-server`:
```yaml
labels:
  - "traefik.http.routers.php.rule=Host(`miapp.local`)"
```

2. Añade a tu archivo hosts (`C:\Windows\System32\drivers\etc\hosts` en Windows o `/etc/hosts` en Linux):
```
127.0.0.1 miapp.local
127.0.0.1 db.local
```

### Cambiar Versión de PHP
Edita `docker-compose.yml`:
```yaml
web-server:
  image: php:8.1-apache  # Cambiar de 8.2 a 8.1
```

### Instalar Extensiones PHP (ej: mysqli)
Crea un `Dockerfile` en la carpeta:
```dockerfile
FROM php:8.2-apache
RUN docker-php-ext-install mysqli pdo pdo_mysql
```

Modifica `docker-compose.yml`:
```yaml
web-server:
  build: .  # En lugar de image: php:8.2-apache
```

### Configurar Base de Datos
Credenciales por defecto (cambiar en `docker-compose.yml`):
- **Host**: `db`
- **Usuario**: `devuser`
- **Contraseña**: `devpassword`
- **Base de Datos**: `mi_proyecto`

## 🚀 Uso
```bash
docker-compose up -d
```
- **Web**: http://proyecto.local
- **phpMyAdmin**: http://db.local
- **Traefik Dashboard**: http://localhost:8080

### Subir tu Código PHP
Coloca tus archivos en la carpeta `src/`. El archivo `index.php` ya incluido es solo un ejemplo.

## 🛠️ Troubleshooting
**Problema**: "This site can't be reached" en proyecto.local
- Verifica que añadiste la entrada en `/etc/hosts`
- Comprueba que Traefik esté corriendo: `docker ps | grep traefik`

**Problema**: Error de conexión a MySQL
- Asegúrate de usar `db` como host, no `localhost`
