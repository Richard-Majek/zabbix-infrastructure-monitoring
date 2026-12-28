# Diagnostic script

`health-check.sh` is a newly prepared, read-only diagnostic example based on commands from the lab runbooks. It does not install packages, restart services, change configuration or access database credentials.

Example use on an authorized monitoring VM:

```bash
bash scripts/health-check.sh
```

Review output privately; it may contain platform-specific operational details. The example was syntax-checked when this repository package was prepared, but it was not executed against the live monitoring server. Existing backup, export, retention and Windows transfer scripts remain private until their actual sources can be reviewed and sanitized.
