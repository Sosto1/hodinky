#!/bin/sh
# Sestaví content.json z priklady.txt a nahraje na GitHub (telefon si to do ~5 s stáhne).
set -e
cd "$(dirname "$0")"
node tools/build.js
git add -A
git commit -q -m "${1:-Nové příklady}" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01DLRpZW2Lq1LAWZw5Ewy8NZ"
git -c push.negotiate=true push -q origin main 2>&1 | grep -v -i negotiat || true
[ "$(git ls-remote origin main | cut -f1)" = "$(git rev-parse HEAD)" ] && echo "NAHRÁNO $(git rev-parse --short HEAD)" || { echo "PUSH SELHAL"; exit 1; }
