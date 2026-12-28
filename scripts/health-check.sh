#!/usr/bin/env bash
# Portfolio diagnostic example; read-only, not the original deployed script.
set -u
status=0
printf '%s\n' '=== Monitoring service status ==='
for svc in mariadb php-fpm httpd zabbix-agent zabbix-server; do
  if systemctl is-active --quiet "$svc"; then
    printf '%-20s %s\n' "$svc" active
  else
    printf '%-20s %s\n' "$svc" 'not active or unavailable'
    status=1
  fi
done
printf '\n%s\n' '=== Zabbix server state ==='
systemctl show zabbix-server -p Result -p NRestarts || status=1
printf '\n%s\n' '=== SELinux ==='
getenforce || status=1
printf '\n%s\n' '=== Local frontend HTTP ==='
curl --head --fail --silent --show-error --max-time 10 http://127.0.0.1/zabbix/ || status=1
printf '\n%s\n' '=== Root storage and memory ==='
df -h / || status=1
free -h || status=1
exit "$status"
