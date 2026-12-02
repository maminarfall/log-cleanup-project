#!/usr/bin/env bash
# Creates fake log files with old dates so you can test the cleanup script.
# Usage: ./tests/make_fake_logs.sh /tmp/fake-logs

set -euo pipefail
DIR="${1:-/tmp/fake-logs}"
mkdir -p "$DIR"

echo "new log" > "$DIR/app-today.log"                       # should be left alone
echo "old log" > "$DIR/app-5days.log"                       # should be gzipped
touch -d "5 days ago" "$DIR/app-5days.log"
echo "very old" | gzip > "$DIR/app-20days.log.gz"          # should be deleted
touch -d "20 days ago" "$DIR/app-20days.log.gz"
truncate -s 600M "$DIR/huge-active.log"                     # should be emptied

echo "Fake logs created in $DIR:"
ls -lh "$DIR"
