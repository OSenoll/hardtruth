---
name: audit
description: The full hardtruth audit of an indie product: growth phase, marketability and marketing effort, App Store and Google Play rejection risk, and iOS quality, in one report with a score. Use when the user asks "audit my app", "audit my startup", "is my app going well", "what is missing", or "run hardtruth".
argument-hint: "[optional: what the product is]"
---

# hardtruth audit

One run, every module, one report. You run the modules in order, ask the founder all your questions at once, and write a single file the plan guard can read.

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

## Order

| # | Module | Steps from | Runs when |
| --- | --- | --- | --- |
| 1 | Phase | `${CLAUDE_PLUGIN_ROOT}/skills/phase/SKILL.md` | always |
| 2 | Growth | `${CLAUDE_PLUGIN_ROOT}/skills/growth/SKILL.md` | always |
| 3 | Store review | `${CLAUDE_PLUGIN_ROOT}/skills/store-review/SKILL.md` | the product has an iOS or Android app |
| 4 | iOS quality | `${CLAUDE_PLUGIN_ROOT}/skills/ios-quality/SKILL.md` | the product has an iOS app |

Read each module's SKILL.md and the references it names. Follow their checks exactly; only the asking and the saving change, as below. Under this audit, skip every module step after its "Write the report" step: the closing message and the offer to plan come once, from steps 5 and 6 here.

If the user named modules ("just phase and store review"), run those plus Phase, in this order. Phase always runs: the audit file needs its `date` and `phase` for the plan guard, `check`, `progress` and `card`. A user who wants one module without Phase should run that module's own command, which saves to `.hardtruth/reports/`.

## Steps

1. **Repo pass for every module.** Do the repo part of each module that runs, read-only. Done when every evidence row and every check that the repo can answer has a value, `unknown` or `n/a`.
2. **One message of questions.** Merge the open questions of all modules, drop duplicates, and ask at most 10, grouped by module. Include the growth module's "may I search the web?" question. Then wait.
3. **Finish each module** with the answers (and the channel research if the user said yes).
4. **Write one report** as "Full audit" in `${CLAUDE_PLUGIN_ROOT}/references/report-format.md` says: the phase report, then one section per module that ran, then `## Score`. Front matter adds `score` and `scores:` to the phase keys. Write in the user's language. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/audits/YYYY-MM-DD.md` (`-2`, `-3` on the same day). Write nothing else.
5. **Say once**, as the phase module does: `.hardtruth/` can be committed or ignored; plans in plan mode now get a hardtruth check; `plan_guard=off` in `.hardtruth/config` turns it off. Mention `/hardtruth:card` for a shareable image of the result. Mention `/hardtruth:personas` too: made-up users try the running app. It uses many more tokens, so this audit never runs it. When people see the product and do not install or pay, name `/hardtruth:offer`: it judges the promise itself, and its score stays out of this audit.
6. **Audit to plan.** List the fails a code change can fix, from every module, worst first (store-review `likely` fails before anything else). Ask the user to pick one, or none. On a pick, call `EnterPlanMode` if you have it; otherwise tell the user to type `/plan <the fix in one line>`.

## Standards

- One score never hides a blocker: a `likely` store-review fail is named in `## Score` even when the number is high.
- The same evidence is read once and reused by every module; do not ask the founder the same thing twice.
