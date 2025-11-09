#!/bin/bash

# Detectar o diretório do script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🏗️  Construindo imagens Docker customizadas para Web Solutions..."

# Construir imagem do Nginx
echo "📦 Construindo imagem do Nginx..."
docker build -t websolutions-nginx:1.0 "$SCRIPT_DIR/websolutions/nginx"

if [ $? -ne 0 ]; then
    echo "❌ Erro ao construir imagem do Nginx!"
    exit 1
fi

# Construir imagem do Apache
echo "📦 Construindo imagem do Apache..."
docker build -t websolutions-apache:1.0 "$SCRIPT_DIR/websolutions/apache"

if [ $? -ne 0 ]; then
    echo "❌ Erro ao construir imagem do Apache!"
    exit 1
fi

echo "✅ Imagens construídas com sucesso!"
echo ""
echo "📋 Imagens disponíveis:"
docker images | grep websolutions

echo ""
echo "🚀 Para iniciar os serviços:"
echo "   Docker Compose: cd $SCRIPT_DIR/websolutions && docker-compose up -d"
echo "   Kubernetes: kubectl apply -f $SCRIPT_DIR/websolutions/K8s/"