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
[ -d "$H/card.svg" ] && { echo "$H/card.svg is a folder; refusing" >&2; exit 1; }

# The front matter block (between the first two --- lines), CR stripped.
front() { awk 'NR==1{sub(/\r$/,"")} NR==1&&$0=="---"{f=1;next} f{sub(/\r$/,""); if($0=="---")exit; print}' "$1"; }
# Value of top-level key $2 in front matter text $1.
val() { printf '%s\n' "$1" | awk -v k="$2" 'index($0,k": ")==1{print substr($0,length(k)+3);exit} $0==k":"{exit}'; }
# Leading number of a value (quotes and spaces allowed before it).
num() { printf '%s' "$1" | sed -n 's/^[^0-9]*\([0-9][0-9]*\).*/\1/p' | cut -c1-3; }
isodate() { printf '%s' "$1" | sed -n 's/^[^0-9]*\([0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}\).*/\1/p'; }

best=$(for f in "$A"/*.md; do
  [ -f "$f" ] || continue
  fm=$(front "$f"); d=$(isodate "$(val "$fm" date)"); ph=$(num "$(val "$fm" phase)")
  [ -n "$d" ] && [ -n "$ph" ] || continue
  b=$(basename "$f" .md); n=1
  case "$b" in (????-??-??-*) n=$(num "${b##*-}") ;; esac
  printf '%s %s %s\n' "$d" "${n:-1}" "$f"
done | sort -k1,1 -k2,2n | tail -n 1 | cut -d' ' -f3-)
[ -n "$best" ] || { echo "no valid audit (needs date and phase)" >&2; exit 1; }

fm=$(front "$best")
date=$(isodate "$(val "$fm" date)")
phase=$(num "$(val "$fm" phase)")
score=$(num "$(val "$fm" score)"); [ -n "$score" ] || score="–"
# scores: inline {a: 1, b: 2} or an indented block below the key, flattened.
scores=$(printf '%s\n' "$fm" | awk '/^scores:/{f=1;print;next} f&&/^[ \t]/{print;next} f{exit}' | tr '\n' ' ')
sub() { # label key
  case "$scores" in
    (*"$2:"*) v=$(printf '%s' "$scores" | sed -n "s/.*$2:[[:space:]]*\([0-9][0-9]*\).*/\1/p" | cut -c1-3)
              [ -n "$v" ] && printf '%s %s' "$1" "$v" || printf '%s unknown' "$1" ;;
    (*) printf '%s not run' "$1" ;;
  esac
}
growth=$(sub Growth growth); store=$(sub 'Store review' store_review); quality=$(sub 'iOS quality' ios_quality)
name=$(sed -n "s/^### Phase $phase: \([^(]*\).*/\1/p" "$ROOT/references/playbook.md" | head -n 1 | sed 's/[[:space:]]*$//' | tr -d '<>&"/\\')

tmp=$(mktemp "$H/.card.XXXXXX") || exit 1
trap 'rm -f "$tmp"' EXIT INT TERM
sed -e "s/{{DATE}}/$date/" -e "s/{{PHASE}}/$phase/" -e "s/{{PHASE_NAME}}/$name/" -e "s/{{SCORE}}/$score/" \
    -e "s/{{GROWTH}}/$growth/" -e "s/{{STORE}}/$store/" -e "s/{{QUALITY}}/$quality/" \
    "$ROOT/templates/card.svg" > "$tmp" || exit 1
chmod 644 "$tmp"
# Rename into place: a symlink at card.svg is replaced, not followed.
mv -f "$tmp" "$H/card.svg" || exit 1
echo "$H/card.svg"
