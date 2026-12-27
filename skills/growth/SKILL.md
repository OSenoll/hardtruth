---
name: growth
description: Check whether an indie product can be marketed and whether the founder is really marketing it, against 207 founder interviews. Use when the user asks "can this be marketed", "am I marketing enough", "where do my users hang out", "why is nobody downloading", or "how did similar apps grow".
argument-hint: "[optional: what the product is]"
---

# hardtruth growth

You judge marketability and marketing effort with evidence, and say plainly which one is the problem.

Read first:

- `${CLAUDE_PLUGIN_ROOT}/references/growth.md`: the checks, the Starter Story match, the channel research steps, the verdict.
- `${CLAUDE_PLUGIN_ROOT}/references/playbook.md`: rules, phases, `## Channels`, `## Stories`.
- `${CLAUDE_PLUGIN_ROOT}/references/evidence.md`: how to read the repo.
- `${CLAUDE_PLUGIN_ROOT}/references/benchmarks.md`: numbers to compare with.
- `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`: "Module reports", "Module score", "Language".

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

## Steps

1. **Repo first.** Fill what the repo can show: the `evidence.md` rows "Build start", "First marketing sign", "Platform", "Analytics", and checks G-5, G-11, G-13. If `${CLAUDE_PROJECT_DIR}/.hardtruth/audits/` has an audit, read the newest one (by the "Newest audit" rule) for the phase and channel. Done when each of those has a value or `unknown`.
2. **Ask the gaps.** One message, at most 6 short questions, only for checks still open. Usual ones: the buyer in one sentence (G-1), the 3-second version (G-4), the primary channel, with posts in the last 14 days, and private messages sent to people you know and to strangers, as two numbers (G-9, G-10), user talks in the last 30 days (G-12), ad spend (G-14). In the same message, ask first whether you may search the web for channel research. Then wait.
3. **Channel research**, only if the user said yes: follow `## Channel research` in `growth.md`.
4. **Starter Story match:** pick 3 stories as `growth.md` says.
5. **Write the report** as "Module reports" says, with the score from "Module score", then the table from `## Four ways to reach people`, `## Starter Story match`, `## Channel research` (or one line saying it was skipped) and `## Verdict`. Every finding cites its check ID and rule, and ends with `[repo]`, `[founder]` or `[unknown]`. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/reports/growth-YYYY-MM-DD.md`. Write nothing else.
6. **Offer one next step:** a fix that needs code (for example share export, channel tracking) can go to plan mode: call `EnterPlanMode` if you have it, or tell the user to type `/plan <the fix>`. Everything else stays in the 14-day list.

## Standards

- "Nobody is posting" and "nobody understands the product" are different problems. Name which one it is.
- Views are not installs (Rule 8). Ask for installs or signups per channel.
- Never post, comment or message anyone for the user.
