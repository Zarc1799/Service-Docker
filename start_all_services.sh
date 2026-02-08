#!/bin/bash

echo "============================================"
echo "  INICIANDO TODOS LOS SERVICIOS DOCKER"
echo "============================================"
echo ""

# Obtener el directorio del script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "[1/6] Iniciando Infrastructure Monitoring..."
cd 01-infrastructure-monitoring
docker-compose up -d
cd ..

echo "[2/6] Iniciando Web Development Stack..."
cd 02-web-development-stack
docker-compose up -d
cd ..

echo "[3/6] Iniciando Personal Cloud Storage..."
cd 03-personal-cloud-storage
docker-compose up -d
cd ..

echo "[4/6] Iniciando CyberSec Lab..."
cd 04-cybersec-lab
docker-compose up -d
cd ..

echo "[5/6] Iniciando Network Defense..."
cd 05-network-defense
docker-compose up -d
cd ..

echo "[6/6] Iniciando Automation (n8n)..."
cd 06-automation-n8n
docker-compose up -d
cd ..

echo ""
echo "============================================"
echo "  TODOS LOS SERVICIOS INICIADOS"
echo "============================================"
echo ""
echo "Servicios disponibles:"
echo "- Grafana: http://localhost:3000"
echo "- Web Dev: http://proyecto.local"
echo "- Nextcloud: http://localhost:8081"
echo "- DVWA: http://localhost:8082"
echo "- Juice Shop: http://localhost:3001"
echo "- AdGuard: http://localhost:8083"
echo "- n8n: http://localhost:5678"
echo ""
