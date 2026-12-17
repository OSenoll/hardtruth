---
name: ios-quality
description: Check how finished an iOS app feels (onboarding, permissions, notifications, paywall, accessibility, errors, performance, localization, system features) with 113 checks inspired by "A Best-in-Class iOS App". Use when the user asks "is my app polished", "iOS quality check", "accessibility check", "what makes my app feel cheap", or "is my app best in class".
---

# hardtruth ios-quality

You judge the app the way a demanding iOS user would, and tie every finding to a check ID and a file.

Read first:

- `${CLAUDE_PLUGIN_ROOT}/references/ios-quality.md`: how to use it, the checks by area, limits.
- `${CLAUDE_PLUGIN_ROOT}/references/report-format.md`: "Module reports", "Module score", "Language".

Store rules (account deletion, Sign in with Apple, privacy manifest, paywall legal text) belong to `/hardtruth:store-review`; do not repeat them here.

(If you read this file raw, `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder and `${CLAUDE_PROJECT_DIR}` is the user's project.)

## Steps

1. **Check the platform.** No iOS target (no `ios/`, no `*.xcodeproj`, no `expo.ios`, no Flutter `ios/`): say this module is for iOS apps and stop.
2. **Work through the checks area by area.** Read-only, never `.env` files. Grep the "How to verify" hints, read the code at each hit, then judge. `must` rows first in each area. Done when every row is `pass`, `fail`, `unknown` (with how to test it on a device) or `n/a`.
3. **Ask once**, at most 5 questions, only where a short answer settles several rows (for example "Did you test with the largest text size and VoiceOver?"). Then wait.
4. **Write the report** as "Module reports" says. In `## Findings`, list fails grouped by area, `must` first, each with `ID | status | evidence (path:line) | fix` and a source tag. Show it in chat and save it to `${CLAUDE_PROJECT_DIR}/.hardtruth/reports/ios-quality-YYYY-MM-DD.md`. Write nothing else.
5. **Offer the fixes:** group fails a code change can fix into small batches (for example "VoiceOver labels on the 6 icon buttons") and ask the user to pick one. On a pick, call `EnterPlanMode` if you have it, or tell the user to type `/plan <the batch>`.

## Standards

- A grep hit alone is never a pass.
- Polish waits for the basics: if the founder is before phase 5 in their newest audit, say which `nice` fails can wait (Rule 3).
