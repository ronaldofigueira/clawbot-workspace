#!/bin/bash
# Clawbot - Daily Backup Script

WORKSPACE="/root/.openclaw/workspace"
LOG_PREFIX="[$(date '+%Y-%m-%d %H:%M:%S')]"

cd "$WORKSPACE" || { echo "$LOG_PREFIX ERROR: workspace not found"; exit 1; }

# Add all files
git add -A

# Check if there's anything to commit
if git diff --cached --quiet; then
  echo "$LOG_PREFIX Nothing to commit, workspace is up to date."
  exit 0
fi

# Commit with date
git commit -m "backup: $(date '+%Y-%m-%d %H:%M') UTC"

# Push
if git push origin master; then
  echo "$LOG_PREFIX Backup successful!"
else
  echo "$LOG_PREFIX ERROR: Push failed."
  exit 1
fi
