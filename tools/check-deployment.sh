#!/usr/bin/env bash
set -euo pipefail

healthcheck_url="${1:-}"
max_attempts="${2:-5}"
delay_seconds="${3:-5}"

if [[ ! "$healthcheck_url" =~ ^https?:// ]]; then
  echo "Usage: $0 <http(s)://healthcheck-url> [attempts] [delay-seconds]" >&2
  exit 2
fi

if [[ ! "$max_attempts" =~ ^[1-9][0-9]*$ ]] || [[ ! "$delay_seconds" =~ ^[0-9]+$ ]]; then
  echo "Attempts must be positive and delay must be a non-negative integer." >&2
  exit 2
fi

for ((attempt = 1; attempt <= max_attempts; attempt++)); do
  status_code="$(
    curl --silent --show-error --location \
      --output /dev/null \
      --write-out '%{http_code}' \
      --connect-timeout 5 \
      --max-time 15 \
      "$healthcheck_url" || true
  )"

  if [[ "$status_code" =~ ^[23][0-9]{2}$ ]]; then
    echo "Health check passed with HTTP ${status_code} on attempt ${attempt}."
    exit 0
  fi

  echo "Health check attempt ${attempt}/${max_attempts} returned HTTP ${status_code:-000}." >&2
  if ((attempt < max_attempts)); then
    sleep "$delay_seconds"
  fi
done

echo "Deployment health check failed after ${max_attempts} attempts." >&2
exit 1
