#!/usr/bin/env bash
# log_cleanup.sh - compress, delete and trim old logs safely.
# Usage: log_cleanup.sh [--dry-run]

set -euo pipefail

# ---- Settings (can be overridden with env vars) ----
LOG_DIRS="${LOG_DIRS:-/var/log}"          # folders we are allowed to touch
COMPRESS_AFTER_DAYS="${COMPRESS_AFTER_DAYS:-3}"
DELETE_AFTER_DAYS="${DELETE_AFTER_DAYS:-14}"
MAX_SIZE_MB="${MAX_SIZE_MB:-500}"
REPORT_LOG="${REPORT_LOG:-/var/log/log_cleanup.log}"
DRY_RUN=false

# ---- Parse arguments ----
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    -h|--help) echo "Usage: $0 [--dry-run]"; exit 0 ;;
    *) echo "Unknown option: $arg"; exit 1 ;;
  esac
done

# ---- Helpers ----
log() {
  local msg
  msg="$(date '+%Y-%m-%d %H:%M:%S') $*"
  echo "$msg"
  if [[ "$DRY_RUN" == false ]]; then
    echo "$msg" >> "$REPORT_LOG"
  fi
}

run() {
  # Runs a command, or just prints it in dry-run mode
  if [[ "$DRY_RUN" == true ]]; then
    log "[DRY-RUN] $*"
  else
    log "$*"
    "$@"
  fi
}

# ---- Safety check ----
# TODO: refuse to run if a LOG_DIRS entry is empty, "/" or does not exist
for dir in $LOG_DIRS; do
  if [[ -z "$dir" || "$dir" == "/" || ! -d "$dir" ]]; then
    echo "ERROR: unsafe or missing log dir: '$dir'" >&2
    exit 1
  fi
done

# ---- Step A: compress logs older than COMPRESS_AFTER_DAYS ----
compress_old_logs() {
  local dir="$1"
  find "$dir" -type f -name "*.log" -mtime +"$COMPRESS_AFTER_DAYS" -print0 |
    while IFS= read -r -d '' file; do
      run gzip "$file"
    done
}

# ---- Step B: delete .gz logs older than DELETE_AFTER_DAYS ----
delete_old_archives() {
  local dir="$1"
  find "$dir" -type f -name "*.gz" -mtime +"$DELETE_AFTER_DAYS" -print0 |
    while IFS= read -r -d '' file; do
      run rm -f "$file"
    done
}

# ---- Step C: empty active logs bigger than MAX_SIZE_MB ----
truncate_big_logs() {
  local dir="$1"
  # TODO: find *.log bigger than ${MAX_SIZE_MB}M, then: run truncate -s 0 "$file"
  # Why truncate and not rm? The app still has the file open.
  :
}

# ---- Main ----
log "Starting log cleanup (dry_run=$DRY_RUN)"
before=$(df -h / | awk 'NR==2 {print $5}')

for dir in $LOG_DIRS; do
  compress_old_logs "$dir"
  delete_old_archives "$dir"
  truncate_big_logs "$dir"
done

after=$(df -h / | awk 'NR==2 {print $5}')
log "Done. Disk usage before: $before, after: $after"
