#!/bin/bash

set -euo pipefail
umask 077

cd "$(dirname "$0")/.."

BUCKET_NAME="${BACKUP_BUCKET:-autobackup-devops-1795870063}"
PROFILE="${BACKUP_PROFILE:-autobackup}"

mkdir -p backups logs

LOG_FILE="logs/cloud-backup.log"

exec > >(tee -a "$LOG_FILE") 2>&1

echo "===== AUTOBACKUP | CLOUD AUTOMATION ====="
echo "Date: $(date)"

if [ ! -d data ]; then
    echo "ERROR: Source directory not found"
    exit 1
fi

TIMESTAMP=$(date +%Y%m%d-%H%M%S-%N)
BACKUP_FILE="backups/autobackup-${TIMESTAMP}.tar.gz"

echo "[1/5] Creating compressed backup"

tar -czf "$BACKUP_FILE" data/

echo "[2/5] Generating SHA-256 checksum"

sha256sum "$BACKUP_FILE" > "$BACKUP_FILE.sha256"

echo "[3/5] Verifying backup integrity"

sha256sum -c "$BACKUP_FILE.sha256"

echo "[4/5] Uploading backup to AWS S3"

aws s3 cp "$BACKUP_FILE" \
"s3://$BUCKET_NAME/backups/$(basename "$BACKUP_FILE")" \
--profile "$PROFILE" --only-show-errors

aws s3 cp "$BACKUP_FILE.sha256" \
"s3://$BUCKET_NAME/backups/$(basename "$BACKUP_FILE.sha256")" \
--profile "$PROFILE" --only-show-errors

echo "[5/5] Verifying cloud objects"

aws s3api head-object \
--bucket "$BUCKET_NAME" \
--key "backups/$(basename "$BACKUP_FILE")" \
--profile "$PROFILE" \
--query '{Size:ContentLength,Encryption:ServerSideEncryption}'

aws s3api head-object \
--bucket "$BUCKET_NAME" \
--key "backups/$(basename "$BACKUP_FILE.sha256")" \
--profile "$PROFILE" \
--query '{Size:ContentLength,Encryption:ServerSideEncryption}'

echo "Backup: $(basename "$BACKUP_FILE")"
echo "===== AUTOMATED CLOUD BACKUP SUCCESSFUL ====="
