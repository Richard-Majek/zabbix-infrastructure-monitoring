# Implementation and troubleshooting

## Objective

Establish working monitoring, validate Linux agent data, provide a centralized dashboard and integrate authorized HTTPS access while retaining host security controls.

## Implementation record

1. Deployed the lab monitoring VM on VMware ESXi using RHEL 8.10. The original package-access problem was addressed by attaching matching installation media, mounting it read-only and enabling local BaseOS/AppStream repositories with signature checking.
2. Installed the recorded Zabbix server, SQL scripts, agent, web frontend and compatible Apache/PHP/MariaDB packages. These versions are historical and not a recommended production baseline.
3. Repaired an interrupted first-time schema import only after confirming it was incomplete and preserving a backup. Successful schema initialization and frontend service access were verified.
4. Corrected ownership and SELinux context for the frontend configuration and resolved the HTTP access issue. Credential-bearing configuration files remain private.
5. Onboarded the portfolio server and later gateway into centralized monitoring. Used passive monitoring for the selected template to avoid duplicate network graph definitions.
6. Built resource dashboards covering availability, problems and severity, CPU, memory, disk, network traffic, uptime and server health. Used recent item data to verify metrics, not historical graphs alone.
7. Investigated unsupported items individually, disabling only unused or incompatible host-level items. Remaining VMware checks were deferred to future onboarding.
8. Integrated authorized LAN HTTPS access through NGINX, web availability checks and certificate-expiry monitoring.

## Selected troubleshooting cases

| Symptom | Investigation and resolution | Lesson |
|---|---|---|
| RHEL package access unavailable | Checked virtual DVD/media, mount status and local repositories | Diagnose package source before changing the application |
| Schema import retry reported existing objects | Identified incomplete initial schema, backed it up and repaired the new installation | Never reinitialize a functioning monitoring database |
| Frontend configuration could not be written | Corrected ownership, SELinux context and syntax; validated HTTP access | Protect credentials and verify frontend separately |
| Server repeatedly restarted | Compared service status, application logs and SELinux AVCs; applied narrowly reviewed lab policy | Keep SELinux enforcing; do not disable security controls to hide errors |
| Software inventory item unsupported | Tested actual agent execution, identified a confined-domain denial and applied a reviewed lab-specific policy | Test the affected service context, not only root |
| Duplicate template/network graph | Retained the chosen passive Linux template | Configure active/passive collection intentionally |
| HTTPS/name-resolution mismatch | Compared public DNS, local resolution, certificate-validating HTTP checks and LAN connectivity | DNS registration alone does not establish public access |

## Read-only operational checks

Run only on a system you administer. Review output privately before sharing.

```bash
systemctl is-active mariadb php-fpm httpd zabbix-agent zabbix-server
systemctl show zabbix-server -p Result -p MainPID -p NRestarts
getenforce
curl -I http://127.0.0.1/zabbix/
df -h /
free -h
```

For agent verification, replace the example address with an authorized lab endpoint. Use the monitoring server as the test origin.

```bash
zabbix_get -s 192.0.2.10 -k agent.ping
zabbix_get -s 192.0.2.10 -k system.uptime
```

The address above is a documentation-only example, not a live endpoint. The custom SELinux policy source, raw logs and credential-bearing configuration are intentionally excluded. Review any policy changes against current audit evidence and vendor guidance.
