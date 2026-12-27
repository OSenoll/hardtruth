#!/bin/sh
# Content checks for references/. Run: sh tests/content.test.sh
ROOT=$(cd "$(dirname "$0")/.." && pwd)
PB="$ROOT/references/playbook.md"
PASS=0; FAIL=0
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }
count() { grep -c -E "$1" "$2" 2>/dev/null || true; }

[ -f "$PB" ] || { echo "FAIL playbook_exists"; echo "0 passed, 1 failed"; exit 1; }

n=$(count '^### Rule [0-9]+:' "$PB"); [ "$n" = 12 ] && ok twelve_rules || ko twelve_rules "found $n"
n=$(count '^### Phase [0-9]+:' "$PB"); [ "$n" = 9 ] && ok nine_phases || ko nine_phases "found $n"
n=$(count '^\*\*Gate:\*\*' "$PB"); [ "$n" = 9 ] && ok nine_gates || ko nine_gates "found $n"
for h in '## Rules' '## Phases' '## Channels' '## Onboarding and paywall checklist' "## Where founders disagree" '## Stories' "## Don'ts"; do
  grep -q "^$h\$" "$PB" && ok "heading: $h" || ko "heading: $h" missing
done
n=$(sed -n '/^## Stories$/,/^## /p' "$PB" | grep -c 'https://www.youtube.com/watch?v=' || true)
[ "$n" = 30 ] && ok thirty_story_links || ko thirty_story_links "found $n"
# Private words come from outside the repo: HARDTRUTH_PRIVATE_WORDS="word1|word2"
if [ -n "${HARDTRUTH_PRIVATE_WORDS:-}" ]; then
  n=$(grep -c -i -E "$HARDTRUTH_PRIVATE_WORDS" "$PB" || true); [ "$n" = 0 ] && ok no_private_names || ko no_private_names "found $n"
fi
n=$(LC_ALL=C grep -c -E $'\xc3[\xa7\xb6\xbc\x87\x96\x9c]|\xc4[\x9f\x9e\xb1\xb0]|\xc5[\x9f\x9e]' "$PB" || true); [ "$n" = 0 ] && ok no_turkish_chars || ko no_turkish_chars "found $n lines"
head -n 10 "$PB" | grep -q "founders' own claims" && ok claims_note_on_top || ko claims_note_on_top missing
w=$(wc -w < "$PB" | tr -d ' '); [ "$w" -ge 4000 ] && [ "$w" -le 7000 ] && ok "word_count ($w)" || ko word_count "$w words"

# --- evidence.md and report-format.md ---
EV="$ROOT/references/evidence.md"; RF="$ROOT/references/report-format.md"
[ -f "$EV" ] && ok evidence_exists || ko evidence_exists missing
[ -f "$RF" ] && ok report_format_exists || ko report_format_exists missing
for item in 'Build start' 'First marketing sign' 'Platform' 'Paywall' 'Analytics' 'Onboarding' 'Review prompt' 'Recent focus'; do
  grep -q "^| $item" "$EV" 2>/dev/null && ok "evidence row: $item" || ko "evidence row: $item" missing
done
grep -q -i 'do not count' "$EV" 2>/dev/null && ok evidence_internal_docs_do_not_count || ko evidence_internal_docs_do_not_count missing
grep -q 'unknown (no git history)' "$EV" 2>/dev/null && ok evidence_no_git_rule || ko evidence_no_git_rule missing
for key in 'date:' 'phase:' 'gate_before_passed:' 'primary_channel:' 'metrics:' 'users' 'mrr_usd' 'trial_to_paid' 'next_actions:'; do
  grep -q -- "$key" "$RF" 2>/dev/null && ok "front matter key: $key" || ko "front matter key: $key" missing
done
for sec in 'Since last audit' 'Phase' 'Doing right' 'Doing wrong' 'Channel fit' 'Onboarding and paywall check' 'Next 14 days' 'Kill or keep'; do
  grep -q "^## $sec" "$RF" 2>/dev/null && ok "report section: $sec" || ko "report section: $sec" missing
done
for tag in '\[repo\]' '\[founder\]' '\[unknown\]' '\[simulated\]'; do
  grep -q "$tag" "$RF" 2>/dev/null && ok "source tag $tag" || ko "source tag $tag" missing
done
grep -q "Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story." "$RF" 2>/dev/null && ok report_footer || ko report_footer missing
if [ -n "${HARDTRUTH_PRIVATE_WORDS:-}" ]; then
  n=$(grep -r -c -i -E "$HARDTRUTH_PRIVATE_WORDS" "$ROOT" --exclude-dir=.git --exclude-dir=.superpowers --exclude-dir=dist 2>/dev/null | grep -v ':0$' | wc -l | tr -d ' ')
  [ "$n" = 0 ] && ok no_private_words_in_repo || ko no_private_words_in_repo "$n files"
fi

# --- review fixes ---
grep '^| First marketing sign' "$EV" | grep -q 'unknown (no git history)' && ok marketing_row_has_no_git_rule || ko marketing_row_has_no_git_rule missing
grep '^| Recent focus' "$EV" | grep -q 'unknown (no git history)' && ok recent_row_has_no_git_rule || ko recent_row_has_no_git_rule missing
grep -q '^## Newest audit' "$RF" && ok report_format_defines_newest || ko report_format_defines_newest missing
for sk in check progress; do
  grep -q 'Newest audit' "$ROOT/skills/$sk/SKILL.md" && ok "$sk uses newest rule" || ko "$sk uses newest rule" missing
  grep -q -E 'without .?date.? and .?phase|no .?date.? or .?phase|lacks .?date.? or .?phase' "$ROOT/skills/$sk/SKILL.md" && ok "$sk skips audits without date/phase" || ko "$sk skips audits without date/phase" missing
done

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
