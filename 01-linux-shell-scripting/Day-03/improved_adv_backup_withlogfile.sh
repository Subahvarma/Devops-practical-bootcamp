
#!/bin/bash

# Advanced Backup Script

LOG_FILE="$HOME/backup.log"

log_message() {
    echo "$(date '+%F %T') - $1" | tee -a "$LOG_FILE"
}

if [ $# -ne 2 ]; then
    echo "Usage: $0 SOURCE DESTINATION"
    exit 1
fi

SOURCE="$1"
DESTINATION="$2"

if [ ! -d "$SOURCE" ]; then
    log_message "ERROR: Source directory does not exist"
    exit 2
fi

if [ ! -r "$SOURCE" ]; then
    log_message "ERROR: Source directory is not readable"
    exit 3
fi

if [ ! -d "$DESTINATION" ] || [ ! -w "$DESTINATION" ]; then
    log_message "ERROR: Destination must exist and be writable"
    exit 4
fi

BACKUP_FILE="$DESTINATION/backup_$(date '+%Y%m%d_%H%M%S').tar.gz"

if tar -czf "$BACKUP_FILE" -C "$SOURCE" .; then
    log_message "Backup successful: $BACKUP_FILE"
    exit 0
else
    log_message "ERROR: Backup failed"
    rm -f -- "$BACKUP_FILE"
    exit 5
fi

