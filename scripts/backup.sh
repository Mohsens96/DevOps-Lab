#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: bash backup.sh SOURCE_DIRECTORY BACKUP_DIRECTORY" >&2
  exit 2
fi
source_dir=$(realpath -- "$1")
[[ -d "$source_dir" ]] || { echo "Source must be a directory" >&2; exit 2; }
backup_dir=$(realpath -m -- "$2")
if [[ "$source_dir" == / || "$backup_dir" == "$source_dir" || "$backup_dir" == "$source_dir/"* ]]; then
  echo "Choose a non-root source and a destination outside the source directory." >&2
  exit 2
fi
mkdir -p -- "$backup_dir"
umask 077
archive=$(mktemp --suffix=.tar.gz "$backup_dir/backup-$(date -u +%Y%m%dT%H%M%SZ)-XXXXXX")
tar -czf "$archive" -C "$(dirname -- "$source_dir")" -- "$(basename -- "$source_dir")"
tar -tzf "$archive" >/dev/null
sha256sum -- "$archive"
printf 'Backup created: %s\n' "$archive"
