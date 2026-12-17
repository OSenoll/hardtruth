---
date: 2026-12-17
phase: 3
gate_before_passed: false
primary_channel: reddit
metrics: {users: 23, mrr_usd: 184, trial_to_paid: unknown}
next_actions: ["Add analytics events and a 'where did you hear about us' question", "Talk to 10 payers, at least 5 who are not friends", "Post 4 value-first posts in freelancer communities and count payers by source"]
---

## Phase
Phase 3, first 100 users (Phase 3). You have 23 payers. The gate needs 100 users and a known source for each (Phase 3).

The Phase 2 gate is not passed. Payments work [repo]. Events are not tracked [repo] [founder] (Phase 2).

Product: FocusJar, a web app for freelancers. $8 a month with Stripe [repo]. 23 payers x $8 = $184, so all payers are on the monthly plan [repo].

## Doing right
- You ask for money from day one. There is no free plan in the code (Rule 4) [repo].
- 23 people pay. Friends are weak proof, but payment is a real signal (Phase 1) [founder].
- One Reddit post brought payers. You went where the audience is (Phase 3) [founder].
- The audience is narrow: freelancers. The identity is one sentence: "One task at a time" (Phase 0) [repo].
- A 7-day money-back guarantee replaces a free trial. This fits a B2B-like buyer (Where founders disagree: Free trial) [repo].

## Doing wrong
1. The last 30 days went to dark mode and custom jar colors. Zero days went to marketing or users [founder]. This is polish (Phase 2 Don'ts) and the most common regret (Rule 1). Founders in the playbook at your stage did DMs, posts and calls (Phase 3).
2. No analytics [founder]. The repo has no analytics package and no event call [repo]. You cannot see where visitors come from or where they leave (Phase 2 gate, Phase 5 gate).
3. You talked to 2 users in 30 days [founder]. You have 23 payers (Rule 10). Ask each one why they came and why they stay. Hush Blankets called 3,000 customers to save the model (Phase 7).
4. You have no repeatable channel. Friends and one Reddit post made all payers [founder]. Friends do not count as validation (Phase 1 Don'ts). One post is a single wave (Phase 4 Don'ts, Rule 12). You do not know which part of the 23 came from friends [unknown]. Find out: ask each payer, or check Stripe customer emails.
5. The landing page asks for $8 with no proof. The only button goes to `/signup`: "Start for $8/month" [repo]. The page has no demo and no way to feel the value first (Rule 5). Sound Boost removed its signup wall and grew from near $0 (Phase 4 story 20). A narrow free entry tool can help (Where founders disagree: Free tier).
6. There is only a monthly plan: `price_monthly_8` [repo]. No yearly plan means higher churn risk (Phase 7). Churn is unknown [unknown]. Find out: open Stripe and count cancellations in the last 3 months.
7. The checkout `cancel_url` goes to `/pricing` with no offer [repo]. Mumigo and Locked made an offer to users who close the paywall (Phase 5, checklist).
8. The repo has no git history. Build start and first marketing date are `unknown (no git history)` [repo]. Rule 1 timing cannot be checked.

## Channel fit
You build a web product for freelancers. Web products grew on X (36%), SEO (32%), build in public (28%) and Reddit (26%) (Channels). Your one proof is Reddit. Primary: Reddit communities where freelancers talk, not where makers talk. Backup: X with build in public.

1. Find the Reddit post that worked. Write down the community, the title and the hour. Post in 3 other freelancer communities. Give value first. Put the product last. One post per community (Reddit and communities).
2. Add UTM links and a "where did you hear about us?" question at signup. Count by source each week (Phase 4).
3. Collect emails from every post visitor with a simple form. A Reddit ban closes the channel overnight (Rule 12, Email list).

## Onboarding and paywall check
- Lives the core loop: unknown [unknown] (no onboarding code in the repo; sign up and look)
- Personal questions and result: unknown [unknown] (same check)
- No wall before value: no [repo] (the landing button goes to `/signup` with a price)
- Personal insight before the paywall: unknown [unknown]
- Commitment screen: unknown [unknown]
- Paywall echoes answers: unknown [unknown]
- Hard paywall + yearly trial: no [repo] (no trial, no yearly plan; the 7-day guarantee is a B2B choice)
- Offer on paywall close: no [repo] (`cancel_url` has no offer)
- Paywall A/B tests: no [repo]
- Monthly vs yearly analysed: no [repo] (only a monthly plan exists)
- Review prompt at success: n/a (web product)
- Per-step funnel: no [repo] (no analytics)

## Next 14 days
Stop all feature work for 14 days.

1. Add analytics and a source question. Events: landing visit, `/signup` click, checkout start, paid. Target: every new payer has a source in 14 days.
2. Talk to 10 payers, at least 5 who are not friends. Ask: why did you sign up, what almost stopped you, what do you dislike. Target: 10 calls and the top 3 reasons written down.
3. Post 4 value-first posts in 4 freelancer communities. Count payers by source. Target: 5 new payers with the source "Reddit".

## Kill or keep
Keep. 23 payers at $8 a month is real demand for a narrow audience. It is too early to say more, because you do not know where the payers came from or how many stay.

The risk is not the idea. The risk is that you build features while you have no channel (Rule 1). Recheck in 30 days. Keep the product if you have a source for each new payer and at least 3 new payers a week from one channel. If Reddit gives fewer than 3 a week after 30 days, move to the backup channel. If monthly churn is above 10%, stop marketing and fix the product (Rule 9). Churn is unknown today.

Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.
