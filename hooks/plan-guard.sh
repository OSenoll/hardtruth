#!/bin/sh
# hardtruth plan guard.
#
#   plan-guard.sh post  PostToolUse on Write|Edit. When Claude writes a plan
#                       file (under .claude/plans/), ask it to add the
#                       "## hardtruth check" section before it shows the plan.
#   plan-guard.sh       PreToolUse on ExitPlanMode (safety net). Deny at most
#                       once per session and plan file, and only when the plan
#                       text is visible and has no "## hardtruth check" section.
#
# Silent (no output, exit 0) when the project has no audit, the guard is off,
# or the plan was already checked.

mode="${1:-pre}"
input=$(cat)

json_field() { # $1 = key; first string value for that key in $input
  printf '%s' "$input" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n 1
}

project="${CLAUDE_PROJECT_DIR:-}"
[ -n "$project" ] || project=$(json_field cwd)
[ -n "$project" ] || exit 0

# An audit counts only when its front matter has a phase line.
found=no
for f in "$project/.hardtruth/audits"/*.md; do
  [ -f "$f" ] && grep -q '^phase:' "$f" && found=yes && break
done
[ "$found" = yes ] || exit 0

config="$project/.hardtruth/config"
if [ -f "$config" ] && grep -q '^[[:space:]]*plan_guard[[:space:]]*=[[:space:]]*off' "$config"; then
  exit 0
fi

root="${CLAUDE_PLUGIN_ROOT:-}"
how="Use the hardtruth:check skill (or read $root/skills/check/SKILL.md, where \${CLAUDE_PLUGIN_ROOT} is $root) and follow it. If the plan does not change what users get or how they find the product (bug fix, refactor, tooling), add only the line \\\"## hardtruth check: skipped (not product direction)\\\"."

if [ "$mode" = post ]; then
  file=$(json_field file_path)
  case "$file" in
    */.claude/plans/*) ;;
    *) exit 0 ;;
  esac
  [ -f "$file" ] || exit 0
  grep -q '^## hardtruth check' "$file" && exit 0
  context="hardtruth: you just wrote a plan file ($file). Before you present the plan, check it against the founder's phase and add a \\\"## hardtruth check\\\" section to the end of that file. $how"
  printf '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"%s"}}\n' "$context"
  exit 0
fi

# pre mode (safety net). Never block when we cannot see the plan.
plan_file=$(json_field filePath)
case "$input" in
  *'"plan"'*) ;;
  *) exit 0 ;;
esac
# The plan text is a JSON string: a heading at a line start follows "\n" or
# the opening quote of the plan value. The plan file on disk counts too.
if printf '%s' "$input" | grep -q -e '\\n## hardtruth check' -e '"plan"[[:space:]]*:[[:space:]]*"## hardtruth check'; then
  exit 0
fi
if [ -n "$plan_file" ] && [ -f "$plan_file" ] && grep -q '^## hardtruth check' "$plan_file"; then
  exit 0
fi
# Deny at most once per session and plan file, so the user is never stuck.
session=$(json_field session_id)
key=$(printf '%s|%s' "$session" "$plan_file" | cksum | cut -d ' ' -f 1)
# Stamps live in a private per-user folder. If it is not safe (a symlink, or
# owned by someone else), stay silent rather than block.
stamps="${XDG_CACHE_HOME:-$HOME/.cache}/hardtruth-guard"
umask 077
mkdir -p "$stamps" 2>/dev/null || exit 0
if [ -L "$stamps" ] || [ ! -d "$stamps" ] || [ ! -O "$stamps" ]; then
  exit 0
fi
[ -e "$stamps/$key" ] && exit 0
( set -C; : > "$stamps/$key" ) 2>/dev/null || exit 0
reason="hardtruth: before you show this plan, check it against the founder's phase. Add a \\\"## hardtruth check\\\" section to the end of the plan file, then call ExitPlanMode again. $how"
printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"%s"}}\n' "$reason"
