# Script para destruir recursos
#!/bin/bash

echo "🗑️  Destruyendo recursos de Azure..."

# Mostrar recursos que se van a eliminar
echo "📋 Recursos que se eliminarán:"
terraform plan -destroy

echo ""
read -p "¿Estás seguro de que quieres eliminar todos los recursos? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    echo "🔥 Eliminando recursos..."
    terraform destroy -auto-approve
    
    if [ $? -eq 0 ]; then
        echo "✅ Recursos eliminados exitosamente"
        echo "💰 Ya no se generarán costos por estos recursos"
    else
        echo "❌ Error al eliminar recursos"
        exit 1
    fi
else
    echo "❌ Operación cancelada"
fi
