# AutoBackup Troubleshooting

## Incident 01: Backup Corruption

Problem:
A test copy of a backup archive was intentionally
modified.

Detection:
SHA-256 checksum verification failed.

Resolution:
Use an intact backup and verify its checksum
before extracting the data.

Result:
Local recovery from an intact backup succeeded.

## Incident 02: IAM AccessDenied

Problem:
The IAM user attempted to list all AWS S3 buckets.

Root Cause:
The IAM policy does not grant s3:ListAllMyBuckets.

Verification:
Listing the authorized AutoBackup bucket succeeded.

Result:
Restricted access behaved as expected.
No additional permissions were required.

## Incident 03: Cloud Recovery Test

Scenario:
Recover application data from AWS S3.

Procedure:
1. Download backup archive.
2. Download SHA-256 checksum.
3. Verify backup integrity.
4. Extract into an isolated recovery directory.
5. Compare recovered data with original data.

Result:
Manual cloud recovery and data comparison passed.
Automated recovery also extracted all three files.
