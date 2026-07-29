#!/bin/bash

# Script básico para realizar un backup de una base de datos MySQL

DATABASE="company_management"
BACKUP_DIR="./backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Crear directorio de backups si no existe

mkdir -p $BACKUP_DIR

# Crear backup

mysqldump -u root -p $DATABASE > $BACKUP_DIR/${DATABASE}_${DATE}.sql

# Validar resultado

if [ $? -eq 0 ]
then
    echo "Backup completed successfully"
    echo "File created: $BACKUP_DIR/${DATABASE}_${DATE}.sql"
else
    echo "Backup failed"
fi
