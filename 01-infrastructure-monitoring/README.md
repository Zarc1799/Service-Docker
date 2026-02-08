# 01 - Infrastructure Monitoring

## 📊 Descripción
Sistema de monitorización profesional basado en **Prometheus** (recolección de métricas) y **Grafana** (visualización). Incluye **Node Exporter** para métricas del sistema host.

## 🎯 Casos de Uso
- Monitorizar CPU, RAM, disco y red en tiempo real
- Crear alertas personalizadas (ej: "CPU > 80% durante 5 minutos")
- Dashboards visuales para reportes

## 🔧 Configuración

### Archivos Importantes
- `docker-compose.yml`: Definición de servicios
- `config/prometheus.yml`: Configuración de scraping de métricas

### Modificar Intervalo de Recolección
Edita `config/prometheus.yml`:
```yaml
global:
  scrape_interval: 30s  # Cambiar de 15s a 30s para reducir carga
```

### Cambiar Contraseña de Grafana
Edita `docker-compose.yml`:
```yaml
environment:
  - GF_SECURITY_ADMIN_PASSWORD=TU_NUEVA_CONTRASEÑA
```

## 🚀 Uso
```bash
docker-compose up -d
```
- **Grafana**: http://localhost:3000 (admin/admin)
- **Prometheus**: http://localhost:9090

### Primer Dashboard en Grafana
1. Login en Grafana
2. Configuration → Data Sources → Add Prometheus
3. URL: `http://prometheus:9090`
4. Dashboards → Import → ID `1860` (Node Exporter Full)

## 🛠️ Troubleshooting
**Problema**: Grafana no conecta con Prometheus
- Verifica que ambos contenedores estén en la misma red: `docker network inspect 01-infrastructure-monitoring_monitoring-net`

**Problema**: No aparecen métricas
- Verifica que Node Exporter esté corriendo: `docker logs node-exporter`
