#!/usr/bin/env bash
set -euo pipefail

URL="${HEALTH_URL:-http://127.0.0.1/health}"
TIMEOUT="${HEALTH_TIMEOUT:-5}"

timestamp() { date --iso-8601=seconds; }

if ! response="$(curl --fail --silent --show-error --max-time "$TIMEOUT" "$URL")"; then
  printf '%s [ERROR] health request failed: %s\n' "$(timestamp)" "$URL" >&2
  exit 2
fi

if [[ "$response" == *'"status":"healthy"'* || "$response" == *'"status": "healthy"'* ]]; then
  printf '%s [OK] %s -> %s\n' "$(timestamp)" "$URL" "$response"
  exit 0
fi

printf '%s [WARNING] unexpected response: %s\n' "$(timestamp)" "$response" >&2
exit 1
