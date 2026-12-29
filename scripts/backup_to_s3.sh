#!/bin/bash
# Script de respaldo automatizado desde volumen EBS hacia Amazon S3
# Requiere un IAM Role con permisos s3:PutObject y s3:ListBucket asignado a la instancia EC2

set -e

ORIGEN="/mnt/datos/"
BUCKET="practica-ec2-ebs-backup-innove"
DESTINO="s3://${BUCKET}/respaldos/"

if ! mountpoint -q /mnt/datos; then
    echo "Error: El volumen EBS no esta montado en /mnt/datos."
    exit 1
fi

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Iniciando sincronizacion de EBS ($ORIGEN) hacia S3 ($DESTINO)..."
aws s3 sync "$ORIGEN" "$DESTINO"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Respaldo completado exitosamente."
