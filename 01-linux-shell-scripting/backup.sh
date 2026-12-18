
#!/bin/bash

SOURCE=$1
BACKUP_DIR="./backup"
DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p "$BACKUP_DIR"

if [ -d "$SOURCE" ]; then
    cp -r "$SOURCE" "$BACKUP_DIR/backup_$DATE"
    echo "Backup successful!"
else
    echo "Backup failed! Source directory not found."
fi

