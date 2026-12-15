#!/usr/bin/env bash
set -eu
LOCKDIR="/tmp/math-sprint-lean-build.lock"
while ! mkdir "$LOCKDIR" 2>/dev/null; do sleep 5; done
trap 'rmdir "$LOCKDIR" 2>/dev/null || true' EXIT
"$@"
rmdir "$LOCKDIR" 2>/dev/null || true
trap - EXIT
