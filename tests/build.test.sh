#!/bin/sh
# Tests for scripts/build-skill-zip.sh. Run: sh tests/build.test.sh
ROOT=$(cd "$(dirname "$0")/.." && pwd)
PASS=0; FAIL=0
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }

rm -rf "$ROOT/dist"
sh "$ROOT/scripts/build-skill-zip.sh" >/dev/null 2>&1 && ok script_runs || ko script_runs "non-zero exit"
ZIP="$ROOT/dist/hardtruth-skill.zip"
[ -f "$ZIP" ] && ok zip_exists || ko zip_exists missing
list=$(unzip -Z1 "$ZIP" 2>/dev/null)
for f in hardtruth/SKILL.md hardtruth/references/playbook.md hardtruth/references/offer.md hardtruth/references/evidence.md hardtruth/references/report-format.md hardtruth/references/growth.md hardtruth/references/store-review.md hardtruth/references/ios-quality.md hardtruth/references/benchmarks.md; do
  printf '%s\n' "$list" | grep -qx "$f" && ok "zip has $f" || ko "zip has $f" missing
done
printf '%s\n' "$list" | grep -q persona && ko zip_without_personas present || ok zip_without_personas
S="$ROOT/dist/hardtruth/SKILL.md"
grep -q 'CLAUDE_PLUGIN_ROOT' "$S" 2>/dev/null && ko no_plugin_root_var "still present" || ok no_plugin_root_var
grep -q 'CLAUDE_PROJECT_DIR' "$S" 2>/dev/null && ko no_project_dir_var "still present" || ok no_project_dir_var
sed -n '2,4p' "$S" 2>/dev/null | grep -qx 'name: hardtruth' && ok frontmatter_name || ko frontmatter_name "not hardtruth"
grep -q 'references/playbook.md' "$S" 2>/dev/null && ok points_to_playbook || ko points_to_playbook missing
for mode in '## Audit' '## Check a plan' '## Progress' '## Growth' '## Store review' '## iOS quality' '## Offer'; do
  grep -q "^$mode" "$S" 2>/dev/null && ok "mode: $mode" || ko "mode: $mode" missing
done
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
