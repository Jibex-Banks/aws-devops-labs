## Lab 2: Permissions, Diagnostics & Healthcheck Script (WSL2)

### Layout & Baseline Permissions
- `app/config/app.env` (`600`) — restricted env file (ignored in Git; use `app.env.example` as template)
- `app/logs/app.log` (`644`) — append-only lab output log (logs ignored in Git)
- `app/bin/healthcheck.sh` (`755`) — executable host check script

### Break & Fix Log
- **Test:** Ran `chmod 000 app/config/app.env` and confirmed `Permission denied` under non-root user `jibex`.
- **Audit:** Verified no world-writable files with `find ~/labs/week2 -type f -perm -0002`.
- **Recovery:** Restored `chmod 600 app/config/app.env` and verified readability.

### Diagnostics & Script
- Inspected memory, load, root disk usage, and listening sockets via `ps`, `free -h`, `df -hT /`, and `ss -tulpn`.
- Built `healthcheck.sh` with `set -euo pipefail` and a `trap ... ERR` handler to log failures with line numbers and exit codes instead of failing silently.
