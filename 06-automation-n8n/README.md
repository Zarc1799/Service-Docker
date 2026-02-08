# 06 - Automation (n8n)

## 🤖 Descripción
**n8n** es una plataforma de automatización visual (estilo Zapier/IFTTT) pero **self-hosted**. Perfecta para conectar tus bots de trading, APIs, bases de datos y servicios externos.

## 🎯 Casos de Uso
- **Trading**: Recibir alertas de TradingView → Ejecutar orden en MT5 → Notificar a Telegram
- **Scraping**: Extraer datos de webs → Guardar en Google Sheets
- **Monitorización**: Revisar APIs cada X minutos → Enviar email si hay cambios
- **Integración**: Conectar servicios sin código

## 🔧 Configuración

### Credenciales por Defecto
- **Usuario**: `admin`
- **Contraseña**: `admin`
- **URL**: http://localhost:5678

⚠️ **Cambiar en producción** editando `docker-compose.yml`:
```yaml
environment:
  - N8N_BASIC_AUTH_USER=tu_usuario
  - N8N_BASIC_AUTH_PASSWORD=contraseña_segura
```

### Configurar Zona Horaria
Edita `docker-compose.yml`:
```yaml
environment:
  - GENERIC_TIMEZONE=America/Argentina/Buenos_Aires
```

### Habilitar Webhooks Externos (Producción)
Para recibir webhooks de servicios externos (TradingView, GitHub, etc.):
```yaml
environment:
  - WEBHOOK_URL=https://tu-dominio.com/
```
Requiere un dominio público y proxy inverso (Nginx/Cloudflare Tunnel).

### Persistencia de Datos
Los workflows se guardan automáticamente en el volumen `n8n_data`. Para backup:
```bash
docker cp n8n_automation:/home/node/.n8n ./backup_n8n
```

## 🚀 Uso
```bash
docker-compose up -d
```
- **n8n**: http://localhost:5678 (admin/admin)

### Ejemplo: Bot de Telegram
1. Crea un bot en Telegram con @BotFather
2. En n8n, añade nodo "Telegram Trigger"
3. Pega el token del bot
4. Añade nodo "HTTP Request" para consultar una API
5. Añade nodo "Telegram" para responder
6. ¡Activa el workflow!

### Integraciones Populares
- **Telegram**: Notificaciones y bots
- **Google Sheets**: Almacenar datos
- **MySQL/PostgreSQL**: Consultas a bases de datos
- **HTTP Request**: Llamar a cualquier API
- **Cron**: Ejecutar tareas programadas

## 🛠️ Troubleshooting
**Problema**: "Workflow execution failed"
- Revisa los logs de cada nodo (click en el nodo → "Executions")
- Verifica que las credenciales de APIs sean correctas

**Problema**: Webhooks no funcionan desde Internet
- Necesitas exponer n8n con un dominio público
- Usa Cloudflare Tunnel o Ngrok para testing

### Recursos Útiles
- **Plantillas**: https://n8n.io/workflows
- **Documentación**: https://docs.n8n.io
