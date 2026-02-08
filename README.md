# 🐳 Servicios Docker Profesionales
> Colección de entornos contenerizados para administración de sistemas, desarrollo y ciberseguridad.

---

## 📂 Servicios Disponibles

| # | Servicio | Stack | Puerto | Documentación |
|---|----------|-------|--------|---------------|
| 01 | **Observabilidad** | Prometheus, Grafana, NodeExporter | 3000 | [README](01-infrastructure-monitoring/README.md) |
| 02 | **Desarrollo Web** | Traefik, PHP, MariaDB, Redis | 80/443 | [README](02-web-development-stack/README.md) |
| 03 | **Nube Privada** | Nextcloud, MariaDB | 8081 | [README](03-personal-cloud-storage/README.md) |
| 04 | **CyberSec Lab** | DVWA, Juice Shop | 8082, 3001 | [README](04-cybersec-lab/README.md) |
| 05 | **Defensa de Red** | AdGuard Home | 8083, 53 | [README](05-network-defense/README.md) |
| 06 | **Automatización** | n8n | 5678 | [README](06-automation-n8n/README.md) |

---

## 🚀 Inicio Rápido

Cada servicio tiene sus propios scripts de inicio en su carpeta:

### Windows
```powershell
cd 01-infrastructure-monitoring
.\start.bat
```

### Linux/Mac
```bash
cd 01-infrastructure-monitoring
chmod +x start.sh
./start.sh
```

---

## ⚙️ Configuración de Inicio Automático

### Windows (Ejecutar al Iniciar Sesión)

**Opción 1 - Startup Folder (Recomendado)**
1. Presiona `Win + R` → Escribe `shell:startup` → Enter
2. Crea accesos directos a los `start.bat` de los servicios que quieras auto-iniciar
3. Los servicios se iniciarán automáticamente al hacer login

**Opción 2 - Task Scheduler (Avanzado)**
1. Abre "Programador de tareas"
2. Crear tarea básica → Trigger: "Al iniciar sesión"
3. Acción: Iniciar programa → Selecciona el `start.bat` del servicio

### Linux (Systemd Service)

Crea un servicio por cada Docker que quieras auto-iniciar:

```bash
sudo nano /etc/systemd/system/docker-monitoring.service
```

Contenido (ajusta las rutas):
```ini
[Unit]
Description=Docker Infrastructure Monitoring
After=docker.service
Requires=docker.service

[Service]
Type=oneshot
WorkingDirectory=/ruta/completa/a/01-infrastructure-monitoring
ExecStart=/usr/bin/docker-compose up -d
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
```

Activa el servicio:
```bash
sudo systemctl enable docker-monitoring.service
sudo systemctl start docker-monitoring.service
```

Repite para cada servicio que necesites.

---

## 📖 Guía de Uso por Servicio

Cada servicio tiene su propio README detallado con:
- ✅ Configuración paso a paso
- ✅ Casos de uso prácticos
- ✅ Troubleshooting común
- ✅ Personalización avanzada

**Haz click en los enlaces de la tabla superior para acceder a cada guía.**

---

## 🛠️ Comandos Útiles

### Ver Estado de Todos los Contenedores
```bash
docker ps -a
```

### Detener un Servicio Específico
```bash
cd <carpeta-servicio>
docker-compose down
```

### Ver Logs de un Servicio
```bash
cd <carpeta-servicio>
docker-compose logs -f
```

### Limpiar Recursos No Utilizados
```bash
docker system prune -a
```

---

## 📊 Accesos Rápidos

Una vez iniciados los servicios:

| Servicio | URL | Credenciales |
|----------|-----|--------------|
| Grafana | http://localhost:3000 | admin / admin |
| Traefik Dashboard | http://localhost:8080 | - |
| Nextcloud | http://localhost:8081 | (Configurar en primer acceso) |
| DVWA | http://localhost:8082 | admin / password |
| Juice Shop | http://localhost:3001 | - |
| AdGuard Home | http://localhost:8083 | (Configurar en primer acceso) |
| n8n | http://localhost:5678 | admin / admin |

---

## ⚠️ Advertencias de Seguridad

- **CyberSec Lab**: NUNCA expongas DVWA o Juice Shop a Internet
- **Contraseñas**: Cambia las credenciales por defecto en producción
- **Firewall**: Configura reglas adecuadas si expones servicios externamente

---

*Organizado por Zarc1799 - 2026*
