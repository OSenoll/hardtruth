# Plan guard: verification

- **Date:** 2026-12-14
- **Claude Code:** 2.1.341
- **Method:** headless runs (`claude -p --permission-mode plan --plugin-dir . --model sonnet --output-format stream-json`) in a scratch git repo with one audit file in `.hardtruth/audits/`. A stub `check` skill told Claude what to append.

## What was seen

| Run | Hook | Result |
|---|---|---|
| 1 | PreToolUse on `ExitPlanMode` only | No `ExitPlanMode` tool in `-p` mode (Claude searched for it and found nothing). The deny path cannot be tested headless. |
| 2 | Spike: PostToolUse on plan-file write | Claude wrote the plan to `~/.claude/plans/…`, got the context, appended the section with one Bash call. |
| 3 | Real plugin hooks, product plan ("settings screen") | Plan written, Claude read `skills/check/SKILL.md`, appended `## hardtruth check` + phase line. |
| 4 | Real plugin hooks, README typo plan | Claude appended `## hardtruth check: skipped (not product direction)`. One extra tool call. |

## What shipped

Both hooks, in this order of effect:

1. **PostToolUse on `Write|Edit`** (`plan-guard.sh post`): when the written file is under `.claude/plans/` and has no `## hardtruth check` line, Claude gets the check request before it shows the plan. Verified headless (runs 3 and 4).
2. **PreToolUse on `ExitPlanMode`** (`plan-guard.sh`): safety net for plans written elsewhere (custom plans directory) or when Claude ignores the first request. It denies at most once per session and plan file, passes when the plan text or the plan file has the marker, and stays quiet when the input carries no plan text, so it can never keep the user in plan mode.

## Open

- The PreToolUse deny path in an **interactive** session is not verified yet: does the plan dialog wait for the hook, and does Claude stay in plan mode after the deny? Test: run `claude --plugin-dir <this repo>` in a project with an audit, switch to plan mode, ask for a plan in a custom plans directory or tell Claude not to add the section, and watch the deny round.
- Plans in a custom `plansDirectory` are caught only by the safety net.
