#!/bin/bash
BACKUP_DIR="/opt/lampp/htdocs/db_backups"
mkdir -p $BACKUP_DIR

# No password
# /opt/lampp/bin/mysqldump -u root --password=  agro > $BACKUP_DIR/agro_$(date +"%m_%d_%Y_%H_%M").dmp

/opt/lampp/bin/mysqldump -u root -p'clearex@p@ss8aiy9m18' agro > $BACKUP_DIR/agro_$(date +"%m_%d_%Y_%H_%M").dmp
/opt/lampp/bin/mysqldump -u root -p'clearex@p@ss8aiy9m18' ayluafarms > $BACKUP_DIR/ayluafarms_$(date +"%m_%d_%Y_%H_%M").dmp
/opt/lampp/bin/mysqldump -u root -p'clearex@p@ss8aiy9m18' cayl > $BACKUP_DIR/cayl_$(date +"%m_%d_%Y_%H_%M").dmp
/opt/lampp/bin/mysqldump -u root -p'clearex@p@ss8aiy9m18' ceis > $BACKUP_DIR/ceis_$(date +"%m_%d_%Y_%H_%M").dmp

# Delete older then 7 days backups
find $BACKUP_DIR -type f -name "*.dmp" -mtime +7 -exec rm {} \;