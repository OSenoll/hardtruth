---
name: check
description: Check a plan against the founder's current phase from their last hardtruth audit. Use when the hardtruth plan guard asks for it, or the user asks "does this plan fit my stage" or "check my plan".
argument-hint: "[optional: path to a plan file, or paste the plan]"
---

# hardtruth check

If you are reading this file directly: `${CLAUDE_PLUGIN_ROOT}` is the folder two levels above it, and `${CLAUDE_PROJECT_DIR}` is the project root.

A plan check is short. It tells the founder whether this plan moves them through their current phase, and it never blocks them.

## Steps

1. **Find the plan.** In order: the plan file named in the hook message, a path in the arguments, the plan in the current plan mode, a plan the user pasted.
2. **Find the phase.** Pick the newest valid audit in `${CLAUDE_PROJECT_DIR}/.hardtruth/audits/` by the "Newest audit" rule in `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`, and read its front matter (`phase`, `gate_before_passed`, `primary_channel`, `next_actions`). A file without `date` and `phase` is not an audit; never guess a phase from prose. With no valid audit, append the skip line below with `(no audit yet, run /hardtruth:audit)` after it, and stop.
3. **Classify the plan.** Product direction means it changes what users get, how they find the product, or how they pay. Bug fixes, refactors, tooling, tests and docs are not product direction: append only `## hardtruth check: skipped (not product direction)` and stop.
4. **Judge the fit** with `${CLAUDE_PLUGIN_ROOT}/references/playbook.md`: the current phase's do / don't list and gate, and the rules. Ask: does this plan help pass the current gate, or one of the audit's `next_actions`?
5. **Append the section** to the end of the plan file (or show it under a pasted plan), in exactly this shape, at most 4 lines:

```
## hardtruth check
Phase <N> (<phase name>). <Fits | Does not fit | Partly fits>.
<one-line reason citing (Rule N) or (Phase N)>
Suggested change: <one concrete change, or "none">
```

Then continue what you were doing (for example, call `ExitPlanMode` again). Leave the rest of the plan exactly as it is; the founder decides.

## Example

```
## hardtruth check
Phase 3 (first 100 users). Does not fit.
This adds a feature while you have 12 users and no working channel (Rule 1, Phase 3 gate).
Suggested change: ship it as is and spend the next 2 days on the TikTok format from your last audit.
```
