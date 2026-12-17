---
name: progress
description: Compare the two latest hardtruth audits to show whether the product is moving forward. Use when the user asks "is it going well", "am I making progress", or "compare with my last audit".
---

# hardtruth progress

Show what changed between the two newest audits, plainly. Write no files.

## Steps

1. **Load two audits.** List `${CLAUDE_PROJECT_DIR}/.hardtruth/audits/` and pick the two newest valid audits by the "Newest audit" rule in `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`. With fewer than two valid audits (missing file, or a front matter without `date` and `phase`), say that progress needs two audits, offer `/hardtruth:audit`, and stop.
2. **Compare** with `${CLAUDE_PLUGIN_ROOT}/references/playbook.md` at hand:
   - phase and gate: moved forward, same, or back;
   - each metric (`users`, `mrr_usd`, `trial_to_paid`): old, new, change; `unknown` stays `unknown`;
   - primary channel: same or changed (a changed channel is a finding: Rule 6);
   - each of the older audit's `next_actions`: done, not done, or unclear. Use the repo (`git log --since=<older date>`) first; for the rest, ask the founder in one message.
3. **Print the result:** a short table, then one verdict line ("Moving: phase 3 to 4" or "Stuck in phase 3 for 5 weeks: the channel action was not done"), citing `(Rule N)` or `(Phase N)`. If the founder is stuck, name the one action that matters most next.
