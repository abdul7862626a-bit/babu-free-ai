#!/usr/bin/env bash
# Babu Free AI — install all skills direct into Claude Code.
# Copies skills/*.md to ~/.claude/skills/<name>/SKILL.md
# Safe to run again. No downloads.
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -d "skills" ]; then
  echo "ERROR: skills folder not found. Run this from inside the babu-free-ai folder."
  exit 1
fi

CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
mkdir -p "$CLAUDE_SKILLS_DIR"

count=0
for f in skills/*.md; do
  [ -e "$f" ] || continue
  name="$(basename "$f" .md)"
  mkdir -p "$CLAUDE_SKILLS_DIR/$name"
  cp "$f" "$CLAUDE_SKILLS_DIR/$name/SKILL.md"
  echo "Installed skill: $name"
  count=$((count + 1))
done

if [ "$count" -eq 0 ]; then
  echo "ERROR: no skill files found in skills/"
  exit 1
fi

echo ""
echo "Done! $count skills are now inside Claude Code (listed above)."
cat <<'EOF'

Restart Claude Code so it sees the new skills.

------------------------------------------------------------
Connect Claude Code to your free-token router (Step 4):
First start the router in another terminal:  ./start.sh
Then run:

  export ANTHROPIC_BASE_URL="http://localhost:3001"
  export ANTHROPIC_AUTH_TOKEN="<your unified key from the dashboard>"
  export CLAUDE_CODE_AUTO_MODE_SERVER="0"
  claude

Your unified key is on the Keys page at http://127.0.0.1:3001
Honest note: free tokens come from your own free keys, inside each
company's free limits. That is a lot of free help — but not unlimited.
------------------------------------------------------------
EOF
