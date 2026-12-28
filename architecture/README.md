# Architecture and data flow

## Logical roles

| Component | Purpose |
|---|---|
| Monitoring VM | Runs Zabbix Server, agent, Apache/PHP-FPM and MariaDB |
| Portfolio Linux host | Supplies system metrics via a passive Zabbix agent |
| Gateway Linux host | Supplies agent metrics and serves application availability checks |
| NGINX | Terminates HTTPS for authorized lab clients and proxies to the frontend over internal HTTP |
| Windows workstation | Retrieves verified encrypted exports through restricted SFTP |
| Isolated recovery VM | Tests restoration without intentionally contacting live monitored systems |

```mermaid
flowchart TD
  C["Authorized client"] -->|HTTPS| P["NGINX"]
  P -->|Internal HTTP| F["Apache / PHP-FPM"]
  F --> DB[("MariaDB")]
  S["Zabbix Server"] --> DB
  S -->|Agent polling| H1["Monitoring host agent"]
  S -->|Agent polling| H2["Portfolio host agent"]
  S -->|Agent polling| H3["Gateway host agent"]
  S -->|Availability and certificate checks| P
```

## Backup architecture

```mermaid
flowchart LR
  T["systemd timer"] --> B["Backup script"]
  B --> D["Database dump and configuration archive"]
  D --> E["GPG encryption and SHA-256"]
  E --> X["Restricted export and Linux retention"]
  X -->|SFTP pull| W["Windows scheduled task"]
  W --> V["Checksum validation and local retention"]
  V --> R["Isolated restore exercise"]
```

The server stores only the encryption public key; recovery private-key custody is separate. No live address, administrative hostname, account name or key is included here.

## Design boundary

The monitoring stack was standalone, not three-tier. Reverse proxy TLS is not end-to-end application TLS. Public DNS registration and internet reachability are different: LAN HTTPS was validated, public administration access was not verified in the closure record.
