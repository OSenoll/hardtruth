#!/bin/sh
# Tests for scripts/card.sh. Run: sh tests/card.test.sh
ROOT=$(cd "$(dirname "$0")/.." && pwd)
PASS=0; FAIL=0
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }
proj() { d=$(mktemp -d); mkdir -p "$d/.hardtruth/audits"; echo "$d"; }
audit() { # dir file date phase score scores
  printf -- '---\ndate: %s\nphase: %s\nscore: %s\nscores: %s\n---\n## Phase\n' "$3" "$4" "$5" "$6" > "$1/.hardtruth/audits/$2"
}

p=$(proj); audit "$p" 2026-03-02.md 2026-03-02 3 62 '{growth: 58, store_review: 81, ios_quality: 47}'
sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1 && ok card_runs || ko card_runs "non-zero exit"
C="$p/.hardtruth/card.svg"
[ -f "$C" ] && ok card_written || ko card_written missing
head -c 200 "$C" 2>/dev/null | grep -q '<svg' && ok card_is_svg || ko card_is_svg "no svg tag"
grep -q '>62<' "$C" 2>/dev/null && ok card_score || ko card_score missing
grep -q 'Phase 3' "$C" 2>/dev/null && ok card_phase || ko card_phase missing
grep -q 'First 100 users' "$C" 2>/dev/null && ok card_phase_name || ko card_phase_name missing
grep -q 'Growth 58' "$C" 2>/dev/null && grep -q 'Store review 81' "$C" && grep -q 'iOS quality 47' "$C" && ok card_subscores || ko card_subscores missing
grep -q '{{' "$C" 2>/dev/null && ko card_no_placeholders left || ok card_no_placeholders

# newest audit wins: date, then suffix (2026-03-02-2 after 2026-03-02)
p=$(proj); audit "$p" 2026-03-02.md 2026-03-02 2 40 '{growth: 40}'; audit "$p" 2026-03-02-2.md 2026-03-02 4 77 '{growth: 77}'; audit "$p" 2026-02-01.md 2026-02-01 1 10 '{growth: 10}'
sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1; grep -q '>77<' "$p/.hardtruth/card.svg" 2>/dev/null && ok newest_by_suffix || ko newest_by_suffix "wrong audit"

# phase-only audit (no score): card shows a dash, modules say "not run"
p=$(proj); printf -- '---\ndate: 2026-03-02\nphase: 2\n---\n' > "$p/.hardtruth/audits/2026-03-02.md"
sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1; grep -q '>–<' "$p/.hardtruth/card.svg" 2>/dev/null && grep -q 'Growth not run' "$p/.hardtruth/card.svg" && ok no_score_dash || ko no_score_dash missing

# files without date and phase are ignored; no valid audit -> exit 1, no card
p=$(proj); printf 'notes\n' > "$p/.hardtruth/audits/notes.md"
sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1 && ko no_audit_fails "exit 0" || ok no_audit_fails
[ -f "$p/.hardtruth/card.svg" ] && ko no_audit_no_card "card written" || ok no_audit_no_card

# a quote or angle bracket in a value never breaks the SVG
p=$(proj); audit "$p" 2026-03-02.md 2026-03-02 3 '62<script>' '{growth: 58}'
sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1; grep -q '<script>' "$p/.hardtruth/card.svg" 2>/dev/null && ko escapes_values "raw tag" || ok escapes_values

# a symlinked card.svg is replaced, never followed
p=$(proj); audit "$p" 2026-03-02.md 2026-03-02 3 62 '{growth: 58}'; victim=$(mktemp); echo keep > "$victim"; ln -s "$victim" "$p/.hardtruth/card.svg"
sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1; [ "$(cat "$victim")" = keep ] && ok no_write_through_symlink || ko no_write_through_symlink "target overwritten"
[ -L "$p/.hardtruth/card.svg" ] && ko card_replaces_link "still a link" || ok card_replaces_link
# a symlinked .hardtruth folder is refused
d=$(mktemp -d); real=$(proj); audit "$real" 2026-03-02.md 2026-03-02 3 62 '{growth: 58}'; ln -s "$real/.hardtruth" "$d/.hardtruth"
sh "$ROOT/scripts/card.sh" "$d" >/dev/null 2>&1 && ko symlinked_dir_refused "exit 0" || ok symlinked_dir_refused
# no temp file left in TMPDIR
t=$(mktemp -d); p=$(proj); audit "$p" 2026-03-02.md 2026-03-02 3 62 '{growth: 58}'
TMPDIR="$t" sh "$ROOT/scripts/card.sh" "$p" >/dev/null 2>&1; [ -z "$(ls -A "$t")" ] && ok no_tmp_files || ko no_tmp_files "$(ls "$t")"

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
