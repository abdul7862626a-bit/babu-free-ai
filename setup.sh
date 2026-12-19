#!/usr/bin/env bash
# Babu Free AI — one-time setup (Mac / Linux)
# Downloads FreeLLMAPI (open source, MIT) into ./freellmapi, installs it,
# creates a private .env, and builds it. Safe to run again.
set -euo pipefail

cd "$(dirname "$0")"

echo "== Babu Free AI setup =="

# 1. Check Node.js (>= 20.18 and < 25) and git
if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: Node.js is not installed. Get the free LTS version from https://nodejs.org and run this again."
  exit 1
fi
NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
NODE_MINOR="$(node -p 'process.versions.node.split(".")[1]')"
if [ "$NODE_MAJOR" -lt 20 ] || { [ "$NODE_MAJOR" -eq 20 ] && [ "$NODE_MINOR" -lt 18 ]; } || [ "$NODE_MAJOR" -ge 25 ]; then
  echo "ERROR: Node.js $(node --version) found, but version 20.18 to 24 is needed."
  echo "Get the free LTS version from https://nodejs.org and run this again."
  exit 1
fi
echo "Node.js $(node --version) — OK"

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: Git is not installed. Get it free from https://git-scm.com and run this again."
  exit 1
fi

# 2. Download FreeLLMAPI if missing
if [ -d "freellmapi/.git" ]; then
  echo "FreeLLMAPI already downloaded — keeping it."
else
  echo "Downloading FreeLLMAPI from github.com/tashfeenahmed/freellmapi ..."
  git clone --depth 1 https://github.com/tashfeenahmed/freellmapi.git freellmapi
fi

cd freellmapi

# 3. Create .env with a generated secret key if missing (key is never printed)
if [ -f ".env" ]; then
  echo ".env already exists — keeping your settings."
else
  echo "Creating private .env with a new secret key ..."
  KEY="$(node -e "console.log(require('crypto').randomBytes(32).toString('hex'))")"
  umask 077
  printf 'ENCRYPTION_KEY=%s\nHOST=127.0.0.1\nPORT=3001\n' "$KEY" > .env
  unset KEY
  echo ".env created (secret key inside — never share this file)."
fi

# 4. Install and build
echo "Installing packages (this can take a few minutes) ..."
npm install
echo "Building ..."
npm run build

echo ""
echo "== Setup done! =="
echo "Start it with:   ./start.sh"
echo "Then open the dashboard in your browser:  http://127.0.0.1:3001"
echo "Next steps (create account, add your free keys, connect Claude Code)"
echo "are in README.md, Steps 3 and 4."
