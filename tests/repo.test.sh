#!/bin/sh
# Repo-level files a public plugin needs. Run: sh tests/repo.test.sh
ROOT=$(cd "$(dirname "$0")/.." && pwd)
PASS=0; FAIL=0
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }
has() { [ -f "$ROOT/$1" ] && ok "file: $1" || ko "file: $1" missing; }

for f in SECURITY.md CONTRIBUTING.md CHANGELOG.md LICENSE \
  .github/ISSUE_TEMPLATE/bug.md .github/ISSUE_TEMPLATE/new-rule.md .github/ISSUE_TEMPLATE/config.yml \
  .github/PULL_REQUEST_TEMPLATE.md .github/workflows/test.yml; do has "$f"; done

grep -q 'hooks/plan-guard.sh' "$ROOT/SECURITY.md" 2>/dev/null && ok security_names_hook_script || ko security_names_hook_script missing
grep -q -i 'network' "$ROOT/SECURITY.md" 2>/dev/null && ok security_states_network || ko security_states_network missing
grep -q -i 'source' "$ROOT/.github/ISSUE_TEMPLATE/new-rule.md" 2>/dev/null && ok new_rule_asks_source || ko new_rule_asks_source missing
grep -q '^## \[0.1.0\]' "$ROOT/CHANGELOG.md" 2>/dev/null && ok changelog_has_010 || ko changelog_has_010 missing
# the version in plugin.json is the one the newest changelog release names
VER=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$ROOT/.claude-plugin/plugin.json")
TOP=$(sed -n 's/^## \[\([0-9][0-9.]*\)\].*/\1/p' "$ROOT/CHANGELOG.md" | head -1)
[ -n "$VER" ] && [ "$VER" = "$TOP" ] && ok version_matches_changelog || ko version_matches_changelog "plugin.json $VER, changelog $TOP"
for t in plan-guard content build repo modules card; do
  grep -q "tests/$t.test.sh" "$ROOT/.github/workflows/test.yml" 2>/dev/null && ok "ci runs $t" || ko "ci runs $t" missing
done
grep -q 'ubuntu-latest' "$ROOT/.github/workflows/test.yml" 2>/dev/null && grep -q 'macos-latest' "$ROOT/.github/workflows/test.yml" && ok ci_two_os || ko ci_two_os missing
for t in plan-guard content build repo modules card; do
  grep -q "tests/$t.test.sh" "$ROOT/CONTRIBUTING.md" 2>/dev/null && ok "contributing lists $t" || ko "contributing lists $t" missing
done

# README opens with the animated plan guard demo, and every image it names exists
grep -q 'docs/images/plan-guard.gif' "$ROOT/README.md" && ok readme_shows_gif || ko readme_shows_gif missing
for img in $(grep -o 'docs/images/[A-Za-z0-9._-]*' "$ROOT/README.md"); do
  [ -f "$ROOT/$img" ] && ok "image exists: $img" || ko "image exists: $img" missing
done

# personas: the one module that starts the app must say so in public
grep -q '/hardtruth:personas' "$ROOT/README.md" && ok readme_personas || ko readme_personas missing
grep '/hardtruth:personas' "$ROOT/README.md" | grep -q -i 'no app yet' && ok readme_personas_idea || ko readme_personas_idea missing
grep -q '/hardtruth:personas' "$ROOT/SECURITY.md" && ok security_personas || ko security_personas missing
grep -q 'temporary screenshot folder' "$ROOT/README.md" && ok readme_personas_temp || ko readme_personas_temp missing
grep -q '^## \[Unreleased\]' "$ROOT/CHANGELOG.md" && ok changelog_unreleased || ko changelog_unreleased missing

# offer
grep -q '/hardtruth:offer' "$ROOT/README.md" && ok readme_offer || ko readme_offer missing
grep -q 'acquisition.com/training' "$ROOT/README.md" && ok readme_offer_source || ko readme_offer_source missing
grep -q 'acquisition.com/training' "$ROOT/resources/README.md" && ok resources_offer || ko resources_offer missing
grep -q '/hardtruth:offer' "$ROOT/CHANGELOG.md" && ok changelog_offer || ko changelog_offer missing

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
