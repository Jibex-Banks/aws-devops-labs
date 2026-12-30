#!/usr/bin/env bash
set -euo pipefail

on_err() {
  local exit_code=$?
  echo "[ERROR] healthcheck failed at line ${BASH_LINENO[0]} (exit=${exit_code})" >&2
}
trap on_err ERR

TIMESTAMP="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
HOST="$(hostname)"
LOAD="$(awk '{print $1, $2, $3}' /proc/loadavg)"
DISK_ROOT="$(df -h / | awk 'NR==2 {print $5 " used (" $3 "/" $2 ")"}')"
MEM_AVAIL="$(free -h | awk '/^Mem:/ {print $7 " available"}')"

echo "[$TIMESTAMP] host=$HOST load=\"$LOAD\" disk_root=\"$DISK_ROOT\" mem_avail=\"$MEM_AVAIL\""
