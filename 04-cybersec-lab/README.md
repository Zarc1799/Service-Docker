# 04 - CyberSec Lab

## 🛡️ Descripción
Laboratorio de hacking ético con dos aplicaciones **intencionalmente vulnerables**: **DVWA** (Damn Vulnerable Web App) y **OWASP Juice Shop**.

⚠️ **ADVERTENCIA**: Estas aplicaciones son EXTREMADAMENTE inseguras. **NUNCA** las expongas a Internet.

## 🎯 Casos de Uso
- Practicar técnicas de pentesting (SQL Injection, XSS, CSRF, etc.)
- Prepararse para certificaciones (CEH, OSCP)
- Aprender seguridad web de forma legal y controlada

## 🔧 Configuración

### DVWA - Niveles de Seguridad
1. Accede a http://localhost:8082
2. Login: `admin` / `password`
3. Click en "DVWA Security" → Selecciona nivel:
   - **Low**: Muy fácil de explotar
   - **Medium**: Requiere bypass de filtros básicos
   - **High**: Desafío avanzado
   - **Impossible**: Código seguro (para comparar)

### Juice Shop - Desafíos
Accede a http://localhost:3001 y busca el "Score Board" (pista: intenta acceder a rutas ocultas).

### Cambiar Puertos
Edita `docker-compose.yml`:
```yaml
dvwa:
  ports:
    - "9001:80"  # Cambiar de 8082 a 9001
```

## 🚀 Uso
```bash
docker-compose up -d
```
- **DVWA**: http://localhost:8082 (admin/password)
- **Juice Shop**: http://localhost:3001

### Herramientas Recomendadas para Atacar
- **Burp Suite** (proxy de interceptación)
- **SQLMap** (automatización de SQL Injection)
- **Nikto** (escáner de vulnerabilidades web)

### Ejemplo: SQL Injection en DVWA
1. Ve a "SQL Injection" en DVWA (nivel Low)
2. Prueba: `1' OR '1'='1`
3. Observa cómo se bypassea la autenticación

## 🛠️ Troubleshooting
**Problema**: DVWA muestra "Database Error"
- Ejecuta: `docker exec dvwa_lab /bin/bash -c "cd /var/www/html && php /var/www/html/setup.php"`

**Problema**: Juice Shop muy lento
- Asigna más RAM al contenedor en `docker-compose.yml`:
```yaml
deploy:
  resources:
    limits:
      memory: 1G
```
