# hardtruth

**The hard truth about your indie app.** A Claude Code plugin that audits your product the way a blunt advisor would: which growth phase you are really in, whether you are actually marketing it, what App Review will reject, and how finished the app feels. Then it checks every plan you make against the stage you are in.

![animated illustration: hardtruth checking a plan in plan mode](docs/images/plan-guard.gif)

*Animated illustration. The check text is from a real run on the sample web app in `tests/fixtures/toy-repo`.*

The most common regret in 207 founder interviews: months of building before any marketing. A report after the fact does not stop that. hardtruth checks your plans while you make them.

## What it does

| Command | What you get |
| --- | --- |
| `/hardtruth:audit` | The full audit: phase, growth, store review and iOS quality in order, one report, one score. Start here. |
| `/hardtruth:phase` | Your phase (0 to 8) against a playbook from 207 founder interviews: doing right, doing wrong, channel fit, the 3 actions for the next 14 days, kill or keep. |
| `/hardtruth:growth` | Can this be marketed, and are you really marketing it? A marketability score, your real posting and user-talk numbers, the 3 most similar founder stories, and optional research on where your buyers gather. |
| `/hardtruth:offer` | Is the thing you offer good enough to say yes to? 18 checks on your store text, first screens and paywall: is the result clear, is it believable, how soon and how easily does the buyer get it, is saying yes safe. Then a better line for each place, from true facts only. Works on a pitch too. |
| `/hardtruth:store-review` | App Store and Google Play rejection risks found in your code: account deletion, Sign in with Apple, in-app purchase, paywall wording, privacy manifest, permissions, target API level. 53 checks, each with a rule number and a fix. |
| `/hardtruth:ios-quality` | 113 checks for how finished an iOS app feels: onboarding, permissions, notifications, paywall, accessibility, errors, performance, localization, system features. |
| `/hardtruth:check` | Check any plan against your phase by hand. |
| `/hardtruth:progress` | Compare your two latest audits: phase, numbers, and whether you did last time's actions. |
| `/hardtruth:weekly` | Six numbers once a week, compared with last week and with your next phase gate. |
| `/hardtruth:personas` | 3, 5 or 10 made-up users from your audience try your running app one by one. They say what they expect first; then you see where each one got stuck or quit, with screenshots and a score from task results. No app yet? They react to your idea: what they think it is, what they expect, what they doubt. The first one runs alone, so you see the token cost before the rest. It does not replace real users and never proves demand. |
| `/hardtruth:interview` | A user interview script built from what your audit could not answer. |
| `/hardtruth:card` | A shareable image of your result: phase, score, module scores. No product details. |

Every audit finding cites a rule, a phase, a guideline number or a benchmark, and says where it came from: `[repo]` (seen in your code), `[founder]` (you said it) or `[unknown]` (nobody knows yet, and how to find out). Findings from made-up users are marked `[simulated]` and cite a rule only when one fits. The audit reads your repo first and asks only what the code cannot show.

### The plan guard

After your first audit, every plan Claude writes in plan mode gets a short check before you see it:

```
## hardtruth check
Phase 3 (first 100 users). Does not fit.
This is colour polish while you have 23 users and no analytics (Phase 2, Rule 10).
Suggested change: spend the time on user talks and analytics first.
```

Bug fixes, refactors and tooling get one line: `## hardtruth check: skipped (not product direction)`. The guard never blocks you; you approve or edit the plan as usual.

### The score card

![a hardtruth score card](docs/images/card.png)

## See it first

[`examples/`](examples/) has real reports from runs on the sample apps in `tests/fixtures/`: a full audit of an iOS subscription app, a store review of an Android app, a growth report for a Chrome extension, and a phase report for a web app.

## Install

In Claude Code:

```
/plugin marketplace add OSenoll/hardtruth
/plugin install hardtruth@hardtruth
```

Then, in your product's repo: `/hardtruth:audit`. The first run may ask permission to read the plugin's own reference files (the playbook and checklists); allow it. In headless runs (`claude -p`), pass `--add-dir` with the plugin's folder.

### claude.ai

Download `hardtruth-skill.zip` from the [releases page](https://github.com/OSenoll/hardtruth/releases) (or build it with `sh scripts/build-skill-zip.sh`) and upload it as a skill in Claude's settings. On claude.ai there is no repo and no plan guard: share your code, config files, screenshots or store page, and the skill runs the same modules on what you share. `/hardtruth:personas` is not in the zip, because it needs your running app.

## What it saves

```
.hardtruth/
  audits/2026-12-14.md                 # full and phase audits (the plan guard reads these)
  reports/store-review-2026-12-14.md   # a module run on its own
  reports/offer-2026-12-14.md          # /hardtruth:offer
  personas.md                          # the made-up users, reused in the next run
  reports/personas-2026-12-14.md       # their results, screenshots in a folder with the same name
  interviews/2026-12-15.md             # interview scripts
  weekly.csv                           # /hardtruth:weekly numbers
  card.svg                             # /hardtruth:card
  config                               # optional: plan_guard=off
```

Commit `.hardtruth/` to keep your history, or add it to `.gitignore`. The plugin never edits `.gitignore`. Outside `.hardtruth/` it writes one thing: the short `## hardtruth check` section it appends to a plan file in plan mode. `/hardtruth:personas` also uses a temporary screenshot folder and deletes it at the end. Reports are written in the language you use with Claude; headings and IDs stay in English.

## How the plan guard works

Two hooks, so it works in the terminal and in headless runs:

1. When Claude writes a plan file (under `.claude/plans/`), a `PostToolUse` hook asks it to add the `## hardtruth check` section before it shows the plan.
2. A `PreToolUse` hook on `ExitPlanMode` is the safety net: if the plan still has no check section, it sends Claude back once to add it.

Both stay silent when the project has no audit yet, when `plan_guard=off`, or when the plan already has the section. Details: [`docs/hook-verification.md`](docs/hook-verification.md), [`docs/test-runs.md`](docs/test-runs.md).

## Privacy and security

Everything runs inside your normal Claude session: no server, no telemetry, no account. The audit is read-only, never opens `.env` files, and makes no network calls; only the growth module (`/hardtruth:growth`, or inside `/hardtruth:audit`) may search the web, and it asks first. One module does more: `/hardtruth:personas` opens and uses your app, only after you say yes. It uses test accounts, never pays with real money, and resets the app between users, after it tells you what that deletes. Your app may count those visits in its analytics and spend its own API credit. What runs on your machine: [`SECURITY.md`](SECURITY.md).

## Sources

- **Playbook:** 207 [Starter Story](https://www.youtube.com/@starterstory) founder interviews, distilled into 12 rules, 9 phases, channel playbooks and 30 linked stories. The full roadmap with every story linked to its video: https://claude.ai/artifact/5ZQt7bs4jHGnr7ffm6gYiN. Revenue numbers are founders' own claims.
- **Store review:** Apple's App Review Guidelines and Google Play's policies, read 2026-12-17, cited by number.
- **iOS quality:** inspired by [A Best-in-Class iOS App](https://www.swiftjectivec.com/introducing-the-best-in-class-book) by Jordan Morgan, rewritten as checks in our own words. Buy the book.
- **Offer:** inspired by Alex Hormozi's free [offers](https://www.acquisition.com/training/offers4) and [leads](https://www.acquisition.com/training/leads10) lessons, rewritten as checks for small apps in our own words. Not affiliated.
- **Benchmarks:** RevenueCat's State of Subscription Apps 2026 and other public reports, every number with its source.

More links and templates (launch checklist, Product Hunt checklist, interview script): [`resources/`](resources/README.md).

## Development

```
sh tests/plan-guard.test.sh
bash tests/content.test.sh
sh tests/build.test.sh
sh tests/repo.test.sh
sh tests/modules.test.sh
sh tests/card.test.sh
claude plugin validate .
```

`sh tests/e2e/run.sh` runs real audits on the fixture repos (it costs model tokens). How to propose a rule or add a module: [`CONTRIBUTING.md`](CONTRIBUTING.md).

MIT License.

Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.
