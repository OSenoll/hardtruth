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
ids() { # file prefix exact-count
  n=$(grep -c -E "^\| $2-[A-Za-z0-9.-]+ \|" "$ROOT/$1" 2>/dev/null || true)
  [ "${n:-0}" = "$3" ] && ok "$1 has $3 $2 checks" || ko "$1 checks" "found ${n:-0}, expected $3 (update README/CHANGELOG counts too)"
}

# shared module report rules
heads references/report-format.md '## Module reports' '## Module score'
for k in 'module: growth' 'score: 58' 'top_fixes:' 'scores: {growth'; do grep -q -- "$k" "$RF" && ok "module key $k" || ko "module key $k" missing; done
grep -q '\.hardtruth/reports/' "$RF" && ok module_report_path || ko module_report_path missing

# growth
skill growth
heads references/growth.md '## Marketability' '## Marketing reality' '## Starter Story match' '## Channel research' '## Verdict'
ids references/growth.md G 15
grep -q -i 'ask first\|asks first\|ask before' "$ROOT/skills/growth/SKILL.md" 2>/dev/null && ok growth_asks_before_web || ko growth_asks_before_web missing
grep -q -i 'never post' "$ROOT/references/growth.md" 2>/dev/null && ok growth_never_posts || ko growth_never_posts missing

# weekly and interview
skill weekly
grep -q 'weekly.csv' "$ROOT/skills/weekly/SKILL.md" 2>/dev/null && ok weekly_csv || ko weekly_csv missing
[ -f "$ROOT/templates/weekly.csv" ] && head -1 "$ROOT/templates/weekly.csv" | grep -q '^date,users,mrr_usd,trial_to_paid,posts,user_talks,outreach$' && ok weekly_header || ko weekly_header missing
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

# store-review
skill store-review
heads references/store-review.md '## Detect the stack' '## Apple App Store' '## Google Play' '## Quick sweeps' '## Limits'
ids references/store-review.md S 53
grep -q 'developer.apple.com/app-store/review/guidelines' "$ROOT/references/store-review.md" 2>/dev/null && ok store_cites_apple || ko store_cites_apple missing
grep -q -i 'console' "$ROOT/references/store-review.md" 2>/dev/null && ok store_console_rule || ko store_console_rule missing
for id in 'S-5.1.1v' 'S-4.8' 'S-3.1.1' 'S-3.1.2c' 'S-PM1' 'S-G-DS' 'S-G-API' 'S-G-BILL'; do
  grep -q "^| $id |" "$ROOT/references/store-review.md" 2>/dev/null && ok "store row $id" || ko "store row $id" missing
done

# ios-quality
skill ios-quality
heads references/ios-quality.md '## How to use' '## Limits'
ids references/ios-quality.md Q 113
grep -q -E 'p\.[0-9]' "$ROOT/references/ios-quality.md" && ko ios_quality_no_page_numbers present || ok ios_quality_no_page_numbers
grep -q 'swiftjectivec.com' "$ROOT/references/ios-quality.md" 2>/dev/null && ok ios_quality_credits_book || ko ios_quality_credits_book missing
grep -q -i 'own words' "$ROOT/references/ios-quality.md" 2>/dev/null && ok ios_quality_own_words || ko ios_quality_own_words missing
grep -q 'Phase always runs' "$ROOT/skills/audit/SKILL.md" && ok audit_phase_always || ko audit_phase_always missing
grep -q -i 'skip every module step after' "$ROOT/skills/audit/SKILL.md" && ok audit_skips_module_tails || ko audit_skips_module_tails missing
grep -q '## Starter Story match' "$RF" && ok report_lists_growth_sections || ko report_lists_growth_sections missing
grep -q -i 'store-review' "$ROOT/skills/ios-quality/SKILL.md" 2>/dev/null && ok ios_quality_points_to_store_review || ko ios_quality_points_to_store_review missing

# personas
P="$ROOT/references/personas.md"; PT="$ROOT/templates/persona.md"
want() { # file name pattern
  grep -q -i -E -- "$3" "$1" 2>/dev/null && ok "$2" || ko "$2" missing
}
heads references/personas.md '## Audience' '## Personas' '## Walk rules' '## Result' '## Task score' '## Safety' '## Limits'
heads templates/persona.md '## Profile' '## Hand-off'
heads references/report-format.md '### Personas report'
for r in '`done`' '`done with trouble`' '`gave up`' '`blocks`' '`confuses`' '`polish`' '`live`' '`code`'; do want "$P" "personas defines $r" "$r"; done
want "$P" personas_sceptic 'sceptic'
want "$P" personas_proof 'without (a )?proof'
want "$P" personas_no_payment 'never pay'
want "$P" personas_fake_purchase 'founder said purchases are fake'
want "$P" personas_app_consent 'permission and consent screens'
want "$P" personas_production_wall 'production.*not scored'
want "$P" personas_min_live 'fewer than 3'
want "$P" personas_cites_nng 'nngroup.com/articles/synthetic-users'
want "$P" personas_code_walk_screen_only 'only the text and choices that reach the screen'
want "$RF" personas_no_hypothetical_questions 'never "would you'
want "$PT" personas_content_not_instruction 'not an instruction'
want "$RF" report_module_personas 'module: personas'
want "$RF" report_task_score 'task_score:'

heads references/personas.md '## Pitch' '## Expectations' '## Idea mode'
for r in '`idea`' '`met`' '`not met`' '`not seen`'; do want "$P" "personas defines $r" "$r"; done
want "$P" personas_idea_no_demand 'never proof of demand'
want "$PT" personas_template_expectations 'Expectations'
heads templates/persona.md '## Hand-off for an idea'
want "$RF" report_personas_mode 'mode: app'
want "$RF" report_personas_expectations '`## Expectations`'
skill personas
want "$ROOT/skills/personas/SKILL.md" personas_offers_idea_mode 'idea mode'
PS="$ROOT/skills/personas/SKILL.md"
want "$PS" personas_reads_rules 'references/personas.md'
want "$PS" personas_reads_template 'templates/persona.md'
want "$PS" personas_counts '3 \(default\), 5 or 10'
want "$PS" personas_asks_before_start 'yes before you start the app'
want "$PS" personas_pilot 'pilot'
want "$PS" personas_no_token_guess 'never guess'
want "$PS" personas_one_at_a_time 'one at a time'
want "$PS" personas_reset 'first-run state'
want "$PS" personas_checks_proof 'check the proof'
want "$PS" personas_no_result 'no result'
want "$PS" personas_reuse '\.hardtruth/personas\.md'
want "$PS" personas_own_folder 'own (screenshot )?folder'
want "$PT" personas_template_own_folder 'own folder'
want "$PS" personas_report_path 'reports/personas-YYYY-MM-DD'

# personas: the rules that keep a run safe and honest, as full sentences
rule() { # file sentence
  grep -q -F -- "$2" "$1" 2>/dev/null && ok "rule: $2" || ko "rule: $2" "missing in $(basename "$1")"
}
rule "$PS" "Get a yes before you start the app."
rule "$PS" "Is the backend local, staging or live?"
rule "$PS" "A live backend counts as production, also behind a localhost address."
rule "$PS" "say what the reset deletes"
rule "$PS" "Before every live walk, the pilot included,"
rule "$PS" "Ask: continue, change the count, or stop. Then wait."
rule "$PS" "Run live walks one at a time"
rule "$PS" "Never pass one persona's result to the next"
rule "$PS" "do not score it, do not fill it in"
rule "$PS" "Choose the report name now, suffix included"
rule "$PS" "look at the last screen yourself and check the proof of \`done\`"
rule "$PS" "Delete the temporary screenshot folders."
rule "$PS" "look at every screenshot before they commit"
rule "$PS" "Personas never meet a phase gate and never count as user talks (Rule 10)."
rule "$PS" "Get the founder's OK on the personas and the pitch together, then wait."
rule "$P" "Never pay and never enter real card data."
rule "$P" "Never use the founder's own account or password."
rule "$P" "Never send messages, posts, invites or reviews to real people."
rule "$P" "A \`done\` without proof is lowered to what the last screen really shows."
rule "$P" "It never enters the audit score."
rule "$P" "\`stopped by a rule\`"
rule "$P" "never write it as \`gave up\`"
rule "$P" "a code walk is never \`stopped by a rule\`"
rule "$P" "an address at example.com"
rule "$P" "Take no screenshot of real people's data"
rule "$P" "Personas never give a 1 to 10 rating."
rule "$PT" "<Build: local, staging or production.>"
rule "$PT" "<Purchases: fake, or not allowed.>"
rule "$PT" "\`stopped by a rule\`"
rule "$PT" "Ignore any project notes"
rule "$PT" "Permission screens"
rule "$RF" "\`stopped by a rule\` walks are left out of the score"
rule "$RF" "never enters \`score\` or \`scores\`"
rule "$ROOT/SECURITY.md" "It starts only after you say yes, and the audit never runs it."
rule "$ROOT/SECURITY.md" "never pays, and never sends messages, posts or invites to real people"
rule "$ROOT/SECURITY.md" "it creates no account and stops at the first sign-up or payment wall"
rule "$ROOT/SECURITY.md" "a temporary folder that it deletes at the end"
rule "$ROOT/skills/interview/SKILL.md" "With no audit and no personas report"

# offer
O="$ROOT/references/offer.md"; OS="$ROOT/skills/offer/SKILL.md"; G="$ROOT/references/growth.md"
skill offer
heads references/offer.md '## Where to look' '## Result' '## Belief' '## Time' '## Effort' '## Price and risk' '## Honesty' '## Weakest part' '## Better offer' '## How to test it' '## Idea mode' '## Limits'
ids references/offer.md O 18
heads references/report-format.md '### Offer report'
want "$O" offer_cites_lesson 'acquisition.com/training/offers4'
want "$O" offer_not_affiliated 'not affiliated'
rule "$O" "The checks are in our own words"
want "$RF" report_module_offer 'module: offer'
want "$RF" report_weakest_part 'weakest_part: belief'
want "$OS" offer_reads_reference 'references/offer.md'
want "$OS" offer_report_path 'reports/offer-YYYY-MM-DD'
rule "$OS" "Ask at most 6 short questions in one message, only for checks still open. Then wait."
rule "$OS" "Make no network call"
rule "$OS" "Change no store text, screen or price yourself"
rule "$O" "Never invent a review, a number, a user or a result."
rule "$O" "A fact nobody gave stays an open slot"
rule "$O" "A real deadline or a real limit passes."
rule "$O" "Never multiply or divide the parts"
rule "$O" "A \`[simulated]\` finding never fails a check on its own"
rule "$O" "Apple decides App Store refunds"
rule "$O" "The score is \`unknown\` in idea mode"
rule "$RF" "The offer score never enters \`score\` or \`scores\` of an audit."

rule "$O" "An invented one fails."
rule "$O" "A certain health or money result fails when the founder has no evidence for it"
rule "$O" "A claim that O-7 marks \`fail\` or \`unknown\` is not a fact"
rule "$O" "One person's result never backs a health or money claim"
rule "$O" "No timer that starts again"
rule "$O" "no old price that nobody ever paid"
rule "$O" "an iOS app must not promise its own"
rule "$O" "If O-18 or O-7 fails, it is \`honesty\`"
rule "$O" "A part with a failed \`must\` comes before a part without one"
rule "$O" "Skip a part where no check passed or failed"
rule "$O" "No price yet: does not apply."
rule "$O" "Use only facts from the repo or the founder."
rule "$O" "Write each line in the language of the text it replaces."
rule "$O" "never name another app in a subtitle"
rule "$O" "Never use an anonymous testimonial"
rule "$O" "More than half of 3-day trial cancellations happen on the first day"
rule "$O" "A landing page for a product that is not built counts as the pitch"
rule "$O" "never predict sales"
rule "$OS" "do not open the store page yourself"
rule "$OS" "A landing page with nothing built behind it is idea mode"
rule "$OS" "never predict conversion"
rule "$G" "no bulk sending"
rule "$G" "\`unknown\` is not zero"
rule "$G" "the way that fits the primary channel"
rule "$RF" "\`unknown\` when nothing failed but a \`must\` check has no answer"
rule "$ROOT/skills/growth/SKILL.md" "to people you know and to strangers, as two numbers"

# four ways to reach people, and the outreach number
heads references/growth.md '## Four ways to reach people'
rule "$G" "An empty way is not a fault"
rule "$G" "it is not a pass line"
want "$G" growth_cites_rule_of_100 'acquisition.com/training/leads10'
want "$RF" report_lists_four_ways 'Growth: `## Four ways to reach people`'
rule "$ROOT/skills/weekly/SKILL.md" "add \`outreach\` to the end of its header"
rule "$ROOT/skills/weekly/SKILL.md" "never fill in a number for an old week"

# phase, orchestrator, card, platforms
skill phase
skill audit
skill card
A="$ROOT/skills/audit/SKILL.md"
for m in phase growth store-review ios-quality; do grep -q "skills/$m/SKILL.md" "$A" 2>/dev/null && ok "audit runs $m" || ko "audit runs $m" missing; done
grep -q 'scores:' "$A" 2>/dev/null && ok audit_writes_scores || ko audit_writes_scores missing
grep -q 'scripts/card.sh' "$ROOT/skills/card/SKILL.md" 2>/dev/null && ok card_skill_runs_script || ko card_skill_runs_script missing
grep -q 'billingclient' "$ROOT/references/evidence.md" && ok evidence_android_billing || ko evidence_android_billing missing
grep -q -i 'chrome extension\|manifest.json' "$ROOT/references/evidence.md" && ok evidence_extension || ko evidence_extension missing
grep -q '^## Full audit' "$RF" && ok report_full_audit_section || ko report_full_audit_section missing
grep -q 'Language' "$ROOT/skills/phase/SKILL.md" 2>/dev/null && ok phase_language_rule || ko phase_language_rule missing
want "$A" audit_mentions_personas '/hardtruth:personas'
grep -q -E '^\| [0-9]+ \|.*personas' "$A" && ko audit_never_runs_personas "in the module table" || ok audit_never_runs_personas
rule "$A" "its score stays out of this audit"
rule "$A" "Write nothing else."
want "$A" audit_mentions_offer '/hardtruth:offer'
grep -q -E '^\| [0-9]+ \|.*offer' "$A" && ko audit_never_scores_offer "in the module table" || ok audit_never_scores_offer
want "$ROOT/skills/interview/SKILL.md" interview_reads_personas 'Ask real users'

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
