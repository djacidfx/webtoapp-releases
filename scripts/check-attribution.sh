#!/usr/bin/env bash
# Rejects AI attribution in public commit metadata: co-author trailers naming an AI, AI session identifiers/links,
# "generated with" credits, and AI author/committer identities. Usage: check-attribution.sh <rev-range>   |   --message <file>
set -euo pipefail
PATTERN='(^[[:space:]]*co-authored-by:[^\n]*(claude|anthropic|openai|chatgpt|codex|copilot|gemini|cursor)|^[[:space:]]*(claude|ai)-session:|claude\.ai/(code|chat)|(generated|written|created) (with|by) \[?(claude|chatgpt|codex|copilot|gemini)|noreply@anthropic\.com)'
IDENT='^(claude|chatgpt|codex|copilot|github copilot|gemini|cursor)( [a-z0-9. ]*)?$'
bad=0
if [ "${1:-}" = "--message" ]; then
  if grep -qiE "$PATTERN" "$2"; then echo "AI attribution found in the commit message:" >&2; grep -niE "$PATTERN" "$2" | sed 's/^/  /' >&2; exit 1; fi; exit 0
fi
range="${1:?usage: check-attribution.sh <rev-range>|--message <file>}"
for c in $(git rev-list "$range"); do
  if git log -1 --format=%B "$c" | grep -qiE "$PATTERN"; then echo "AI attribution in message of $(git rev-parse --short "$c")" >&2; bad=1; fi
  for who in "$(git log -1 --format=%an "$c")" "$(git log -1 --format=%cn "$c")"; do
    if printf '%s' "$who" | grep -qiE "$IDENT"; then echo "AI identity as author/committer in $(git rev-parse --short "$c")" >&2; bad=1; fi
  done
done
if [ -n "${PR_TITLE:-}${PR_BODY:-}" ] && printf '%s\n%s' "${PR_TITLE:-}" "${PR_BODY:-}" | grep -qiE "$PATTERN"; then echo "AI attribution in the pull-request title/description (it becomes the squash-merge message)" >&2; bad=1; fi
exit $bad
