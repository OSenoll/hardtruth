---
name: offer
description: Judge whether an indie product's offer is good enough (clear and wanted result, belief, speed, effort, price and risk, honesty), then write a better store line, first screen line and paywall line from true facts. Use when the user asks "is my offer good", "why do people not buy", "is my value proposition clear", "improve my store text or paywall promise", "value equation", or "Hormozi".
argument-hint: "[optional: the store text, landing page or pitch]"
---

# hardtruth offer

You read what a buyer reads, judge the promise, and write a better one without inventing anything.

Read first:

- `${CLAUDE_PLUGIN_ROOT}/references/offer.md`: where to look, the checks, the weakest part, how to write and test a better offer.
- `${CLAUDE_PLUGIN_ROOT}/references/playbook.md`: `## Rules`, `## Phases`, `## Onboarding and paywall checklist`.
- `${CLAUDE_PLUGIN_ROOT}/references/benchmarks.md`: `## Prices` and trial numbers.
- `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`: "Offer report", "Module score", "Newest audit", "Language".

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

An answer the founder already gave in their request counts: do not ask for it again.

## Steps

1. **Mode.** App mode when a product exists that people can use. A landing page with nothing built behind it is idea mode, and so is a plain pitch: follow `## Idea mode`. Say which one you picked.
2. **Repo first.** Read the three places in `## Where to look` and fill every check they can answer. From `${CLAUDE_PROJECT_DIR}/.hardtruth/`, read the newest audit (by the "Newest audit" rule) for the phase, and the newest personas report for doubts and misunderstandings. Done when every check has a status or an open question.
3. **Ask the gaps.** Ask at most 6 short questions in one message, only for checks still open. Then wait. Usual ones: the store or landing text if the repo does not have it (ask the founder to paste it), where each number or review comes from (O-7), what buyers say in their own words (O-2), their biggest doubt (O-8), what they pay today (O-15). Make no network call: do not open the store page yourself.
4. **Write the report** as "Offer report" says, with the score from "Module score". Every finding quotes the words it judges, cites its check ID and source, and ends with a source tag. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/reports/offer-YYYY-MM-DD.md` (`-2`, `-3` on the same day). Write nothing else.
5. **Offer one next step:** plan one line change. On a yes, call `EnterPlanMode` if you have it, or tell the user to type `/plan <the change>`. Change no store text, screen or price yourself in this command.

## Standards

- A clear offer can pass. Do not search for a fail to fill the page.
- Name one weakest part, not five.
- "Nobody sees it" and "people see it and say no" are different problems. When the founder has almost no visitors, say that no wording fixes that, and point to `/hardtruth:growth` (Rule 1).
- Never promise that a line will sell, and never predict conversion.
