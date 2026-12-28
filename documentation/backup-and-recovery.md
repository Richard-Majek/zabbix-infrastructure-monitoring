# Backup automation and recovery

## Implemented workflow

The automated workflow used Bash and systemd to collect database and configuration backups, compress files, encrypt with GPG, validate SHA-256 checksums and publish an export. A scheduled PowerShell/SFTP workflow retrieved and verified encrypted exports on Windows.

| Control | Recorded design |
|---|---|
| Database access | Dedicated least-privilege local backup account; local socket authentication |
| Backup content | Compressed database dump, configuration archive and eight inventory/diagnostic files |
| Encryption | Public-key encryption; recovery private key held separately |
| Integrity | Ten internal hashes plus external encrypted-archive checksum |
| Linux schedule | Persistent systemd calendar timer at 02:00 server-local time on odd calendar dates |
| Linux retention | 3 recent, 2 weekly, 1 monthly, 3 export copies |
| Windows retention | Keep 3 verified copies |
| Transfer | Dedicated SSH key and strict host-key checking; read-only SFTP session restriction |

The odd-date schedule is not exactly every 48 hours across month boundaries. The SFTP restriction was not a chroot jail; review file access separately. The Windows task used an interactive account, so unattended operation requires the appropriate session and connectivity. Retention was configured; deletion beyond the limits was not observed.

## Recovery exercises

### Earlier manual full-application recovery

- Created a manual encrypted database and configuration backup.
- Restored into a separate recovery VM using matching package versions.
- Corrected isolation after an initial non-isolated startup and retested.
- Confirmed the recovered application and dashboard, five active services, no restarts during an observed 10-minute-14-second interval, and original server health at the recorded check.
- Shut down the recovery VM after the exercise.

The earlier 24-second database import is not the full application recovery duration. The record does not prove zero network activity before isolation was corrected.

### Later automated backup database restore

1. Decrypted the verified archive on the recovery workstation using separately held key material.
2. Verified all 10 internal SHA-256 entries.
3. Copied the compressed SQL dump to a separate isolated recovery VM and verified its hash and gzip integrity.
4. Imported into a separate recovery database while monitoring application services remained masked.
5. Checked schema metadata, recovered row counts and database integrity.

| Result | Observation |
|---|---|
| Import duration | 34.499 seconds |
| Import exit code | 0 |
| History rows | 415,924 |
| Templates | 235 |
| Dashboards | 58 |
| Database integrity check | Exit 0 |

This later test was database-only. It does not establish a full-stack recovery time. The actual SQL dump, GPG material, full configuration archives, database grants and exact live scripts are not included.

## Operational lessons

- Backups are not proof of recoverability: test restorations separately.
- Separate key custody from the monitoring VM.
- Verify checksum before trusting a copy; use temporary staging before publishing.
- Enforce isolation before starting a restored monitoring application.
- Document retention limits and distinguish configured behavior from observed deletion.
- Keep future automated full-stack recovery and real scheduled-run observations separate from completed tests.
