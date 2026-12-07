#!/bin/sh
# Transcripts and session configs are the only state that must survive a redeploy, so they
# live on the Fly volume. Symlinked rather than patched into every path in the code.
set -e

DATA="${KIT_DATA_DIR:-/data}"
mkdir -p "$DATA/transcripts" "$DATA/sessions"

if [ ! -L /app/transcripts ]; then
  rm -rf /app/transcripts
  ln -s "$DATA/transcripts" /app/transcripts
fi
if [ ! -L /app/sessions ]; then
  rm -rf /app/sessions
  ln -s "$DATA/sessions" /app/sessions
fi

exec python src/web.py --host 0.0.0.0 --port "${PORT:-8080}"
