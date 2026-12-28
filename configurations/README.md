# Sanitized configuration excerpts

These are documented settings or illustrative excerpts, not complete copies of live files. They are provided for discussion and must not be deployed without review.

## Agent configuration concept

```ini
# Illustrative placeholder address and host name
Server=192.0.2.20
Hostname=example-linux-host
```

The actual deployment used passive Linux monitoring for the selected template. The example address is reserved for documentation. A passive agent accepts queries from the authorized monitoring server; an active agent sends data to the configured server.

## Recorded systemd schedule

```ini
[Timer]
OnCalendar=*-*-01/2 02:00:00
Persistent=true
```

This is a schedule excerpt, not a deployable unit. The corresponding one-shot backup service ran after MariaDB and used separate post-backup export and retention stages. The exact live scripts and full unit files were not available for publication.

## Repository handling

The lab used read-only RHEL installation media as a local package source, with package signature checking enabled. Installation media is not a substitute for a maintained security-update channel.

## Private files intentionally omitted

- Full Zabbix server and frontend configurations
- Database credentials and dumps
- SSH private or authorized key contents; GPG keys
- Raw firewall/SELinux policies and logs
- Internal endpoint details and account names
