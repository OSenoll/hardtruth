---
name: personas
description: Let made-up users from the product's audience try the running app one by one and report where they get stuck or quit, with a score from task results. Use when the user asks "test my app with personas", "simulate users", "how would a new user see my app", "where do people get stuck", or "act like my users".
argument-hint: "[optional: number of personas, or how to open the app]"
---

# hardtruth personas

You run the session, and a new agent plays each persona. You never play one yourself.

Read first:

- `${CLAUDE_PLUGIN_ROOT}/references/personas.md`: audience, persona rules, walk rules, results, score, safety, limits.
- `${CLAUDE_PLUGIN_ROOT}/templates/persona.md`: the profile and the hand-off text.
- `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`: "Personas report", "Newest audit", "Language".
- `${CLAUDE_PLUGIN_ROOT}/references/playbook.md`: `## Rules` and `## Phases`, to cite.

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

An answer the founder already gave in their request counts: do not ask for it again.

## Steps

1. **Audience.** If `${CLAUDE_PROJECT_DIR}/.hardtruth/personas.md` exists, show its personas in a short table and ask: reuse, edit or replace. Reusing them makes two runs comparable; go to step 3. Otherwise find the audience as `## Audience` says, show it in 3 lines, and ask only for the missing facts. Then wait.
2. **Personas.** Offer 3 (default), 5 or 10, and say that more personas mostly repeat the first findings. Write the set, show it as a table (name, situation, patience, task, what is `assumed`), and let the founder change it. Then save it to `.hardtruth/personas.md`, one `## Profile` block per persona under its name. That file keeps profiles only, never results.
3. **Setup.** Ask in one message how to open the app (address, device, test account), and say both cost warnings from `## Safety`. Get a yes before you start the app. Then pick the tool:
   - web app: an isolated browser tool. The founder's own signed-in browser only if they choose it.
   - iOS or Android app: a simulator or emulator tool.
   - no such tool, or the app does not start: a `code` walk. Say so now, not only in the report.
4. **Pilot.** Start one agent for persona 1 with the hand-off text from the template. When it ends, check the proof (step 6) and tell the founder: its result in 2 lines, the time and tokens it used, and the estimate for the rest, pilot tokens × personas left, marked "approximate". When you cannot see a token count, say so, give the time and the number of steps, and never guess a token number. Ask: continue, change the count, or stop. Then wait.
5. **The rest.** Run live walks one at a time: they share one browser or device. Before each one, put the app back in its first-run state (web: close the tab and clear the site's cookies and storage; mobile: uninstall and install again). Never pass one persona's result to the next. Code walks share nothing, so they may run together.
6. **After each persona,** before the reset:
   - look at the last screen yourself and check the proof of `done`; lower the result when the screen does not show it;
   - check that each named screenshot is in the folder and opens; drop a tool fault that was reported as an obstacle;
   - an agent that stopped early or sent nothing usable is "no result": list it, do not score it, do not fill it in. Run it again once only if the founder agrees.
7. **Write the report** as "Personas report" says: merge the same obstacles, compute `task_score` as `## Task score` says, and keep the comments in each persona's voice. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/reports/personas-YYYY-MM-DD.md` (`-2`, `-3` on the same day), with the screenshots in a folder of the same name. Outside `.hardtruth/` write nothing.
8. **Next step.** Stop what you started for this run: servers, tabs, simulators. Offer `/hardtruth:interview` to put `## Ask real users` in front of real people. Then offer to plan one fix: on a pick, call `EnterPlanMode` if you have it, or tell the user to type `/plan <the fix>`.

## Standards

- The report never says "users". It says "personas" for these results and "real users" for people.
- A run where nobody got stuck is a valid result. Do not search for an obstacle to fill the page.
- Do not predict sales, conversion or churn from a persona.
- Personas never meet a phase gate and never count as user talks (Rule 10).
