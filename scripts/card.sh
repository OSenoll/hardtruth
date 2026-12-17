#!/bin/sh
# Fill templates/card.svg from the newest hardtruth audit and write
# <project>/.hardtruth/card.svg. Usage: sh scripts/card.sh <project-dir>
ROOT=$(cd "$(dirname "$0")/.." && pwd)
P=${1:-.}
H="$P/.hardtruth"
A="$H/audits"
# Never follow a symlinked .hardtruth folder: the card would land elsewhere.
[ -L "$H" ] && { echo "$H is a symlink; refusing" >&2; exit 1; }
[ -d "$A" ] || { echo "no .hardtruth/audits in $P" >&2; exit 1; }

# front matter value of key $2 in file $1 (the block between the first two --- lines)
fmv() { awk -v k="$2" 'NR==1&&$0=="---"{f=1;next} f&&$0=="---"{exit} f&&index($0,k": ")==1{print substr($0,length(k)+3);exit}' "$1"; }
digits() { printf '%s' "$1" | tr -cd '0-9' | cut -c1-3; }

best=$(for f in "$A"/*.md; do
  [ -f "$f" ] || continue
  d=$(fmv "$f" date); ph=$(fmv "$f" phase)
  [ -n "$d" ] && [ -n "$ph" ] || continue
  b=$(basename "$f" .md); n=1
  case "$b" in (????-??-??-*) n=${b##*-} ;; esac
  printf '%s %s %s\n' "$d" "$(digits "$n")" "$f"
done | sort -k1,1 -k2,2n | tail -n 1 | cut -d' ' -f3-)
[ -n "$best" ] || { echo "no valid audit (needs date and phase)" >&2; exit 1; }

date=$(fmv "$best" date | tr -cd '0-9-' | cut -c1-10)
phase=$(digits "$(fmv "$best" phase)")
score=$(digits "$(fmv "$best" score)"); [ -n "$score" ] || score="–"
scores=$(fmv "$best" scores)
sub() { # label key
  v=$(printf '%s' "$scores" | sed -n "s/.*$2:[[:space:]]*\([0-9][0-9]*\).*/\1/p" | cut -c1-3)
  [ -n "$v" ] && printf '%s %s' "$1" "$v" || printf '%s not run' "$1"
}
growth=$(sub Growth growth); store=$(sub 'Store review' store_review); quality=$(sub 'iOS quality' ios_quality)
name=$(sed -n "s/^### Phase $phase: \([^(]*\).*/\1/p" "$ROOT/references/playbook.md" | head -n 1 | sed 's/[[:space:]]*$//' | tr -d '<>&"')

tmp=$(mktemp "$H/.card.XXXXXX") || exit 1
sed -e "s/{{DATE}}/$date/" -e "s/{{PHASE}}/$phase/" -e "s/{{PHASE_NAME}}/$name/" -e "s/{{SCORE}}/$score/" \
    -e "s/{{GROWTH}}/$growth/" -e "s/{{STORE}}/$store/" -e "s/{{QUALITY}}/$quality/" \
    "$ROOT/templates/card.svg" > "$tmp" || { rm -f "$tmp"; exit 1; }
# Write next to the target, then rename: a symlink at card.svg is replaced, not followed.
mv -f "$tmp" "$H/card.svg"
echo "$H/card.svg"
