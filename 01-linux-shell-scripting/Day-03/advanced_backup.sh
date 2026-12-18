
#!/bin/bash

SOURCE="$1"
DESTINATION="$2"
LOG_FILE="$HOME/backup.log"

# Validate arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source> <destination>"
    exit 1
fi

# Check source directory
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist." | tee -a "$LOG_FILE"
    exit 2
fi

# Create destination directory
if ! mkdir -p "$DESTINATION"; then
    echo "ERROR: Cannot create destination." | tee -a "$LOG_FILE"
    exit 3
fi

# Create timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

BACKUP_FILE="$DESTINATION/backup_$TIMESTAMP.tar.gz"

# Create backup
if tar -czf "$BACKUP_FILE" -C "$SOURCE" .; then
    echo "SUCCESS: Backup created at $BACKUP_FILE" | tee -a "$LOG_FILE"
    exit 0
else
    echo "ERROR: Backup failed." | tee -a "$LOG_FILE"
    rm -f "$BACKUP_FILE"
    exit 4
fi

