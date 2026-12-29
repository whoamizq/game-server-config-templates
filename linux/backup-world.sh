#!/usr/bin/env bash
# Zero-lag world backup script for Linux game servers (cron-ready)
# Uses lowest CPU (nice 19) and idle disk I/O (ionice -c3) so live gameplay never stutters.
# Guide: https://servercfghub.com/guides/linux-systemd-auto-restart-backup-script-game-servers

set -euo pipefail

WORLD_DIR="${1:-/opt/gameserver/world}"
BACKUP_DIR="${2:-/opt/backups/gameserver}"
RETENTION_DAYS="${3:-7}"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
ARCHIVE="$BACKUP_DIR/world_${TIMESTAMP}.tar.gz"

mkdir -p "$BACKUP_DIR"

nice -n 19 ionice -c3 tar -czf "$ARCHIVE" \
  -C "$(dirname "$WORLD_DIR")" "$(basename "$WORLD_DIR")"

find "$BACKUP_DIR" -type f -name "world_*.tar.gz" -mtime +"$RETENTION_DAYS" -delete

# Optional off-site mirror (e.g. Cloudflare R2 10 GB free tier via rclone):
# rclone copy "$ARCHIVE" r2:my-gameserver-backups/

echo "[$(date -Is)] Backup created: $ARCHIVE"
