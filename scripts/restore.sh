#!/bin/bash

set -euo pipefail
umask 077

cd "$(dirname "$0")/.."

BUCKET_NAME="${BACKUP_BUCKET:-autobackup-devops-1795870063}"
PROFILE="${BACKUP_PROFILE:-autobackup}"

mkdir -p restore logs

exec > >(tee -a logs/restore.log) 2>&1

echo "===== AUTOBACKUP | CLOUD RECOVERY ====="

BASE="${1:-}"

if [[ ! "$BASE" =~ ^autobackup-[0-9-]+\.tar\.gz$ ]]; then
    echo "ERROR: Provide a valid backup filename"
    exit 1
fi

RECOVERY_DIR=$(mktemp -d restore/cloud-XXXXXX)

mkdir -p "$RECOVERY_DIR/backups"

echo "[1/4] Downloading backup"

aws s3 cp "s3://$BUCKET_NAME/backups/$BASE" \
"$RECOVERY_DIR/backups/$BASE" \
--profile "$PROFILE" --only-show-errors

aws s3 cp "s3://$BUCKET_NAME/backups/$BASE.sha256" \
"$RECOVERY_DIR/backups/$BASE.sha256" \
--profile "$PROFILE" --only-show-errors

echo "[2/4] Verifying integrity"

(
cd "$RECOVERY_DIR"
sha256sum -c "backups/$BASE.sha256"

echo "[3/4] Extracting backup"

tar -xzf "backups/$BASE"
)

echo "[4/4] Recovery verification"

find "$RECOVERY_DIR/data" -type f

echo "Recovered location: $RECOVERY_DIR/data"
echo "===== CLOUD RECOVERY SUCCESSFUL ====="
