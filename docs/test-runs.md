# End-to-end test runs

- **Date:** 2026-12-14
- **Claude Code:** 2.1.341, headless (`claude -p --plugin-dir . --model sonnet`). Questions were answered up front in the prompt, because a headless run cannot reply.

| # | Run | Input | Key output | Result |
|---|---|---|---|---|
| 1 | Audit, real repo | A live iOS subscription app (Expo), first commit 2026-05-04, website scaffold 2026-11-22. Users, revenue, trial-to-paid not given. | Phase 3; "first commit is 2026-05-04, first public page is 2026-11-22 … 6.5 months" cited as Rule 1; metrics `unknown` in front matter; 8 findings with `[repo]`/`[founder]`/`[unknown]` tags; footer line. Cost about $0.52. | Pass |
| 2 | Partial answers | Same run: 3 of the usual questions answered as "unknown". | Unknowns shown with how to find out (for example "check the billing dashboard"); a phase still given. | Pass |
| 3 | Audit, toy repo without git | `tests/fixtures/toy-repo` copied to a temp folder (Next.js, Stripe, landing page, no `.git`). | `unknown (no git history)`; Stripe found; no analytics flagged; money-back guarantee matched to the "free trial" disagreement. Cost about $0.35. | Pass |
| 4 | Plan guard, product plan | Toy repo after its audit: "plan a dark theme and custom jar colors". | `## hardtruth check` / `Phase 3 (first 100 users). Does not fit.` / colour polish while 23 users and no analytics (Phase 2 don't, Rule 10). | Pass |
| 5 | Plan guard, typo plan | "plan a README typo fix". | `## hardtruth check: skipped (not product direction)` | Pass |
| 6 | Plan guard off | `plan_guard=off` in `.hardtruth/config`. | No check section. | Pass |
| 7 | Progress | An older audit (phase 2, 6 users) plus the toy audit. | Table of changes, older next actions marked done / not done, verdict "Moving: phase 2 to 3", analytics named as the open action. No file written. Cost about $0.19. | Pass |

Not covered here: the PreToolUse deny path in an interactive session (see `hook-verification.md`) and the claude.ai skill zip upload.
