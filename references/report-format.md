# Report format

Every audit is saved to `.hardtruth/audits/YYYY-MM-DD.md` in the user's project (a second audit on the same day: `YYYY-MM-DD-2.md`, then `-3`). The same text is shown in chat.

## Newest audit

A valid audit has `date` and `phase` in its front matter; skip any other file in `.hardtruth/audits/`. Order valid audits by `date`, then by suffix (no suffix counts as 1, then `-2`, `-3`). The last one is the newest. File names do not sort correctly on their own: `2026-03-02.md` sorts after `2026-03-02-2.md`.

## Front matter

The file starts with this block. `progress` and `check` read it, so keep the keys and types exact.

```
---
date: 2026-03-02
phase: 3
gate_before_passed: false
primary_channel: tiktok-organic
metrics: {users: 140, mrr_usd: 90, trial_to_paid: unknown}
next_actions: ["Post 2 TikToks a day in the 'day 1 vs day 30' format", "Call 5 users who cancelled", "Add an offer for users who close the paywall"]
---
```

- `date`: ISO date of the audit.
- `phase`: a number 0 to 8 from the playbook.
- `gate_before_passed`: `true`, `false` or `unknown` (the gate of the phase before the current one).
- `primary_channel`: a short slug (`tiktok-organic`, `aso`, `x`, `reddit`, `seo`, `meta-ads`, `ugc`, `influencers`, ...) or `unknown`.
- `metrics`: `users`, `mrr_usd`, `trial_to_paid` (a fraction such as `0.18`), each a number or `unknown`.
- `next_actions`: exactly 3 short strings, the actions from "Next 14 days".

## Sections, in this order

Each finding ends with its source tag: `[repo]` (seen in the code or git history), `[founder]` (the founder said it), `[unknown]` (nobody knows yet; say how to find out). A personas report adds `[simulated]` (a made-up user met it; it never counts as a user talk). Every judgment cites `(Rule N)` or `(Phase N)`.

1. `## Since last audit` (only when an earlier audit exists): phase change, each earlier next action done or not, metric changes.
2. `## Phase`: the phase number and name, and whether the gate before it was passed.
3. `## Doing right`: 3 to 6 items, each with the rule it matches.
4. `## Doing wrong`: 3 to 8 items, worst first. For each: what happens now, which rule it breaks, what founders in the playbook did instead.
5. `## Channel fit`: is the main channel the one products like this grew on? One primary channel and one backup, with the first 3 steps for the primary.
6. `## Onboarding and paywall check` (mobile or subscription products only): each checklist item marked yes, no or unknown.
7. `## Next 14 days`: 3 actions, each with a metric and a target that tells the founder whether it worked.
8. `## Kill or keep`: say plainly if the evidence says the idea or channel is not working, and what would change the verdict.
9. The footer line, alone on the last line:

`Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.`

Skeleton:

```
## Since last audit
## Phase
## Doing right
## Doing wrong
## Channel fit
## Onboarding and paywall check
## Next 14 days
## Kill or keep
Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.
```

## Tone rules

- Blunt and specific. "Post more on TikTok" is useless. "Copy the 3 most viral formats for the keyword X, 2 posts a day for 30 days, track comments asking for the app name" is useful.
- At least one real problem in "Doing wrong", or say plainly that the evidence shows none and what you would need to see to be sure.
- Never invent facts about the product. Unknown stays unknown.

## Example (fictional)

```
---
date: 2026-03-02
phase: 3
gate_before_passed: false
primary_channel: unknown
metrics: {users: 140, mrr_usd: 90, trial_to_paid: unknown}
next_actions: ["Post 2 TikToks a day in one copied format for 30 days", "Talk to 5 users this week", "Add per-step onboarding events"]
---

## Phase
Phase 3, first 100 users (Phase 3). The Phase 1 gate was skipped: no payment or preorder before code [founder] (Phase 1).

## Doing right
- Hard paywall with a yearly trial (Rule 4) [repo]
- Onboarding asks about the user's goal and shows a personal result (checklist) [repo]
- A review prompt fires after the first completed habit (checklist) [repo]

## Doing wrong
1. Seven months from first commit (2025-07-01) to first public page (2026-02-03) [repo]. This is the most common regret (Rule 1). Founders in the playbook tested demand with content before code (Phase 1).
2. Four channels at once: X, Reddit, Product Hunt, Apple Search Ads [founder] (Rule 6). Pick one.
3. No onboarding events, so you cannot see where people leave [repo] (Phase 5).
4. No user conversations yet [founder] (Rule 10).

## Channel fit
Habit apps grew mostly on TikTok organic (47% of mobile apps) and ASO. Primary: TikTok organic. Backup: ASO.
1. Save the 30 most viral habit-tracker videos in a table (hook, value, style, CTA).
2. Copy the top format exactly, 2 posts a day for 30 days.
3. Add "TikTok" to the "where did you hear about us" question and count it weekly.

## Onboarding and paywall check
- Lives the core loop: no [repo]
- Personal questions and result: yes [repo]
- No wall before value: yes [repo]
- Commitment screen: no [repo]
- Paywall echoes answers: unknown [unknown] (open the paywall copy and compare)
- Hard paywall + yearly trial: yes [repo]
- Offer on paywall close: no [repo]
- Paywall A/B tests: no [repo]
- Monthly vs yearly analysed: unknown [unknown] (check your billing dashboard)
- Review prompt at success: yes [repo]
- Per-step funnel: no [repo]

## Next 14 days
1. TikTok format test: 28 posts. Target: 10 installs with source "TikTok".
2. Talk to 5 users: why they came, what almost stopped them. Target: 5 calls, top 3 reasons written down.
3. Add onboarding step events. Target: a drop-off chart with every screen.

## Kill or keep
Keep. Five weeks of real use is too early to judge. Recheck at 60 onboarding starts: if fewer than 10% reach the paywall, the onboarding is the problem, not the idea.

Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.
```

## Module reports

A module (`growth`, `store-review`, `ios-quality`) run on its own saves its report to `.hardtruth/reports/<module>-YYYY-MM-DD.md` (same-day suffixes `-2`, `-3`) and shows it in chat. These files have no `phase` key, so the plan guard and `check` ignore them. When `/hardtruth:audit` runs a module, the module's text goes into the audit file instead, as its own section.

Front matter of a module report:

```
---
module: growth
date: 2026-03-02
score: 58
top_fixes: ["Post 2 TikToks a day in one format", "Add a link to the app on the landing page", "Talk to 5 users this week"]
---
```

- `module`: `growth`, `store-review` or `ios-quality`.
- `score`: 0 to 100 by "Module score", or `unknown`.
- `top_fixes`: exactly 3 short strings, worst problem first.

Sections of a module report, in this order:

1. `## Score`: the number and one line on what drives it.
2. `## Findings`: one line per check that applies: `ID`, the status (`pass`, `fail`, `unknown`; store-review also `console`, counted as `unknown`; checks that do not apply are `n/a` and may be left out), what you saw, the source tag, and for a fail the fix in one line. Fails first, worst first.
3. `## Fix first`: the 3 fixes from `top_fixes`, each with how to verify it.
4. The module's own extra sections, if it has any. Growth: `## Four ways to reach people`, `## Starter Story match`, `## Channel research` (or one line saying it was skipped), `## Verdict`.

### Personas report

`/hardtruth:personas` saves `.hardtruth/reports/personas-YYYY-MM-DD.md` (same-day suffixes `-2`, `-3`) and puts the screenshots in a folder with the same name. It has its own front matter and sections:

```
---
module: personas
mode: app
date: 2026-03-02
personas: 5
live: 5
task_score: 60
top_fixes: ["Fix the dead Start link", "Say the price before the quiz", "Name the first step on the home screen"]
---
```

- `mode`: `app` (a live or code walk) or `idea` (reactions to the pitch only; `live` is 0 and `task_score` is `unknown`).
- `personas`: how many were started. `live`: how many gave a result from the running app, `stopped by a rule` included.
- `task_score`: 0 to 100 by "Task score" in `personas.md`, or `unknown`. `stopped by a rule` walks are left out of the score. It is not a module score: it never enters `score` or `scores`, and it is never written as `score`.
- `top_fixes`: up to 3 short strings, worst problem first. An empty list is allowed when nothing stopped anyone.

Sections, in this order (idea mode has no task results, quit points or screenshots):

1. `## Summary`: walk types first ("5 live" or "No live walk: read from code"), then the task results, the score, and one line that made-up users do not replace real ones (Rule 10).
2. `## Expectations`: the pitch in one line, then each expectation that 2 or more personas had, with `met`, `not met` or `not seen` counts, `[simulated]`. In idea mode: what they expect, and how many understood the pitch.
3. `## Shared obstacles`: each obstacle that 2 or more personas met: screen, cause, "3 of 5 personas" (over the personas that gave a result), severity, screenshot or `code`, the fix in one line, `[simulated]`. `blocks` first. In idea mode: shared doubts, and personas whose current way is good enough, without severity.
4. `## Persona by persona`: a short profile with its `assumed` details, task result with proof, own obstacles with the same fields, quit point, comment. Name the permission screens they refused and any tool fault. A persona with no result is listed as "no result".
5. `## Fix first`: the fixes from `top_fixes`, each with how to verify it.
6. `## Ask real users`: at most 5 questions about past behavior, each tied to a finding above. Never "Would you...?" or "What would you need...?": people guess wrong about their own future.

A finding cites a rule or phase when one fits; `[simulated]` alone is enough when none does.

### Offer report

`/hardtruth:offer` saves `.hardtruth/reports/offer-YYYY-MM-DD.md` (same-day suffixes `-2`, `-3`):

```
---
module: offer
mode: app
date: 2026-03-02
score: 46
weakest_part: belief
top_fixes: ["Show one real review beside the promise", "Name the result in the store subtitle", "Say the refund rule beside the price"]
---
```

- `mode`: `app` or `idea`. In idea mode `score` is `unknown`.
- `weakest_part`: `result`, `belief`, `time`, `effort`, `price`, `honesty`, `none`, or `unknown` when nothing failed but a `must` check has no answer, by "Weakest part" in `offer.md`.
- `top_fixes`: up to 3 short strings, the weakest part first. An empty list is allowed when nothing failed.
- The offer score never enters `score` or `scores` of an audit. It judges words and first steps, not the business.

Sections, in this order:

1. `## Score`: the number, the weakest part, and one line on why.
2. `## Offer now`: the exact words in the store or landing text, the first screens and the paywall, each with its file or "pasted by the founder". Write "not seen" for a missing one.
3. `## Findings`: as in the other module reports, with the quoted words. Fails first, worst first.
4. `## Better offer`: the three lines beside the old ones, with every open slot listed and how to fill it.
5. `## Fix first`: the fixes from `top_fixes`, each with how to verify it.
6. `## How to test it`: one test that fits the traffic the product has today.

## Module score

Each check in a module reference has a weight: `must` = 3, `should` = 2, `nice` = 1 (store-review: `likely` = 3, `possible` = 2, `polish` = 1).

- Skip checks that do not apply (for example Sign in with Apple when the app has no third-party login).
- `score = round(100 × (sum of weights that pass) ÷ (sum of weights that pass or fail))`. Unknown checks are left out of both sums and listed.
- When more than half the applying weight is `unknown`, the score is `unknown`: say which answers would settle it.

In a full audit, the front matter also gets `score` (the mean of the module scores that are numbers, rounded) and `scores: {growth: 58, store_review: 81, ios_quality: unknown}`.

## Language

Write the report in the language the user writes in. Keep headings, front matter keys, check IDs and source tags in English: other skills read them.

## Full audit

`/hardtruth:audit` writes one file in `.hardtruth/audits/` with the phase report and the module reports together.

- Front matter: every phase key, plus `score` and `scores` (see "Module score"), on one line each. A module that did not run is left out of `scores`; a module that ran with an unknown score is written `unknown`:

```
---
date: 2026-03-02
phase: 3
gate_before_passed: false
primary_channel: tiktok-organic
metrics: {users: 140, mrr_usd: 90, trial_to_paid: unknown}
next_actions: ["Post 2 TikToks a day in one format", "Add Sign in with Apple", "Call 5 users who cancelled"]
score: 61
scores: {growth: 52, store_review: 70, ios_quality: unknown}
---
```
- Sections: the phase sections in their order (without the footer), then one section per module that ran, `## Growth`, `## Store review`, `## iOS quality`, each holding that module's sections (`Score`, `Findings`, `Fix first`, and growth's `Four ways to reach people`, `Starter Story match`, `Channel research`, `Verdict`) as `###` headings. Then `## Score`: the total, each module score, and every `likely` store-review fail by ID, even when the total is high. The footer line stays last.
