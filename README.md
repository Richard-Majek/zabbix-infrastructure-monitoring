# Zabbix Infrastructure Monitoring

**Richard Majek | Self-hosted VMware infrastructure lab | December 2026**

A hands-on infrastructure engineering project that established centralized Linux monitoring, resolved installation and SELinux issues, integrated web availability checks, and implemented encrypted backup and tested recovery.

[Professional portfolio](https://richardmajek.com) · [LinkedIn](https://www.linkedin.com/in/richardmajek)

## Project at a glance

| Area | Implementation |
|---|---|
| Platform | RHEL 8.10 on VMware ESXi |
| Monitoring | Zabbix 5.4.12 server and agents |
| Web and database | Apache, PHP-FPM and MariaDB on one monitoring VM |
| Integration | NGINX HTTPS reverse proxy; Linux agent and web checks |
| Automation | Bash, systemd timer, GPG, SSH/SFTP, PowerShell and Windows Task Scheduler |
| Recovery | Separate isolated VM; verified database and application recovery exercises |

This is a documented historical lab implementation, not a fresh production installation guide. The tested legacy software versions are not recommended for new production deployments.

## Architecture

```mermaid
flowchart LR
  U["Authorized lab client"] -->|HTTPS| N["NGINX reverse proxy"]
  N -->|HTTP within lab| F["Apache and PHP-FPM"]
  subgraph VM["Monitoring VM (RHEL)"]
    F --> D[("MariaDB")]
    Z["Zabbix Server"] --> D
    Z --> A["Local agent"]
  end
  Z -->|Passive polling| P["Portfolio Linux agent"]
  Z -->|Passive polling| G["Gateway Linux agent"]
  Z -->|Web and certificate checks| N
  D --> B["Encrypted backup and checksum"]
  B -->|Restricted SFTP| W["Windows backup storage"]
  W --> R["Isolated recovery VM"]
```

The application, frontend and database share one VM; separate tiers are deferred. Administrative access was tested on the intended LAN path. Public administration access is not a portfolio requirement and is not asserted here.

## Implementation highlights

- Recovered package access using matching RHEL installation media and local repositories.
- Resolved an interrupted initial database schema import and frontend configuration issues.
- Diagnosed repeated Zabbix restarts and agent inventory failures using SELinux audit evidence; retained enforcing mode.
- Configured passive agents, resource dashboards, web availability and certificate checks.
- Implemented automated encrypted backup, checksum validation, export and count-based retention on Linux and Windows.
- Performed a manual full-application recovery exercise and, separately, an automated backup database restore test in an isolated VM.

## Recorded validation

| Test | Observed result |
|---|---|
| Consolidated monitoring dashboard | 3 hosts available at the recorded check |
| Latest backup integrity checkpoint | 3/3 verified |
| Automated backup internal checksum validation | 10/10 passed |
| Automated backup database import | 34.499 seconds; exit 0 |
| Recovered history table | 415,924 rows |
| Recovered templates / dashboards | 235 / 58 |
| Database integrity check | Exit 0 |
| Earlier full-application recovery stability | 10 minutes 14 seconds; zero restarts during observed interval |

The 34.499-second figure is **database import duration only**, not total recovery time or a recovery-time guarantee. These are point-in-time lab observations, not ongoing production SLAs.

## Explore the implementation

- [Architecture and data flows](architecture/README.md)
- [Implementation and troubleshooting](documentation/implementation.md)
- [Backup and recovery](documentation/backup-and-recovery.md)
- [Validation evidence and limitations](documentation/validation.md)
- [Sanitized configuration excerpts](configurations/README.md)
- [Read-only health-check example](scripts/README.md)
- [Screenshot publication checklist](screenshots/README.md)

## Security and scope

The private operational runbooks and live configuration files are the authoritative sources. This public-oriented case study omits live addresses, internal hostnames, credentials, keys, raw backups and unredacted logs. The sample diagnostic script is a new portfolio example, not an assertion that the exact script was previously deployed.

Deferred work includes a supported-version upgrade, three-tier separation, VMware monitoring, further host onboarding, and observation of unattended backup retention and recurring restore drills.
