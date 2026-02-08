# 05 - Network Defense

## 🏰 Descripción
**AdGuard Home** es un servidor DNS que bloquea publicidad, rastreadores y malware a nivel de red. Funciona para **todos los dispositivos** conectados a tu red (móviles, Smart TVs, etc.).

## 🎯 Casos de Uso
- Bloquear anuncios en toda la red doméstica
- Proteger dispositivos IoT de rastreadores
- Control parental (bloquear dominios específicos)
- Ver estadísticas de consultas DNS

## 🔧 Configuración

### Primera Instalación
1. Accede a http://localhost:3002
2. Sigue el asistente de configuración:
   - Elige puerto de interfaz web (por defecto 80, ya mapeado a 8083)
   - Configura usuario/contraseña de admin
3. Una vez configurado, accede al panel en http://localhost:8083

### Configurar Dispositivos para Usar AdGuard
**Opción 1 - Router (Recomendado)**:
- Accede a la configuración de tu router
- Cambia el DNS primario a la IP de tu servidor (ej: `192.168.1.100`)

**Opción 2 - Por Dispositivo**:
- Windows: Panel de Control → Red → Propiedades IPv4 → DNS
- Android: WiFi → Configuración avanzada → DNS estático

### Listas de Bloqueo Recomendadas
En el panel de AdGuard, ve a "Filters" y añade:
- **AdGuard DNS filter**: Bloqueo general
- **EasyList**: Anuncios web
- **Peter Lowe's List**: Rastreadores
- **Malware Domains**: Protección contra malware

### Cambiar Puerto DNS (Avanzado)
Si el puerto 53 está ocupado, edita `docker-compose.yml`:
```yaml
ports:
  - "5353:53/tcp"
  - "5353:53/udp"
```

## 🚀 Uso
```bash
docker-compose up -d
```
- **Setup Inicial**: http://localhost:3002 (solo primera vez)
- **Panel Admin**: http://localhost:8083
- **DNS**: Puerto 53

### Verificar que Funciona
```bash
nslookup google.com 127.0.0.1
```
Deberías ver la respuesta desde AdGuard.

## 🛠️ Troubleshooting
**Problema**: "Port 53 already in use"
- Windows: Desactiva el servicio DNS Client temporalmente
- Linux: Detén `systemd-resolved`: `sudo systemctl stop systemd-resolved`

**Problema**: No bloquea anuncios
- Verifica que los dispositivos usan AdGuard como DNS
- Revisa las listas de filtros en Settings → DNS blocklists
