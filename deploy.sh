# Script de despliegue automatizado
#!/bin/bash

echo "🚀 Iniciando despliegue de VM en Azure con Terraform..."

# Verificar si Terraform está instalado
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform no está instalado. Por favor, instálalo primero."
    exit 1
fi

# Verificar si Azure CLI está instalado
if ! command -v az &> /dev/null; then
    echo "❌ Azure CLI no está instalado. Por favor, instálalo primero."
    exit 1
fi

# Verificar si el usuario está logueado en Azure
if ! az account show &> /dev/null; then
    echo "❌ No estás logueado en Azure. Ejecuta 'az login' primero."
    exit 1
fi

echo "✅ Verificaciones previas completadas"

# Inicializar Terraform
echo "📦 Inicializando Terraform..."
terraform init

if [ $? -ne 0 ]; then
    echo "❌ Error al inicializar Terraform"
    exit 1
fi

# Crear plan de Terraform
echo "📋 Creando plan de despliegue..."
terraform plan -out=tfplan

if [ $? -ne 0 ]; then
    echo "❌ Error al crear el plan de Terraform"
    exit 1
fi

# Aplicar configuración
echo "🔧 Aplicando configuración..."
terraform apply tfplan

if [ $? -ne 0 ]; then
    echo "❌ Error al aplicar la configuración"
    exit 1
fi

# Mostrar información de conexión
echo ""
echo "🎉 ¡Despliegue completado exitosamente!"
echo ""


echo ""
echo "🌐 Puedes acceder al servidor web en: http://$(terraform output -raw public_ip_address)"
echo ""
echo "⚠️  IMPORTANTE: Guarda esta información de acceso en un lugar seguro"
