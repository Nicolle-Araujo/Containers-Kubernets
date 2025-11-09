#!/bin/bash

echo "🏗️  Construindo imagens Docker customizadas para Web Solutions..."

# Construir imagem do Nginx
echo "📦 Construindo imagem do Nginx..."
docker build -t websolutions-nginx:1.0 ./websolutions/nginx

# Construir imagem do Apache
echo "📦 Construindo imagem do Apache..."
docker build -t websolutions-apache:1.0 ./websolutions/apache

echo "✅ Imagens construídas com sucesso!"
echo ""
echo "📋 Imagens disponíveis:"
docker images | grep websolutions

echo ""
echo "🚀 Para iniciar os serviços:"
echo "   Docker Compose: cd websolutions && docker-compose up -d"
echo "   Kubernetes: kubectl apply -f websolutions/K8s/"
