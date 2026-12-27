#!/bin/sh
# Real headless runs on the fixture repos. Costs model tokens: CI never runs it.
# Usage: sh tests/e2e/run.sh [case...]   cases: ios-audit android-store ext-growth web-phase personas-code personas-idea offer-web offer-idea
# Reports are copied to tests/e2e/out/<case>.md. Needs the `claude` CLI.
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
OUT="$ROOT/tests/e2e/out"; mkdir -p "$OUT"
MODEL=${HARDTRUTH_E2E_MODEL:-sonnet}
PASS=0; FAIL=0
ok() { PASS=$((PASS+1)); echo "PASS $1"; }
ko() { FAIL=$((FAIL+1)); echo "FAIL $1: $2"; }

run() { # case fixture prompt
  work=$(mktemp -d); cp -R "$ROOT/tests/fixtures/$2/." "$work/"
  (cd "$work" && claude -p --plugin-dir "$ROOT" --add-dir "$ROOT" --model "$MODEL" --permission-mode acceptEdits "$3" < /dev/null > "$OUT/$1.log" 2>&1)
  f=$(ls -t "$work"/.hardtruth/audits/*.md "$work"/.hardtruth/reports/*.md 2>/dev/null | head -n 1)
  if [ -n "$f" ]; then cp "$f" "$OUT/$1.md"; ok "$1 wrote a report"; else ko "$1 wrote a report" "none in $work/.hardtruth"; fi
  rm -rf "$work"
}
hasnt() { grep -q -i -E "$3" "$OUT/$1.md" 2>/dev/null && ko "$1: $2" "pattern found" || ok "$1: $2"; }
has() { grep -q -E "$3" "$OUT/$1.md" 2>/dev/null && ok "$1: $2" || ko "$1: $2" "pattern not found"; }

cases=${*:-"ios-audit android-store ext-growth web-phase personas-code personas-idea offer-web offer-idea"}
for c in $cases; do case "$c" in
  ios-audit)
    run ios-audit ios-sub-app "/hardtruth:audit Answers to your questions, since this run cannot reply: the buyer is adults 25-40 who scroll in bed and sleep late. Price 29.99 a year or 4.99 a month, 3-day trial. 140 users, 90 USD MRR, trial-to-paid unknown. Users find it through 2 TikToks a week, no fixed format. In the last 30 days I worked on new sound packs. I talked to 1 user this month. No ad spend. The 3-second version: a phone face-down next to a sleeping person, '11:02 pm, asleep'. Do not search the web. App Store Connect privacy URL: not set. Not in the Kids category."
    has ios-audit "phase in front matter" '^phase: [0-9]'
    has ios-audit "score in front matter" '^score: '
    has ios-audit "Sign in with Apple risk" 'S-4\.8'
    has ios-audit "account deletion risk" 'S-5\.1\.1v'
    has ios-audit "restore risk" 'S-3\.1\.1-restore'
    has ios-audit "growth section" '^## Growth' ;;
  android-store)
    run android-store android-app "/hardtruth:store-review Answers: it is an Android-only app, no account system, Pro is sold with Play Billing, no kids audience, Data safety form filled in last year."
    has android-store "module front matter" '^module: store-review'
    has android-store "target API risk" 'S-G-API'
    has android-store "background location risk" 'S-G-PERM' ;;
  ext-growth)
    run ext-growth chrome-ext "/hardtruth:growth Answers: buyer is developers and researchers with 50+ tabs open. 600 installs, 14 paid unlocks. I posted once on Hacker News 3 months ago, nothing since. I talked to 0 users this month. No ads. The 3-second version: the memory number dropping from 4 GB to 900 MB. Do not search the web."
    has ext-growth "module front matter" '^module: growth'
    has ext-growth "verdict" 'Verdict' ;;
  web-phase)
    run web-phase toy-repo "/hardtruth:phase Answers: 23 paying users, 184 USD MRR, all from friends and one Reddit post. In the last 30 days I built dark mode and custom jar colors. I talked to 2 users. No analytics."
    has web-phase "phase in front matter" '^phase: [0-9]' ;;
  personas-code)
    run personas-code toy-repo "/hardtruth:personas Answers, since this run cannot reply: audience is freelancers aged 25-45 who juggle too many tasks and pay up to 10 USD a month. 3 personas, accept them as you write them. There is no way to open the app here: use code walks. Continue after the pilot without asking."
    has personas-code "module front matter" '^module: personas'
    has personas-code "app mode" '^mode: app'
    has personas-code "expectations" '^## Expectations'
    hasnt personas-code "no question about the future" '^[0-9]+\. .*(would you|what would you need)'
    hasnt personas-code "no rule stop in a code walk" 'stopped by a rule'
    has personas-code "no live walks" '^live: 0'
    has personas-code "score unknown" '^task_score: unknown'
    has personas-code "simulated tag" '\[simulated\]'
    has personas-code "real user questions" '^## Ask real users' ;;
  personas-idea)
    run personas-idea idea-only "/hardtruth:personas Answers, since this run cannot reply: audience is renters aged 22-40 in US cities who move every 1 to 3 years and lost part of a deposit before. 3 personas, accept them as you write them. The pitch in the README is fine. Continue after the pilot without asking."
    has personas-idea "idea mode" '^mode: idea'
    has personas-idea "score unknown" '^task_score: unknown'
    has personas-idea "expectations" '^## Expectations'
    has personas-idea "simulated tag" '\[simulated\]'
    has personas-idea "real user questions" '^## Ask real users' ;;
  offer-web)
    run offer-web toy-repo "/hardtruth:offer Answers, since this run cannot reply: 23 paying users, about 15 visitors a day. No reviews collected yet. Two users told me 'I open my list and freeze'. Biggest doubt: 'I already have five to-do apps'. They use free apps today. The 7-day money-back guarantee is real, I refund by hand in Stripe. The landing page in site/index.html is the only public text."
    has offer-web "module front matter" '^module: offer'
    has offer-web "app mode" '^mode: app'
    has offer-web "score is a number" '^score: [0-9]+$'
    has offer-web "weakest part has a failed must" '^weakest_part: (result|belief)$'
    has offer-web "quotes the page" 'One task at a time'
    has offer-web "no proof on the page" 'O-5.*fail'
    has offer-web "guarantee not shown beside the price" 'O-16.*fail'
    has offer-web "better offer" '^## Better offer'
    has offer-web "test that fits the traffic" '^## How to test it' ;;
  offer-idea)
    run offer-idea idea-only "/hardtruth:offer Answers, since this run cannot reply: nothing is built. I have talked to nobody yet. I have no numbers and no reviews. People film with their phone camera today, for free. The pitch in the README is all there is."
    has offer-idea "idea mode" '^mode: idea'
    has offer-idea "score unknown" '^score: unknown'
    has offer-idea "weakest part" '^weakest_part: honesty'
    has offer-idea "deposit promise is not backed" 'O-7.*fail'
    has offer-idea "better offer" '^## Better offer'
    hasnt offer-idea "no invented share or count" '([1-9][0-9]*% of (renters|users|people)|[0-9,]+ (renters|users|people) (got|have|trust|use|saved))' ;;
  *) ko "$c" "unknown case" ;;
esac; done
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
