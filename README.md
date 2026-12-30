#Automatización de Respaldos: EC2 + EBS hacia Amazon S3

Implementación de una arquitectura en AWS para gestionar almacenamiento en bloque (Amazon EBS) dentro de un servidor Linux (Amazon EC2) y automatizar respaldos hacia Amazon S3 mediante permisos temporales sin llaves estáticas.

¿Qué contiene el proyecto?

• Script de respaldo (scripts/backup_to_s3.sh): Automatización en Bash que sincroniza los datos almacenados en un volumen EBS local hacia un bucket privado en Amazon S3.
• Evidencias de implementación (docs/): Capturas de la configuración de seguridad en IAM, aprovisionamiento de almacenamiento en EC2/EBS, montaje en Linux y verificación en S3.

Problema que resuelve

En entornos en la nube, almacenar archivos únicamente dentro de un servidor conlleva el riesgo de pérdida de información si la instancia falla, además de dificultar el intercambio de datos con otros servicios. Por otro lado, conectar un servidor con el almacenamiento de objetos mediante credenciales fijas (Access Keys) expone la infraestructura a riesgos de seguridad.

Solución implementada

Se diseñó un flujo seguro y automatizado utilizando servicios de la capa gratuita de AWS:
1. Seguridad sin credenciales estáticas (AWS IAM): Se creó una política de mínimo privilegio limitada exclusivamente al bucket destino y se asignó a la instancia mediante un IAM Role, evitando guardar contraseñas o llaves en el servidor.
2. Almacenamiento en bloque (Amazon EBS): Se aprovisionó un volumen EBS adicional de 5 GiB (gp3) en la misma Zona de Disponibilidad que la instancia EC2 (t3.micro con Amazon Linux 2023), formateándolo con sistema de archivos XFS y montándolo en /mnt/datos.
3. Sincronización automatizada (Amazon S3 + Bash): Se desarrolló un script en Bash con aws s3 sync que respalda automáticamente el contenido del volumen EBS hacia el bucket privado en S3.

Herramientas y Tecnologías

• Cómputo y Almacenamiento: Amazon EC2, Amazon EBS (gp3), Amazon S3.
• Seguridad y Permisos: AWS IAM (Roles y Políticas de mínimo privilegio).
• Sistema Operativo y Automatización: Amazon Linux 2023, Bash Scripting, AWS CLI.

### 1. Política de mínimo privilegio (AWS IAM)
![1. Política de mínimo privilegio (AWS IAM)](docs/01-Politica-EC2-Backup-S3.png)

### 2. Instancia EC2 y volumen EBS adjunto
![2. Instancia EC2 y volumen EBS adjunto](docs/02-EC2-EBS-S3.png)

### 3. Montaje en Linux y ejecución de respaldo
![3. Montaje en Linux y ejecución de respaldo](docs/03-Linux-Mount-Sync.png)

### 4. Ejecución de respaldo hacia S3
![4. Ejecución de respaldo hacia S3](docs/04-Linux-Mount-Sync-2.png)

### 5. Archivo respaldado en Amazon S3
![5. Archivo respaldado en Amazon S3](docs/05-S3-Backup-Result.png)
