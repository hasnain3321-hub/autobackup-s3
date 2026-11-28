#!/bin/bash

set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p backups logs

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_FILE="backups/autobackup-${TIMESTAMP}.tar.gz"
LOG_FILE="logs/backup.log"

echo "===== AUTOBACKUP STARTED ====="
echo "Date: $(date)"

if [ ! -d data ]; then
    echo "ERROR: Source directory not found" | tee -a "$LOG_FILE"
    exit 1
fi

tar -czf "$BACKUP_FILE" data/

sha256sum "$BACKUP_FILE" > "$BACKUP_FILE.sha256"

sha256sum -c "$BACKUP_FILE.sha256"

echo "Backup: $BACKUP_FILE"

echo "[$(date)] Backup successful: $BACKUP_FILE" | tee -a "$LOG_FILE"

echo "===== BACKUP SUCCESSFUL ====="
