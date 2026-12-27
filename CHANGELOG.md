# Changelog

All notable changes are listed here. Versions follow [Semantic Versioning](https://semver.org).

## [Unreleased]

## [0.2.0] - 2026-12-27

- `/hardtruth:offer`: 18 checks on the promise itself (result, belief, time, effort, price and risk, honesty), the weakest part, and a better store line, first screen line and paywall line from true facts. Works on a pitch too. Its score stays out of the audit score. Inspired by Alex Hormozi's free lessons.
- `/hardtruth:growth` shows a table of the four ways to reach people in the last 14 days.
- `/hardtruth:weekly` tracks a sixth number, `outreach`. An older `weekly.csv` gets the new column; old rows stay empty.
- `/hardtruth:personas`: 3, 5 or 10 made-up users from your audience try the running app one by one. The report shows where they got stuck or quit, with screenshots, a score from task results, and questions for real users. The first persona runs alone and shows the token cost.
- Idea mode for `/hardtruth:personas`: with no app yet, the personas read your pitch and say what they think it is, what they expect, what they use today and what they doubt. No score, and never proof of demand.
- New source tag `[simulated]` for findings from made-up users.
- `/hardtruth:interview` also reads the questions from the newest personas report.

## [0.1.0]

First public release.

- `/hardtruth:audit`: runs every module in order and writes one report with a score.
- `/hardtruth:phase`: the growth phase (0 to 8) against a playbook from 207 founder interviews.
- `/hardtruth:growth`: marketability, real marketing effort, similar founder stories, optional channel research.
- `/hardtruth:store-review`: 53 App Store and Google Play rejection checks with rule numbers.
- `/hardtruth:ios-quality`: 113 iOS quality checks inspired by "A Best-in-Class iOS App".
- `/hardtruth:check`, `/hardtruth:progress`, `/hardtruth:weekly`, `/hardtruth:interview`, `/hardtruth:card`.
- Plan guard: every plan written in plan mode gets a short fit check against your phase.
- Benchmarks from public subscription reports, resources and launch templates.
- claude.ai skill zip with all modules.
