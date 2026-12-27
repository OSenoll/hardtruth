# End-to-end test runs

- **Date:** 2026-12-14
- **Claude Code:** 2.1.341, headless (`claude -p --plugin-dir . --model sonnet`). Questions were answered up front in the prompt, because a headless run cannot reply.

| # | Run | Input | Key output | Result |
|---|---|---|---|---|
| 1 | Audit, real repo | A live iOS subscription app, about 6.5 months between first commit and first public page. Users, revenue, trial-to-paid not given. | Phase 3; the 6.5-month gap between first commit and first public page cited as Rule 1; metrics `unknown` in front matter; 8 findings with `[repo]`/`[founder]`/`[unknown]` tags; footer line. Cost about $0.52. | Pass |
| 2 | Partial answers | Same run: 3 of the usual questions answered as "unknown". | Unknowns shown with how to find out (for example "check the billing dashboard"); a phase still given. | Pass |
| 3 | Audit, toy repo without git | `tests/fixtures/toy-repo` copied to a temp folder (Next.js, Stripe, landing page, no `.git`). | `unknown (no git history)`; Stripe found; no analytics flagged; money-back guarantee matched to the "free trial" disagreement. Cost about $0.35. | Pass |
| 4 | Plan guard, product plan | Toy repo after its audit: "plan a dark theme and custom jar colors". | `## hardtruth check` / `Phase 3 (first 100 users). Does not fit.` / colour polish while 23 users and no analytics (Phase 2 don't, Rule 10). | Pass |
| 5 | Plan guard, typo plan | "plan a README typo fix". | `## hardtruth check: skipped (not product direction)` | Pass |
| 6 | Plan guard off | `plan_guard=off` in `.hardtruth/config`. | No check section. | Pass |
| 7 | Progress | An older audit (phase 2, 6 users) plus the toy audit. | Table of changes, older next actions marked done / not done, verdict "Moving: phase 2 to 3", analytics named as the open action. No file written. Cost about $0.19. | Pass |

Not covered here: the PreToolUse deny path in an interactive session (see `hook-verification.md`) and the claude.ai skill zip upload.

## Suite runs, 2026-12-17

`sh tests/e2e/run.sh` (Claude Code 2.1.341, Sonnet, headless with `--plugin-dir` and `--add-dir` set to the plugin folder). 16 of 16 checks passed. The reports are in `examples/`.

| Case | Command | Key output | Result |
| --- | --- | --- | --- |
| ios-audit | `/hardtruth:audit` on `ios-sub-app` | Phase 4, score 24 (growth 48, store review 15, iOS quality 8); 11 `likely` store fails named under the score, including S-4.8, S-5.1.1v, S-3.1.1-restore. | Pass |
| android-store | `/hardtruth:store-review` on `android-app` | Score 33; S-G-API (target 34), S-G-PERM (background location, contacts); Data safety as `console`. | Pass |
| ext-growth | `/hardtruth:growth` on `chrome-ext` | Module report with `## Verdict`; web search skipped as asked. | Pass |
| web-phase | `/hardtruth:phase` on `toy-repo` | Phase in front matter, report in the playbook format. | Pass |

A first attempt without `--add-dir` could not read the plugin's reference files under `claude -p`; the agent stopped and said so instead of inventing a report. The README now tells headless users to pass `--add-dir`.

## Personas runs, 2026-12-27

Personas on Sonnet. Rows 1, 2 and 5 are headless (`claude -p`). Rows 3 and 4 followed the skill text in the Claude desktop app, with its built-in browser and iOS Simulator tools; the operator answered as the founder.

| # | Run | Tokens and time | Key output | Result |
| --- | --- | --- | --- | --- |
| 1 | `personas-code`: 3 code walks on `toy-repo` | not recorded, about 100 s | `live: 0`, `task_score: unknown`, says "read from code" first. 6 of 6 checks. Two fixes came from it: a code walk now uses on-screen text only, and "What would you need...?" questions are banned. | Pass |
| 2 | Second run on the same folder and day | about 145,000 tokens, $0.64 for the session, 40 s | Reused the saved personas, wrote a `-2` report, left the first report as it was. | Pass |
| 3 | 3 live web walks on `toy-repo`, whose sign-up link is dead | 99,669 (pilot) + 100,466 + 102,337 tokens; 19 to 26 s each. Pilot estimate for the other two: about 199,000; real: 202,803 | All 3 met the dead link and gave up, `task_score: 0`, every obstacle had a screenshot. Fix from it: persona 2 saw persona 1's files, so each one now has its own folder. | Pass |
| 4 | 1 live walk on an iOS app, test server, fake purchase | 209,960 tokens, 8 min, 118 tool calls | About 30 screens, 11 screenshots, `gave up`. Obstacles with screenshots on 7 screens. Fix from it: the hand-off now says who decides on the app's permission screens. | Pass |
| 5 | `personas-idea`: 3 reactions to `idea-only` | about 142,000 tokens | All 3 understood the pitch, all 3 doubted the same claim, 2 of 3 called their free way good enough. No score. 6 of 6 checks. | Pass |

After an independent review the text changed: build questions, reset warning, `stopped by a rule`, stronger rules for code walks. Then:

- `personas-code` ran again on the final text: 10 of 10 checks, about 176,000 tokens for 3 personas (pilot 58,676). The report was complete in about 2 minutes, but the `claude` process did not exit and was stopped by hand.
- `personas-idea` ran again before the last code walk rule: 6 of 6 checks.
- Rows 3 and 4 did not run again, so the reset warning, the build questions and `stopped by a rule` have no live run yet.

Most of a short walk's tokens are the agent's own setup (tools and plugins), so the cost depends on the machine. That is why the pilot measures it.

Not covered: Android emulators, a production app, 5 or 10 personas in one run, and an interactive run of the installed command with a founder who answers.

## Offer runs, 2026-12-27

Headless, Sonnet, `sh tests/e2e/run.sh offer-web offer-idea ext-growth ios-audit`.

| Case | Key output | Result |
| --- | --- | --- |
| offer-web on `toy-repo` | Weakest part `belief`; quotes the page; finds that the real money-back guarantee is not shown beside the price; no proof invented, open slots instead; advises against an A/B test at 15 visitors a day. | 10 of 10 |
| offer-idea on `idea-only` | No score, weakest part `honesty`: "so you get your deposit back" fails, because nothing backs it. Two runs. | 7 of 7, twice |
| ext-growth on `chrome-ext` | The four-ways table, with `unknown` kept as `unknown`. | 3 of 3 |
| ios-audit on `ios-sub-app` | The table sits in the growth section; the offer score stays out of `scores`. | 7 of 7 |
| `/hardtruth:weekly` on an older CSV | Adds the `outreach` column, leaves it empty in the old rows. | Pass, checked by hand |

Fixes that came from the runs: the weakest part was `time` while a `must` failed under `result` and `belief`; `growth` read an unknown count as near zero; a certain money promise was marked `unknown` in one run.

The score moves between runs: 25, 33 and 36 for the same page. Read it as a rough level, and compare the findings instead.

Not covered: a real product, an app with a paywall, a non-English product, and an interactive run with a founder who answers.
