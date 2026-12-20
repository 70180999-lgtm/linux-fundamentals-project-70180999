#!/bin/bash
# Create timestamped backup of portfolio website

SOURCE="$HOME/linux-fundamentals-project/site"
BACKUP_DIR="$HOME/backups"
DATE=$(date +%Y%m%d_%H%M%S)

if [ ! -d "$SOURCE" ]; then
    echo "Error: Website directory not found" >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR" || exit 1

tar -czf "$BACKUP_DIR/portfolio_$DATE.tar.gz" -C "$(dirname "$SOURCE")" site

if [ $? -ne 0 ]; then
    echo "Error: Backup failed" >&2
    exit 1
fi

# Keep only the latest 3 backups
ls -1t "$BACKUP_DIR"/portfolio_*.tar.gz 2>/dev/null | tail -n +4 | xargs -r rm --

echo "Backup successful: portfolio_$DATE.tar.gz"
exit 0
