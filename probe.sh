#!/usr/bin/env sh
set -eu

if [ "$#" -lt 1 ]; then
  echo "Usage: ./probe.sh <url> [url...]"
  exit 1
fi

for target in "$@"; do
  curl -sS -o /dev/null -w "%{http_code} %{time_total}s %s\n" "$target" "$target" || echo "ERR $target"
done
