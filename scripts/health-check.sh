#!/usr/bin/env bash
# Prints host health; exits 1 if root disk usage is above the threshold.
set -euo pipefail
THRESHOLD="${1:-80}"
usage=$(df --output=pcent / | tail -1 | tr -dc '0-9')
load=$(cut -d' ' -f1 /proc/loadavg)
mem=$(free -m | awk '/Mem:/{print $7}')
echo "$(date -Is) host=$(hostname) disk=${usage}% load=${load} mem_avail=${mem}MB"
if (( usage > THRESHOLD )); then
  echo "ALERT: disk above ${THRESHOLD}%" >&2
  exit 1
fi
