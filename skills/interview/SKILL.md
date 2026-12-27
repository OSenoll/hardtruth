---
name: interview
description: Write a user interview script for an indie product from what the latest hardtruth audit could not answer. Use when the user says "what should I ask my users", "prepare a user interview", "customer interview questions", or "I have a call with a user".
argument-hint: "[optional: who you are talking to]"
---

# hardtruth interview

Turn the unknowns of the newest audit into a short script that gets facts, not compliments.

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

## Steps

1. **Find the gaps.** Read the newest audit in `${CLAUDE_PROJECT_DIR}/.hardtruth/audits/` (by the "Newest audit" rule in `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`) and any module reports in `.hardtruth/reports/`. Collect every `[unknown]` finding and every failed check that a user could answer. From the newest personas report (by `date` in its front matter, then by suffix), also collect `## Ask real users`: these are guesses from made-up users, so ask about them and never treat them as answers. With no audit and no personas report, ask the founder in one line what they most need to learn.
2. **Ask who** the call is with (a current user, someone who cancelled, a prospect who never tried it), if the user did not say.
3. **Write the script** in `${CLAUDE_PLUGIN_ROOT}/templates/interview.md` shape, at most 10 questions, mapped to the gaps. Question rules:
   - ask about past behavior ("The last time this happened, what did you do?"), never about the future ("Would you use...?");
   - no question that names your solution before the person describes the problem;
   - ask what they already tried and what it cost them (money, time);
   - end with a request that costs them something small: a second call, an intro, a pre-order, a review.
4. **Save** to `${CLAUDE_PROJECT_DIR}/.hardtruth/interviews/YYYY-MM-DD.md` and show it in chat. After the call, offer to read the founder's notes and mark which unknowns are now answered (Rule 10).
