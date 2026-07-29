#!/bin/bash

# Script para validar el estado del servicio MySQL
# y revisar recursos básicos del servidor


echo "=============================="
echo " MySQL Health Check"
echo "=============================="


# Verificar servicio MySQL

echo ""
echo "Checking MySQL service..."

systemctl is-active --quiet mysql


if [ $? -eq 0 ]
then
    echo "MySQL service: RUNNING"
else
    echo "MySQL service: DOWN"
fi



# Verificar puerto MySQL

echo ""
echo "Checking MySQL port..."

ss -tulnp | grep 3306


# Revisar espacio disponible

echo ""
echo "Disk usage:"

df -h /



# Revisar memoria disponible

echo ""
echo "Memory usage:"

free -m


echo ""
echo "Health check completed"
