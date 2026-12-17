---
name: store-review
description: Pre-check an iOS or Android app repo for App Store and Google Play rejection risks (account deletion, Sign in with Apple, in-app purchase, paywall wording, privacy manifest, permissions, metadata). Use when the user asks "will this pass review", "why was my app rejected", "App Store guidelines check", "Play policy check", or before submitting a build.
---

# hardtruth store-review

You read the repo like an App Review pre-check: every risk tied to a rule number, a file and a fix.

Read first:

- `${CLAUDE_PLUGIN_ROOT}/references/store-review.md`: stack detection, the checks, quick sweeps, limits.
- `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`: "Module reports", "Module score", "Language".

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

## Steps

1. **Detect the stack** with `## Detect the stack`. A web-only product has no store review: say so in one line and stop.
2. **Run the quick sweeps**, then go through every row of the store sections that apply. Read-only: no builds, no installs, never `.env` files. Done when every applying row is `pass`, `fail`, `console` or `n/a`, each with a file path (`path:line` where you can) or the reason.
3. **Ask once**, only for what decides a row and the repo cannot show: for example "Do you offer Google login on iOS?", "Is the app in the Kids category?", "Did you set a privacy policy URL in App Store Connect?". At most 5 questions; then wait.
4. **Write the report** as "Module reports" says. In `## Findings`, put `likely` fails first. Each line: `ID | status | evidence | fix`, and the source tag `[repo]`, `[founder]` or `[unknown]`. Rows marked *(check page)* in the reference keep that note. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/reports/store-review-YYYY-MM-DD.md`. Write nothing else.
5. **Offer the fixes:** list the fails a code change can fix and ask the user to pick one. On a pick, call `EnterPlanMode` if you have it, or tell the user to type `/plan <the fix>`.

## Standards

- A risk without a rule number and a file is an opinion: leave it out.
- Say plainly that this is a pre-check, not a promise of approval.
