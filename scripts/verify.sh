#!/bin/bash

set -euo pipefail

cd "$(dirname "$0")/.."

BACKUP="${1:-}"

if [[ ! "$BACKUP" =~ ^backups/autobackup-[0-9-]+\.tar\.gz$ ]]; then
    echo "Usage: $0 backups/BACKUP_FILENAME"
    exit 1
fi

if [[ ! -f "$BACKUP" || ! -f "$BACKUP.sha256" ]]; then
    echo "ERROR: Backup or checksum file missing"
    exit 1
fi

sha256sum -c "$BACKUP.sha256"

echo "SUCCESS: BACKUP INTEGRITY VERIFIED"
