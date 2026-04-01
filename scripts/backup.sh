#!/bin/bash
#
SOURCE_DIR=$1
BACKUP_DIR="backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_LOG="logs/backup.log"

#check if the "BACKUP_DIR" and "LOGS" already exist, else, create them
mkdir -p "$BACKUP_DIR"
mkdir -p logs

#checking the user's input 
 if [ -z "$SOURCE_DIR" ] || [ ! -d "$SOURCE_DIR" ]; then
	 echo "$(date): Error!!! invalid directory '$SOURCE_DIR'" >> "$BACKUP_LOG"
	 echo "Follow this guide: $0 [directory_to_backup]"
	 exit 1
 fi

# Create the backup
tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR"

if [ $? eq 0 ]; then
	echo "$(date): SUCCESS - Created $BACKUP_NAME" >> "$BACKUP_LOG"
	echo "Backup: $BACKUP_DIR/$BACKUP_NAME created successufully"
else
	echo "$(date):FAILED - Backup creation failed" >> "$BACKUP_LOG"
	exit 1
fi

#Keep only the last 5 backups (delete older ones)
cd "BACKUP_DIR" || exit
ls -t | tail -n +6 | xargm -r rm --
echo "$(date): Delete -Older backup files deleted" >> "../$BACKUP_LOG"
