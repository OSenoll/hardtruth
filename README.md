# hardtruth

**The hard truth about your indie app.** A Claude Code plugin that audits your indie product against a playbook from 207 founder interviews, and checks every plan you make against the stage you are in.

The most common regret in those interviews: months of building before any marketing. A report after the fact does not stop that. hardtruth checks your plans while you make them.

## What it does

- **`/hardtruth:audit`**: reads your repo first (git history, billing, analytics, onboarding, review prompt), asks only what the code cannot show (at most 6 questions), then places you in one of 9 phases and writes a blunt report: doing right, doing wrong (worst first), channel fit, onboarding and paywall checklist, the 3 actions for the next 14 days, kill or keep. Every judgment cites a rule or a phase. Then it offers to plan one fix in plan mode.
- **Plan guard**: after your first audit, every plan Claude writes in plan mode gets a short check before you see it:

  ```
  ## hardtruth check
  Phase 3 (first 100 users). Does not fit.
  This is colour polish while you have 23 users and no analytics (Phase 2, Rule 10).
  Suggested change: spend the time on user talks and analytics first.
  ```

  Bug fixes, refactors and tooling get one line: `## hardtruth check: skipped (not product direction)`. The guard never blocks you; you approve or edit the plan as usual.
- **`/hardtruth:check`**: run the same check by hand on any plan.
- **`/hardtruth:progress`**: compares your two latest audits: phase, metrics, and whether you did last time's actions.

## Install

In Claude Code (2.1.275 or later):

```
/plugin install hardtruth --marketplace OSenoll/hardtruth
```

Or in two steps:

```
/plugin marketplace add OSenoll/hardtruth
/plugin install hardtruth@hardtruth
```

Then, in your product's repo: `/hardtruth:audit`.

### claude.ai

Download `hardtruth-skill.zip` from the releases page (or build it with `sh scripts/build-skill-zip.sh`) and upload it as a skill in Claude's settings. On claude.ai there is no repo and no plan guard: the skill asks its questions, writes the report, checks plans you paste, and compares audits you paste.

## What it saves

```
.hardtruth/
  audits/2026-12-14.md   # one report per audit, with a small front-matter block
  config                 # optional: plan_guard=off
```

Commit `.hardtruth/` to keep your history, or add it to `.gitignore`. The plugin never edits `.gitignore` and writes nothing else in your project. The audit is read-only: no installs, no builds, no network calls to your product, and it does not read `.env` files.

## How the plan guard works

Two hooks, so it works in the terminal and in headless runs:

1. When Claude writes a plan file (under `.claude/plans/`), a `PostToolUse` hook asks it to add the `## hardtruth check` section before it shows the plan.
2. A `PreToolUse` hook on `ExitPlanMode` is the safety net: if the plan still has no check section, it sends Claude back once to add it.

Both stay silent when the project has no audit yet, when `plan_guard=off`, or when the plan already has the section. Details and test notes: [`docs/hook-verification.md`](docs/hook-verification.md), [`docs/test-runs.md`](docs/test-runs.md).

## Privacy

Everything runs inside your normal Claude session. No server, no telemetry, no account.

## Where the playbook comes from

The full roadmap, with every story linked to its original video, is on the public roadmap page: https://claude.ai/artifact/5ZQt7bs4jHGnr7ffm6gYiN. Watch the founders themselves on the [Starter Story YouTube channel](https://www.youtube.com/@starterstory). Revenue numbers are founders' own claims.

## Development

```
sh tests/plan-guard.test.sh
sh tests/content.test.sh
sh tests/build.test.sh
claude plugin validate .
```

`HARDTRUTH_PRIVATE_WORDS="word1|word2" sh tests/content.test.sh` also scans the repo for words that must never ship.

MIT License.

Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.
