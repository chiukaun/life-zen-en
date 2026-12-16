#!/bin/bash
# Every morning at 9, have the assistant write three questions into today's schedule file, then show a notification.
# Called by launchd: morning-questions.sh <full path to the claude command>
set -euo pipefail
CLAUDE_BIN="${1:-claude}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO"

"$CLAUDE_BIN" -p "This is the 9 AM scheduled run. Read .claude/skills/get-to-know/SKILL.md and follow \"When the 9 AM job wakes you up\" under \"Questions at 9 AM (optional)\": pick three questions and write them into today's schedule file. Do only that. When you're done, reply with one line: \"Questions are ready.\"" \
  --permission-mode acceptEdits \
  --allowedTools "Read,Glob,Grep,Edit,Write"

osascript -e 'display notification "Three quick questions to get to know you today. Answer whenever you check in with your assistant." with title "Assistant"' || true
