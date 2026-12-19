#!/usr/bin/env bash
# Babu Free AI — start the program (Mac / Linux)
# Locked to this computer only: 127.0.0.1, port 3001.
set -euo pipefail

cd "$(dirname "$0")/freellmapi"

if [ ! -f "server/dist/index.js" ]; then
  echo "Not set up yet. Run ./setup.sh first."
  exit 1
fi

echo "Starting Babu Free AI ..."
echo "Dashboard: http://127.0.0.1:3001"
echo "Keep this window open. Press Ctrl+C to stop."
HOST=127.0.0.1 PORT=3001 exec node server/dist/index.js
