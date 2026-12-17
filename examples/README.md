# Examples

Real, unedited reports from `sh tests/e2e/run.sh` on 2026-12-17 (Claude Code 2.1.341, model Sonnet, headless). The apps are small sample repos in `tests/fixtures/` with problems planted on purpose; they are not real products. A headless run cannot reply to questions, so the founder's answers were given in the prompt (see `tests/e2e/run.sh`).

| Report | Command | Sample app |
| --- | --- | --- |
| [full-audit-ios-subscription-app.md](full-audit-ios-subscription-app.md) | `/hardtruth:audit` | SleepTide: Expo iPhone app, subscription with a trial, Google login, no account deletion, no restore button. |
| [store-review-android-app.md](store-review-android-app.md) | `/hardtruth:store-review` | Trailmark: Android hiking app with an old target API and sensitive permissions. |
| [growth-chrome-extension.md](growth-chrome-extension.md) | `/hardtruth:growth` | TabNap: Chrome extension, one-time unlock, one Hacker News post three months ago. |
| [phase-web-app.md](phase-web-app.md) | `/hardtruth:phase` | FocusJar: web app on Stripe, 23 paying users, last month spent on dark mode. |
