# AutoBackup - AWS S3 Backup & Disaster Recovery

## Project Overview

AutoBackup is a Bash-based cloud backup and
recovery automation project using AWS S3.

It compresses application data, generates SHA-256
checksums, verifies integrity, uploads encrypted
backups to AWS S3, and supports automated recovery.

## Technologies

- Linux / Ubuntu WSL2
- Bash Scripting
- AWS S3
- AWS IAM
- AWS CLI
- SHA-256
- AES-256 Encryption
- Git and GitHub

## Architecture

Application Data
    -> Bash Backup Automation
    -> Compression
    -> SHA-256 Verification
    -> AWS IAM Authentication
    -> Private AWS S3
    -> Cloud Recovery
    -> Integrity Verification

## Features

- Automated compressed backups
- Timestamp-based backup naming
- Private cloud storage
- Server-side encryption
- Restricted IAM permissions
- Automated cloud recovery
- Backup and recovery logs
- Corruption detection
- Isolated recovery directories

## Project Structure

    autobackup-s3/
    |-- scripts/
    |   |-- backup.sh
    |   |-- cloud-backup.sh
    |   |-- restore.sh
    |   |-- verify.sh
    |-- docs/
    |   |-- troubleshooting.md
    |-- .gitignore
    |-- README.md

## Prerequisites

- Linux or Ubuntu WSL2
- AWS CLI configured
- Private AWS S3 bucket
- Restricted IAM permissions

## Usage

Create a local data directory with demo files.

Configure your own AWS resources:

    export BACKUP_BUCKET="your-bucket-name"
    export BACKUP_PROFILE="your-aws-profile"

Local backup:

    ./scripts/backup.sh

Automated cloud backup:

    ./scripts/cloud-backup.sh

Cloud recovery:

    ./scripts/restore.sh BACKUP_FILENAME

Local integrity verification:

    ./scripts/verify.sh BACKUP_PATH

## Testing Results

- Local backup: PASSED
- Corruption detection: PASSED
- Cloud upload: PASSED
- Cloud download: PASSED
- SHA-256 verification: PASSED
- AES-256 encryption: VERIFIED
- IAM restricted access: PASSED
- Manual cloud data comparison: PASSED
- Automated cloud recovery: PASSED

## Security

- All four S3 public access block settings enabled
- Server-side AES-256 encryption
- Scoped IAM bucket and object permissions
- Credentials excluded from Git
- Recovery does not overwrite original data

## Limitations

This is an educational DevOps lab.
Scheduled backups, retention policies, immutable
backups and production disaster recovery are
outside the current project scope.

## Author

Syed Muhammad Hasnain Abbas Naqvi
DevOps and Cloud Engineering Trainee
