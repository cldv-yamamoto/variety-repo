#!/usr/bin/env bash
set -euo pipefail

bar() { printf '%*s' "$1" '' | tr ' ' '█'; }

echo "== System Info =="
echo "Host : $(hostname)"
echo "Kernel: $(uname -sr)"
echo "Disk usage:"
df -h --output=target,pcent 2>/dev/null | tail -n +2 | head -5 | while read -r mnt pct; do
  n=${pct%\%}
  printf '%-15s %s %s\n' "$mnt" "$(bar $((n / 5)))" "$pct"
done
