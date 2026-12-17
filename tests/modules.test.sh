#!/bin/sh
# Checks for module skills and their references. Run: sh tests/modules.test.sh
ROOT=$(cd "$(dirname "$0")/.." && pwd)
RF="$ROOT/references/report-format.md"
PASS=0; FAIL=0
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }
skill() { # name
  f="$ROOT/skills/$1/SKILL.md"
  [ -f "$f" ] && ok "skill $1 exists" || { ko "skill $1 exists" missing; return; }
  grep -q "^name: $1\$" "$f" && ok "skill $1 frontmatter name" || ko "skill $1 frontmatter name" missing
  grep -q '^description: ' "$f" && ok "skill $1 description" || ko "skill $1 description" missing
}
heads() { # file heading...
  f="$ROOT/$1"; shift
  for h in "$@"; do grep -q "^$h\$" "$f" 2>/dev/null && ok "$(basename "$f"): $h" || ko "$(basename "$f"): $h" missing; done
}
ids() { # file prefix min
  n=$(grep -c -E "^\| $2-[A-Z0-9.-]+ \|" "$ROOT/$1" 2>/dev/null || true)
  [ "${n:-0}" -ge "$3" ] && ok "$1 has >= $3 $2 checks ($n)" || ko "$1 checks" "found ${n:-0}"
}

# shared module report rules
heads references/report-format.md '## Module reports' '## Module score'
for k in 'module:' 'score:' 'top_fixes:'; do grep -q -- "$k" "$RF" && ok "module key $k" || ko "module key $k" missing; done
grep -q '\.hardtruth/reports/' "$RF" && ok module_report_path || ko module_report_path missing

# growth
skill growth
heads references/growth.md '## Marketability' '## Marketing reality' '## Starter Story match' '## Channel research' '## Verdict'
ids references/growth.md G 10
grep -q -i 'ask first\|asks first\|ask before' "$ROOT/skills/growth/SKILL.md" 2>/dev/null && ok growth_asks_before_web || ko growth_asks_before_web missing
grep -q -i 'never post' "$ROOT/references/growth.md" 2>/dev/null && ok growth_never_posts || ko growth_never_posts missing

# weekly and interview
skill weekly
grep -q 'weekly.csv' "$ROOT/skills/weekly/SKILL.md" 2>/dev/null && ok weekly_csv || ko weekly_csv missing
[ -f "$ROOT/templates/weekly.csv" ] && head -1 "$ROOT/templates/weekly.csv" | grep -q '^date,users,mrr_usd,trial_to_paid,posts,user_talks$' && ok weekly_header || ko weekly_header missing
skill interview
grep -q '\.hardtruth/interviews/' "$ROOT/skills/interview/SKILL.md" 2>/dev/null && ok interview_path || ko interview_path missing
grep -q -i 'past behavior\|past behaviour\|last time' "$ROOT/skills/interview/SKILL.md" 2>/dev/null && ok interview_past_behavior || ko interview_past_behavior missing

# benchmarks, resources, templates
B="$ROOT/references/benchmarks.md"
heads references/benchmarks.md '## Mobile subscription funnel' '## Prices' '## Renewal and retention' '## Revenue milestones' '## Web SaaS' '## How to read these'
grep -q 'revenuecat.com/state-of-subscription-apps' "$B" 2>/dev/null && ok benchmarks_cite_rc || ko benchmarks_cite_rc missing
n=$(sed -n '/^## How to read these/,$!p' "$B" 2>/dev/null | grep -c -i 'unverified' || true); [ "$n" = 0 ] && ok benchmarks_no_unverified_rows || ko benchmarks_no_unverified_rows "found $n"
grep -q -i '^Read on: 20' "$B" 2>/dev/null && ok benchmarks_read_date || ko benchmarks_read_date missing
for f in resources/README.md templates/launch-checklist.md templates/product-hunt-checklist.md; do
  [ -f "$ROOT/$f" ] && ok "file $f" || ko "file $f" missing
done
for u in developer.apple.com/app-store/review/guidelines developer.apple.com/design/human-interface-guidelines play.google.com/about/developer-content-policy swiftjectivec.com youtube.com/@starterstory; do
  grep -q "$u" "$ROOT/resources/README.md" 2>/dev/null && ok "resource link $u" || ko "resource link $u" missing
done

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
