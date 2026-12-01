#!/usr/bin/env bash
set -euo pipefail
url=${1:-http://127.0.0.1:8080/}
if curl --fail --silent --show-error --max-time 10 --output /dev/null "$url"; then
  printf 'OK: %s\n' "$url"
else
  printf 'FAIL: %s\n' "$url" >&2
  exit 1
fi
