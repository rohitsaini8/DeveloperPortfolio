
#!/bin/bash
# Author: Rohit

# Check whether folder path is provided
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide a folder path."
    echo "Usage: ./ShellScripts/backup.sh <folder_path>"
    exit 1
fi

SOURCE_DIR="$1"

# Check whether the folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate date and time
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then

    echo "Backup created successfully!"
    echo "Backup File: $BACKUP_FILE"

    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup Size: $SIZE"

    echo "$(date): Backup successful - $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup failed."
    echo "$(date): Backup failed - $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
