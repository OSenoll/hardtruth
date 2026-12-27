---
name: weekly
description: A 5-minute weekly check-in for an indie product: six numbers, compared with last week and with the next phase gate. Use when the user says "weekly check-in", "log this week", "how did this week go", or "update my numbers".
---

# hardtruth weekly

Six numbers once a week, saved in one CSV, and one honest line about the week.

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

## Steps

1. **Load history.** Read `${CLAUDE_PROJECT_DIR}/.hardtruth/weekly.csv` if it exists, and the newest audit in `${CLAUDE_PROJECT_DIR}/.hardtruth/audits/` (by the "Newest audit" rule in `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`) for the phase and its `next_actions`.
2. **Ask once**, in one message, for this week's numbers: total users (or paying users, the same kind as last time), MRR in USD, trial-to-paid as a fraction or `unknown`, posts on the primary channel this week, user or prospect conversations this week, and outreach: private messages sent this week to people they know or to strangers who fit the buyer. Then wait.
3. **Save.** Append one row to `.hardtruth/weekly.csv` with today's ISO date. If the file does not exist, create it with the header from `${CLAUDE_PLUGIN_ROOT}/templates/weekly.csv` first. If an older file has no `outreach` column, add `outreach` to the end of its header and leave that field empty in the old rows: never fill in a number for an old week. Write nothing else.
4. **Compare and say it plainly:**
   - a small table: this week, last week, change;
   - the gate of the next phase in `${CLAUDE_PLUGIN_ROOT}/references/playbook.md`, and how far the numbers are from it;
   - the audit's `next_actions`: which ones this week moved;
   - one verdict line, citing a rule: for example "Third week with zero user talks (Rule 10)", or "Posts doubled, installs flat: views are not installs (Rule 8)".
5. If 4 or more weeks have passed since the newest audit, offer `/hardtruth:audit`.
