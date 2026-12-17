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
