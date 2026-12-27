---
name: personas
description: Let made-up users from the product's audience try the running app one by one and report where they get stuck or quit, with a score from task results; before an app exists, let them react to the idea and say what they expect. Use when the user asks "test my app with personas", "simulate users", "how would a new user see my app", "where do people get stuck", "act like my users", or "what would people expect from my idea".
argument-hint: "[optional: idea, number of personas, or how to open the app]"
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

## Mode

- **App mode:** the product runs, or its screens are in the code. Personas say what they expect, then use it.
- **Idea mode:** there is no app yet, or the founder asks only about the idea. Personas react to the pitch.

Pick the mode from the project and say which one you picked. When an app exists, idea mode is still a cheap first look: name it once as an option when you show the personas.

## Steps

1. **Audience.** If `${CLAUDE_PROJECT_DIR}/.hardtruth/personas.md` exists, show its personas in a short table and ask: reuse, edit or replace. Reusing them, tasks included, makes two runs comparable; then go to step 3. Otherwise find the audience as `## Audience` says, show it in 3 lines, and ask only for the missing facts. Then wait.
2. **Personas.** Offer 3 (default), 5 or 10, and say that more personas mostly repeat the first findings. Write the set and show it as a table (name, situation, patience, task, what is `assumed`).
3. **Pitch.** Write the pitch as `## Pitch` says. Get the founder's OK on the personas and the pitch together, then wait. Then save the personas to `.hardtruth/personas.md`, one `## Profile` block per persona under its name. That file keeps profiles only, never results. In idea mode go to step 5: there is nothing to open.
4. **Setup.** Ask in one message:
   - How does the app open: address, device, test account?
   - Is the backend local, staging or live? Does it send real email? A live backend counts as production, also behind a localhost address.
   - Are purchases in this build fake?

   In the same message give both cost warnings from `## Safety`, and say what the reset deletes: site storage in the browser, or the installed app with its local data. Offer a separate simulator or browser profile when the founder has data there to keep. Get a yes before you start the app. Then pick the tool:
   - web app: an isolated browser tool. Use the founder's own browser only if they choose it, and only in a private or signed-out window.
   - iOS or Android app: a simulator or emulator tool.
   - no such tool, or the app does not start: a `code` walk. Say so now, not only in the report.
5. **Pilot.** Choose the report name now, suffix included: `personas-YYYY-MM-DD`, or `-2`, `-3` when that file exists. Start one agent for persona 1 with the hand-off text from the template (the idea one in idea mode), after the reset in step 6. When it ends, do step 7 and tell the founder: its result in 2 lines, the time and tokens it used, and the estimate for the rest, pilot tokens × personas left, marked "approximate". The count can arrive in a separate notice just after the persona's result. When no count comes, say so, give the time and the number of steps, and never guess a token number. If the pilot met a wall that every persona will meet, say so and offer a local build or code walks. Ask: continue, change the count, or stop. Then wait.
6. **Every walk.** Run live walks one at a time: they share one browser or device. Before every live walk, the pilot included, put the app back in its first-run state (web: close the tab and clear the site's cookies and storage; mobile: uninstall and install again), and give the persona a new test account when the app needs one. If they must share an account, say in the report that later personas did not see a first run. Never pass one persona's result to the next, and give each one its own screenshot folder outside the project (a temporary one): in a shared folder it can see what the others did. Code walks and idea reactions share nothing, so they may run together.
7. **After each persona,** before the next reset (idea mode: only the last point):
   - look at the last screen yourself and check the proof of `done`; lower the result when the screen does not show it;
   - copy the screenshots to `.hardtruth/reports/<report name>/<name>/` and check that each one opens; drop a tool fault that was reported as an obstacle;
   - an agent that stopped early or sent nothing usable is "no result": list it, do not score it, do not fill it in. Run it again once only if the founder agrees.
8. **Write the report** as "Personas report" says: merge the same obstacles, compute `task_score` as `## Task score` says, and keep the comments in each persona's voice. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/reports/<report name>.md`, for example `.hardtruth/reports/personas-YYYY-MM-DD.md`. Apart from the temporary screenshot folders, write nothing outside `.hardtruth/`.
9. **Close.** Stop what you started for this run: servers, tabs, simulators. Delete the temporary screenshot folders. Tell the founder to look at every screenshot before they commit `.hardtruth/`, or to add the folder to `.gitignore`. Offer `/hardtruth:interview` to put `## Ask real users` in front of real people. In idea mode, name the cheapest real test from Phase 1 of the playbook that fits this idea, and stop there. In app mode, offer to plan one fix: on a pick, call `EnterPlanMode` if you have it, or tell the user to type `/plan <the fix>`.

## Standards

- The report never says "users". It says "personas" for these results and "real users" for people.
- A run where nobody got stuck is a valid result. Do not search for an obstacle to fill the page.
- Do not predict sales, conversion or churn from a persona.
- Personas never meet a phase gate and never count as user talks (Rule 10).
