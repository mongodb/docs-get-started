#!/usr/bin/env bash
# Runs a command and retries it if it fails, so a brief network or package
# mirror outage doesn't fail the whole CI run.
#
# Use it only for steps that download or install something and are safe to
# run again. Don't use it for builds or tests, where a retry would hide a
# real failure.
#
# Usage: tests/retry.sh <command> [args...]
# Environment: RETRY_ATTEMPTS (default 3), RETRY_DELAY seconds (default 10)
set -u

attempts="${RETRY_ATTEMPTS:-3}"
delay="${RETRY_DELAY:-10}"
status=0

for ((attempt = 1; attempt <= attempts; attempt++)); do
  "$@" && exit 0
  status=$?
  if ((attempt < attempts)); then
    echo "Attempt $attempt of $attempts failed with exit code $status: $*" >&2
    echo "Retrying in $((delay * attempt)) seconds..." >&2
    sleep $((delay * attempt))
  fi
done

echo "Command failed after $attempts attempts: $*" >&2
exit "$status"
