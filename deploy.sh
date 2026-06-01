#!/bin/bash

# Script de Automatización de despliegue local de Porfolio en Kubernetes
# Francisco Javier Sánchez - 2026

echo "=========================================================="
echo "🚀 Iniciando Pipeline de Despliegue Local del Porfolio..."
echo "=========================================================="

# 1. Comprobar si Minikube está corriendo
MINIKUBE_STATUS=$(minikube status --format='{{.Host}}')

if [ "$MINIKUBE_STATUS" != "Running" ]; then
    echo "⚠️ Minikube está apagado. Arrancando el clúster..."
    minikube start
else
    echo "✅ Minikube está activo y listo."
fi

# 2. Limpieza de contenedores Docker locales huérfanos
echo "🧹 Limpiando imágenes y contenedores antiguos del sistema..."
docker rm -f $(docker ps -aq --filter ancestor=porfolio-javi) 2>/dev/null || true

# 3. Compilación de la imagen inmutable
echo "📦 Compilando nueva imagen de Docker del Porfolio (sin caché)..."
docker build --no-cache -t porfolio-javi:latest .

# 4. Sincronización con el registro de Minikube
echo "🔄 Transfiriendo imagen porfolio-javi al clúster de Minikube..."
minikube image load porfolio-javi:latest

# 5. Aplicación declarativa de la infraestructura en Kubernetes
echo "☸️ Aplicando manifiestos de Kubernetes (Deployment & Service)..."
kubectl apply -f portfolio-k8s.yaml

# 6. Forzar reinicio de los Pods para que carguen la nueva imagen de inmediato
echo "🔄 Ejecutando Rollout Restart en el clúster..."
kubectl rollout restart deployment/porfolio-javi-deployment

echo "=========================================================="
echo "🎉 ¡Despliegue completado con éxito Javi!"
echo "📍 Invoca el túnel con: minikube service porfolio-javi-service --url"
echo "=========================================================="
