#!/usr/bin/env bash
set -euo pipefail

DISK_WARN="${DISK_WARN:-80}"
MEM_WARN="${MEM_WARN:-80}"
CPU_WARN="${CPU_WARN:-80}"
HEALTH_URL="${HEALTH_URL:-http://127.0.0.1/health}"
LOG_FILE="${MONITOR_LOG:-/home/roominesh/devops-endterm/logs/monitor.log}"

for threshold in "$DISK_WARN" "$MEM_WARN" "$CPU_WARN"; do
  if [[ ! "$threshold" =~ ^([0-9]|[1-9][0-9]|100)$ ]]; then
    printf 'Invalid threshold: %s (must be an integer from 0 to 100)\n' "$threshold" >&2
    exit 3
  fi
done

mkdir -p "$(dirname "$LOG_FILE")"
status=0
timestamp() { date --iso-8601=seconds; }
record() {
  printf '%s [%s] %s\n' "$(timestamp)" "$1" "$2" | tee -a "$LOG_FILE"
}

disk_usage="$(df -P / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')"
if (( disk_usage >= DISK_WARN )); then
  record WARNING "disk usage ${disk_usage}% >= ${DISK_WARN}%"
  status=1
else
  record OK "disk usage ${disk_usage}%"
fi

read -r mem_total mem_available < <(awk '/^MemTotal:/ {t=$2} /^MemAvailable:/ {a=$2} END {print t, a}' /proc/meminfo)
mem_usage="$(( (mem_total - mem_available) * 100 / mem_total ))"
if (( mem_usage >= MEM_WARN)); then
  record WARNING "memory usage ${mem_usage}% >= ${MEM_WARN}%"
  status=1
else
  record OK "memory usage ${mem_usage}%"
fi

read -r _ user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat
cpu1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))
sleep 1
read -r _ user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat
cpu2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))
cpu_usage=$(( (cpu2 - idle2 - (cpu1 - idle1)) * 100 / (cpu2 - cpu1) ))
if (( cpu_usage >= CPU_WARN)); then
  record WARNING "CPU usage ${cpu_usage}% >= ${CPU_WARN}%"
  status=1
else
  record OK "CPU usage ${cpu_usage}%"
fi

if curl --fail --silent --show-error --max-time 5 "$HEALTH_URL" >/dev/null; then
  record OK "application health $HEALTH_URL"
else
  record ERROR "application unavailable $HEALTH_URL"
  status=2
fi

exit "$status"
