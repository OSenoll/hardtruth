---
module: growth
date: 2026-12-17
score: 41
top_fixes: ["Post 10 times in 14 days in one format on one channel", "Message the 14 payers and hold 5 user talks", "Show the real memory number in the popup and fix the alarms permission"]
---

## Score
41 of 100. Marketability passes. Marketing reality fails. Nobody is posting. The product is not the problem.

## Findings
Fails first, worst first.

- **G-10 fail.** 0 posts in the last 14 days. The only post is one Hacker News post 3 months ago [founder]. Target: 10 posts or 50 direct contacts in 14 days (Rule 11).
- **G-9 fail.** No primary channel and no repeatable format [founder]. One post in 3 months is not a channel. Pick one channel and one format (Rule 6).
- **G-12 fail.** 0 user talks in the last 30 days [founder]. Target: 5. Start with the 14 payers (Rule 10).
- **G-5 fail.** No share code in the repo: no export, no share button, no `navigator.share` [repo]. The popup shows "Saved 0 MB today" as fixed text, so no result exists to share. Add a share image of the memory number (Channels).
- **G-13 fail.** No analytics, no UTM handling, no source question in the repo [repo]. You cannot say where the 600 installs came from. Views are not installs (Rule 8).
- **G-2 unknown.** You named the buyer but no places where they gather [unknown]. Name 2 places with recent activity. Web research was declined.
- **G-3 unknown.** No competitor list [unknown]. List 3 paid competitors and their prices. Check Chrome's own built-in tab sleep, because it is free.
- **G-6 unknown.** $9 one-time unlock [repo]. The benchmarks cover mobile subscriptions, not extensions. Compare with the 3 competitors from G-3 [unknown].
- **G-8 unknown.** No git history in this folder [repo]. Build start and first marketing sign are not known. Find the first commit date, or tell me.
- **G-11 unknown.** No landing page or store link in the repo [repo]. 600 installs suggest a Chrome Web Store listing [founder]. Open it as a stranger and check for a clear next step.
- **G-1 pass.** "Developers and researchers with 50+ tabs open" names a person and a moment (Rule 2) [founder].
- **G-4 pass.** "Memory drops from 4 GB to 900 MB" is visual and concrete (Rule 6) [founder]. Warning: see the repo notes below.
- **G-14 pass.** No ads (Rule 7) [founder].
- **G-7 pass.** "TabNap" is one plain word that you can spell after hearing it once [repo].
- **G-15 n/a.** No first channel works yet.

Repo notes that touch your hook (G-4, Rule 9). They apply only if the shipped build matches this folder:

- `manifest.json` has no `"alarms"` permission. `chrome.alarms?.create` in `background.js` then does nothing, and the `?.` hides the error. Tabs may never go to sleep [repo].
- `popup.html` shows "Saved 0 MB today" as fixed text. No script sets the number. The 4 GB to 900 MB moment is not in the product [repo].
- The unlock link is `https://buy.stripe.com/test_example`, a test link [repo]. 14 paid unlocks say a real link exists elsewhere. Check that the shipped build uses it.

## Fix first
1. **Post 10 times in 14 days, one channel, one format.** Verify: 10 posts are public, each with one tracked link.
2. **Message the 14 payers and hold 5 talks.** Ask: why did you install, why did you pay, what almost stopped you. Verify: 5 talks, top 3 reasons written down.
3. **Show the real memory number in the popup, fix the `alarms` permission, add a share button.** Verify: the popup shows a true number after tabs sleep. One tap shares it as an image. This needs code: use plan mode.

## Starter Story match
The playbook has no Chrome extension story. These 3 are the closest by buyer, category and model.

- **Cut Coach (story 16)**: a niche app. Videos with 200 to 500 views brought 10 to 15 downloads a day. DMs to small creators grew it. Copy this week: a small before and after clip aimed at heavy-tab users. https://www.youtube.com/watch?v=PIXXEAfo6MY
- **Tech Lockdown (story 19)**: a site and app blocker. Free content on the topic first. The founder used their face and first-person voice. Copy this week: show your own 50-tab browser on screen and say "I" in the post. https://www.youtube.com/watch?v=ZGwQoRw7mh8
- **Notion to Sheets (story 24)**: a web tool. Product Hunt and Hacker News brought only traffic. It gained revenue when the founder removed the free plan. Copy this week: treat your one HN post as traffic, not as a channel. https://www.youtube.com/watch?v=npcL7oRZQlI

## Channel research
Skipped. You said not to search the web. Playbook data for web products and others: X 36%, SEO 32%, build in public 28%, Reddit 26%. Your buyer is a developer, so X is the first test and Reddit is the backup. Name 2 places yourself to settle G-2.

## Verdict
**Market now.**

"Nobody is posting" is the problem. It is not "nobody understands the product". Your buyer and your 3-second version are clear. 14 of 600 installs paid: 2.3%. That is about the 2.1% median for freemium apps in the RevenueCat benchmark. The data is for mobile subscriptions and has a different time window, so do not compare it exactly. The funnel is not broken (Rule 9). The top of the funnel is empty (Rule 11).

Condition: G-2 is not proven. If no named place has recent activity from heavy-tab users, the verdict becomes "Fix the product first".

Next 14 days:

Do:
1. Choose X and one format: a 10-second screen recording of the memory number going from 4 GB to 900 MB. Post 10 times. Target: 20 installs with a tracked source (G-9, G-10, G-13).
2. Message all 14 payers. Target: 5 talks and the top 3 reasons written down (G-12).
3. Fix the popup number and the `alarms` permission, then add a share button. Target: the popup shows a true number (G-4, G-5).

Stop:
1. Stop treating the Hacker News post as your marketing. One post every 3 months is not a channel (G-9, Phase 3).
2. Stop new features until step 2 is done. Version 0.4.0 shows the build is moving and the talk count is 0 (G-12, Rule 10).
