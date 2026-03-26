#!/usr/bin/env bash
# Pre-flight check: ensure working directory is clean before making changes.
# Exit code 0 = clean, 1 = dirty.

set -euo pipefail

if ! git rev-parse --is-inside-work-tree &>/dev/null; then
  echo "ERROR: Not inside a git repository."
  exit 1
fi

STATUS=$(git status --porcelain)

if [ -n "$STATUS" ]; then
  echo "ERROR: Working directory is not clean. Uncommitted changes:"
  echo "$STATUS"
  echo ""
  echo "Commit or stash changes before proceeding."
  exit 1
fi

echo "OK: Working directory is clean."
exit 0
