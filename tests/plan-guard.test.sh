#!/bin/sh
# Tests for hooks/plan-guard.sh. Run: sh tests/plan-guard.test.sh
ROOT=$(cd "$(dirname "$0")/.." && pwd)
HOOK="$ROOT/hooks/plan-guard.sh"
FIX="$ROOT/tests/fixtures"
PASS=0; FAIL=0

new_project() { # $1 = dir name; prints path
  base=$(mktemp -d)
  mkdir -p "$base/$1" "$base/tmp"
  printf '%s\n' "$base/$1"
}
add_audit() { mkdir -p "$1/.hardtruth/audits"; printf -- '---\nphase: 3\n---\n' > "$1/.hardtruth/audits/2026-01-01.md"; }
run_hook() { # $1 = project dir, $2 = fixture, $3 = "env" or "cwd"
  input=$(sed "s|CWD_PLACEHOLDER|$1|" "$FIX/$2")
  if [ "$3" = cwd ]; then
    printf '%s' "$input" | env -u CLAUDE_PROJECT_DIR XDG_CACHE_HOME="$1/../tmp" CLAUDE_PLUGIN_ROOT="/plug root" sh "$HOOK"
  else
    printf '%s' "$input" | CLAUDE_PROJECT_DIR="$1" XDG_CACHE_HOME="$1/../tmp" CLAUDE_PLUGIN_ROOT="/plug root" sh "$HOOK"
  fi
}
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }
expect_silent() { [ -z "$2" ] && ok "$1" || ko "$1" "expected no output, got: $2"; }
expect_deny() {
  case "$2" in
    *'"permissionDecision":"deny"'*'/plug root/skills/check/SKILL.md'*) ok "$1" ;;
    *) ko "$1" "expected deny with plugin root path, got: $2" ;;
  esac
}

p=$(new_project app); out=$(run_hook "$p" plan-unchecked.json env); expect_silent no_audit_dir_is_silent "$out"
p=$(new_project app); mkdir -p "$p/.hardtruth/audits"; out=$(run_hook "$p" plan-unchecked.json env); expect_silent empty_audit_dir_is_silent "$out"
p=$(new_project app); add_audit "$p"; out=$(run_hook "$p" plan-unchecked.json env); expect_deny unchecked_plan_is_denied "$out"
p=$(new_project app); add_audit "$p"; out=$(run_hook "$p" plan-checked.json env); expect_silent checked_plan_is_silent "$out"
p=$(new_project app); add_audit "$p"; out=$(run_hook "$p" plan-skipped.json env); expect_silent skipped_plan_is_silent "$out"
p=$(new_project app); add_audit "$p"; out=$(run_hook "$p" plan-mentions-marker.json env); expect_deny marker_mid_line_is_not_a_check "$out"
p=$(new_project app); add_audit "$p"; printf 'plan_guard=off\n' > "$p/.hardtruth/config"; out=$(run_hook "$p" plan-unchecked.json env); expect_silent guard_off_is_silent "$out"
p=$(new_project "my app"); add_audit "$p"; out=$(run_hook "$p" plan-unchecked.json env); expect_deny project_dir_with_spaces "$out"
p=$(new_project app); add_audit "$p"; out=$(run_hook "$p" plan-unchecked.json cwd); expect_deny cwd_fallback "$out"
p=$(new_project app); add_audit "$p"; out=$(run_hook "$p" plan-unchecked.json env)
lines=$(printf '%s\n' "$out" | wc -l | tr -d ' ')
case "$out" in '{"hookSpecificOutput"'*) first=yes ;; *) first=no ;; esac
[ "$lines" = 1 ] && [ "$first" = yes ] && ok deny_output_is_one_line_json || ko deny_output_is_one_line_json "lines=$lines first=$first"

if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$out" | python3 -c 'import json,sys; json.load(sys.stdin)' 2>/dev/null && ok deny_output_is_valid_json || ko deny_output_is_valid_json "not valid JSON"
fi

# --- PostToolUse mode: plan file writes ---
run_post() { # $1 = project dir, $2 = plan file path
  sed -e "s|CWD_PLACEHOLDER|$1|" -e "s|PLANFILE_PLACEHOLDER|$2|" "$FIX/post-write-plan.json" | CLAUDE_PROJECT_DIR="$1" XDG_CACHE_HOME="$1/../tmp" CLAUDE_PLUGIN_ROOT="/plug root" sh "$HOOK" post
}
expect_context() {
  case "$2" in
    *'"hookEventName":"PostToolUse"'*'"additionalContext"'*'/plug root/skills/check/SKILL.md'*) ok "$1" ;;
    *) ko "$1" "expected PostToolUse additionalContext, got: $2" ;;
  esac
}
plans_home=$(mktemp -d)/.claude/plans; mkdir -p "$plans_home"
p=$(new_project app); add_audit "$p"; printf '# Plan\n1. Do it.\n' > "$plans_home/a.md"; out=$(run_post "$p" "$plans_home/a.md"); expect_context post_plan_write_gets_context "$out"
p=$(new_project app); add_audit "$p"; printf '# Plan\n\n## hardtruth check\nPhase 3.\n' > "$plans_home/b.md"; out=$(run_post "$p" "$plans_home/b.md"); expect_silent post_checked_plan_file_is_silent "$out"
p=$(new_project app); add_audit "$p"; printf 'x\n' > "$p/notes.md"; out=$(run_post "$p" "$p/notes.md"); expect_silent post_non_plan_file_is_silent "$out"
p=$(new_project app); printf '# Plan\n' > "$plans_home/c.md"; out=$(run_post "$p" "$plans_home/c.md"); expect_silent post_no_audit_is_silent "$out"
p=$(new_project app); add_audit "$p"; printf 'plan_guard=off\n' > "$p/.hardtruth/config"; printf '# Plan\n' > "$plans_home/d.md"; out=$(run_post "$p" "$plans_home/d.md"); expect_silent post_guard_off_is_silent "$out"
p=$(new_project app); add_audit "$p"; printf '# Plan\n' > "$plans_home/e.md"; out=$(run_post "$p" "$plans_home/e.md")
if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$out" | python3 -c 'import json,sys; json.load(sys.stdin)' 2>/dev/null && ok post_output_is_valid_json || ko post_output_is_valid_json "not valid JSON: $out"
fi

# --- review fixes ---
run_raw() { # $1 = project dir, $2 = raw JSON
  printf '%s' "$2" | CLAUDE_PROJECT_DIR="$1" XDG_CACHE_HOME="$1/../tmp" CLAUDE_PLUGIN_ROOT="/plug root" sh "$HOOK"
}
p=$(new_project app); add_audit "$p"; out=$(run_raw "$p" '{"session_id":"s9","hook_event_name":"PreToolUse","tool_name":"ExitPlanMode","tool_input":{}}'); expect_silent empty_tool_input_is_silent "$out"
p=$(new_project app); add_audit "$p"; pf="$p/../plan.md"; printf '# Plan\n\n## hardtruth check\nPhase 3.\n' > "$pf"
out=$(run_raw "$p" "{\"session_id\":\"s9\",\"tool_name\":\"ExitPlanMode\",\"tool_input\":{\"plan\":\"# Plan\",\"filePath\":\"$pf\"}}"); expect_silent plan_file_with_marker_passes "$out"
p=$(new_project app); add_audit "$p"; out1=$(run_hook "$p" plan-unchecked.json env); out2=$(run_hook "$p" plan-unchecked.json env)
expect_deny first_call_denied "$out1"; expect_silent second_call_same_plan_passes "$out2"
p=$(new_project app); mkdir -p "$p/.hardtruth/audits"; printf 'just notes\n' > "$p/.hardtruth/audits/notes.md"; out=$(run_hook "$p" plan-unchecked.json env); expect_silent audit_without_phase_is_silent "$out"

# --- stamp dir safety ---
p=$(new_project app); add_audit "$p"; target=$(mktemp -d); rm -rf "$p/../tmp"; mkdir -p "$p/../tmp"; ln -s "$target" "$p/../tmp/hardtruth-guard"
out=$(run_hook "$p" plan-unchecked.json env)
expect_silent symlinked_stamp_dir_is_silent "$out"
[ -z "$(ls -A "$target")" ] && ok no_write_through_symlink || ko no_write_through_symlink "file written in symlink target"

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
