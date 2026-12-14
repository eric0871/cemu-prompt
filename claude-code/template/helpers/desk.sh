#!/usr/bin/env bash
# Clean-start launcher for desk editors.
#
# Runs one desk editor as a headless `claude -p` process on Sonnet that loads only this
# repo's project settings: not your user-level CLAUDE.md, memory or global instructions.
# In the original magazine this cut each editor's starting context from ~108k to ~33k tokens.
#
# Usage:  helpers/desk.sh <desk> <date> <prompt-file> [new|resume]
#   desk    one of: longform story ideas craft news tech community
#   resume  continue the same editor's last session (writing after pitching, re-pitches,
#           revisions), so it still has the original article in context
# Output: the last line is JSON {ok, desk, session_id, cost_usd, result}. On ok=false the
#         managing editor dispatches that editor as a Sonnet subagent instead.
set -uo pipefail
# Desk editors read untrusted web pages and may run curl and python3, so they never inherit
# deploy credentials: a prompt injection in an article could send them anywhere. Desks only
# need fetch/search keys. List any other secret they must not see in DESK_STRIP_VARS.
for v in SITE_PASSWORD VERCEL_TOKEN ${DESK_STRIP_VARS:-}; do unset "$v"; done
DESK="$1"; D="$2"; PROMPT_FILE="$3"; MODE="${4:-new}"
ROOT="${CONTENT_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
WORK="${TMPDIR:-/tmp}/desks/$D-$DESK"; mkdir -p "$WORK"
SID_FILE="$WORK/session_id"

PROMPT="The content repo is at $ROOT. Use absolute paths for every read and write.
Start by reading the \"Everyone\" section of $ROOT/.claude/commands/desk-handbook.md, then your own section.
$(cat "$PROMPT_FILE")"

ARGS=(-p "$PROMPT" --model sonnet --setting-sources project --add-dir "$ROOT"
      --allowedTools "Read,Grep,Glob,Write,Edit,WebSearch,WebFetch,Bash(curl:*),Bash(python3:*)"
      --output-format json)
if [ "$MODE" = resume ] && [ -s "$SID_FILE" ]; then ARGS+=(--resume "$(cat "$SID_FILE")"); fi

cd "$WORK" && timeout 2400 claude "${ARGS[@]}" > "$WORK/last.json" 2> "$WORK/last.err"

python3 - "$WORK/last.json" "$SID_FILE" "$DESK" <<'PY'
import json, sys
out, sidf, desk = sys.argv[1:4]
try:
    d = json.load(open(out))
    if d.get("session_id"):
        open(sidf, "w").write(d["session_id"])
    print(json.dumps(dict(ok=not d.get("is_error"), desk=desk, session_id=d.get("session_id"),
                          cost_usd=round(d.get("total_cost_usd") or 0, 2), result=d.get("result", ""))))
except Exception as e:
    print(json.dumps(dict(ok=False, desk=desk, error=str(e))))
PY
