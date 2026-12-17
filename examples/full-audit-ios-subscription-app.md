---
date: 2026-12-17
phase: 4
gate_before_passed: unknown
primary_channel: tiktok-organic
metrics: {users: 140, mrr_usd: 90, trial_to_paid: unknown}
next_actions: ["Post one 6-second '11:02 pm, asleep' format twice a day for 14 days", "Talk to 5 users, 2 of them who did not pay", "Read trial-to-paid in RevenueCat and add per-step funnel events"]
score: 24
scores: {growth: 48, store_review: 15, ios_quality: 8}
---

## Phase
Phase 4, Channel: "What brings new users every week?" (Phase 4).

You have 140 users and $90 MRR [founder]. That passes the user count of the Phase 3 gate (Phase 3). The gate also asks "you know where they came from". You say TikTok, but the code tracks no source [repo]. The gate before this phase is `unknown`.

Rough payer range: $90 MRR is about 18 payers on monthly or 36 on yearly, if all MRR comes from your two plans. Do not use this as trial-to-paid.

## Doing right
- You take money from the start: a paywall with a trial, real payers, $90 MRR (Rule 4) [repo] [founder].
- You use one channel and no ads: TikTok organic, $0 spend (Rule 6, Rule 7) [founder].
- The buyer is narrow: adults 25-40 who scroll in bed and sleep late (Phase 0) [founder].
- The yearly price of $29.99 is below the $34.80 median. Low-price yearly plans renew better: 36% still pay after 12 months, against 23% for high prices (benchmarks, RevenueCat) (Rule 4) [founder].
- Billing goes through in-app purchase with RevenueCat. No outside payment links exist (Rule 4) [repo].

## Doing wrong
1. You cannot see your funnel. Trial-to-paid is unknown [founder]. No analytics SDK is in `package.json` and no event call is in the 4 screen files [repo]. You cannot tell whether the funnel is broken (Rule 9, Phase 5). Prop GPT paused marketing and trial-to-paid rose from 13% to 50%+ (Story 15). Compare yours with 34.2% in North America and 25.5% for trials of 4 days or less (benchmarks).
2. TikTok has no format. You post 2 times a week with no fixed format [founder]. That is about 4 posts in 14 days. The target is 10 or more (Rule 6, Rule 11). Prayer Lock posted 2 a day in one format (Story 3). Curiosity Quench posted one 6-second template about 300 times (Story 10).
3. The last 30 days went to sound packs [founder]. That is product time while distribution is thin and the funnel is unmeasured (Rule 1).
4. You talked to 1 user this month. The target is 5 (Rule 10) [founder].
5. The paywall loses money and risks review. It sells the annual plan only, but you sell a monthly plan too. It has no close control, so no offer. It has no restore button. The price is hard-coded. "Start your FREE trial" gives no trial length and no price after the trial (`src/screens/Paywall.tsx:7`, `:13`, `:14`) [repo] (Phase 5, checklist). Mumigo raised conversion from 0.5% to 8% with 10 paywall tests (Story 9).
6. Your next update can be rejected. Store review finds 11 `likely` fails, among them no account deletion and no Sign in with Apple [repo]. A rejection blocks every fix above.
7. Onboarding asks for notification permission on the first render, before any value (`src/screens/Onboarding.tsx:6`) [repo] (Rule 5, checklist). The other 8 of 9 steps are not in the repo, so their value is `unknown` [unknown].
8. The hook shows the result, not the product. "Phone face-down, 11:02 pm, asleep" has no app on screen [founder]. Videos that show the product's output converted better (Channels). Test one variant that shows the wind-down screen in the first 3 seconds.

## Channel fit
TikTok organic is the top channel for mobile apps: 47% of mobile founders named it (Channels). Your product has a visual night-time moment, so the fit is good. Primary: TikTok organic. Backup: ASO, named by 22% of mobile founders.

1. Save the 30 most viral bedtime and "scroll in bed" videos in a table: hook, value, style, CTA. This run did not search the web, so the table is yours to build.
2. Turn "11:02 pm, asleep" into a 6-second template. Copy the top format from the table. Post 2 a day for 30 days.
3. Add "Where did you hear about us?" with a TikTok option after onboarding. Count it every week.

## Onboarding and paywall check
- Lives the core loop: unknown [unknown] (the 9 steps are not in the repo; open the app and play them)
- Personal questions and result: unknown [unknown] (`Onboarding.tsx` has no question screen)
- No wall before value: no [repo] (notification permission on first render, `Onboarding.tsx:6`)
- One personal insight before the paywall: unknown [unknown]
- Commitment screen: unknown [unknown]
- Paywall echoes answers: no [repo] (static copy, `Paywall.tsx:12`)
- Hard paywall + yearly trial: yes [repo] (annual package only, no close control)
- Offer on paywall close: no [repo] (no close control)
- Paywall A/B tests: no [repo] (hard-coded paywall, no experiment code)
- Monthly vs yearly analysed: unknown [unknown] (open the RevenueCat charts)
- Review prompt at success: no [repo] (no `expo-store-review`)
- Funnel tracked per step: no [repo]

## Next 14 days
1. TikTok format test: 28 posts of one template, 2 a day. Target: 10 installs with source "TikTok".
2. Talk to 5 users, 2 of them who did not pay. Ask: why did you download it, why did you leave, what do you dislike. Target: 5 conversations and the top 3 reasons written down.
3. Measure the funnel. Read trial-to-paid in RevenueCat by day 3. Add events for install, each onboarding screen, paywall view, trial and paid. Target: a drop-off chart with every screen by day 14. Compare trial-to-paid with 25.5%.

## Kill or keep
Keep. 140 users and $90 MRR are real. It is too early to kill the idea. The channel is not proven and the funnel is not known.

Recheck in 14 days. If 28 posts of one format bring fewer than 10 attributed installs, change the hook, not the channel (Rule 11). If trial-to-paid is under about 25%, stop posting and fix the paywall and onboarding first (Rule 9). Stop new sound packs until these two numbers exist.

## Growth
### Score
48. Passes weigh 12 and fails weigh 13. Marketing reality drives the score: G-9, G-10, G-12 and G-13 fail. Unknown rows (weight 10): G-2, G-3, G-8, G-11.

### Findings
- G-9 | fail | 2 TikToks a week, no fixed format [founder] | Pick one template and repeat it (Rule 6).
- G-10 | fail | About 4 posts in 14 days against 10 [founder] | Post 2 a day for 14 days (Rule 11).
- G-12 | fail | 1 user talk in 30 days against 5 [founder] | Book 5 calls this week (Rule 10).
- G-13 | fail | No analytics SDK, no UTM or attribution code in the repo [repo] | Add a source question and funnel events (Rule 8).
- G-5 | fail | No `Share.share` or `expo-sharing` in the 4 screen files [repo] | Add a share card for a finished wind-down (Channels).
- G-1 | pass | "Adults 25-40 who scroll in bed and sleep late" names a person and a moment [founder] (Rule 2).
- G-4 | pass | "Phone face-down next to a sleeping person, '11:02 pm, asleep'" is visual and concrete [founder]. It shows the result, not the app (Rule 6).
- G-6 | pass | $29.99 a year and $4.99 a month sit inside the benchmark range ($20 to $44.99 yearly, $4.99 to $9.99 monthly) [founder] (Rule 4).
- G-7 | pass | "SleepTide" is one plain compound word and easy to spell [repo].
- G-14 | pass | No ad spend [founder] (Rule 7).
- G-15 | pass | No second channel yet, so nothing is spread thin [founder] (Rule 12).
- G-2 | unknown | No place named for your buyers [unknown] | Ask 5 users where they spend time at night.
- G-3 | unknown | No competitor count [unknown] | Search the App Store for sleep wind-down apps and count paid ones.
- G-8 | unknown | No git history in this folder [unknown] | Compare your first commit date with your first public page date.
- G-11 | unknown | No landing page or store link in the repo [unknown] | Open your store page as a stranger and check the next step.

### Fix first
1. Pick one TikTok template and post it twice a day. Verify: 28 posts in 14 days.
2. Talk to 5 users this month. Verify: 5 notes with the top 3 reasons.
3. Track installs by source. Verify: a weekly count with a "TikTok" row.

### Starter Story match
1. Curiosity Quench (Story 10), a hobby planner that cuts scrolling: one 6-second template posted about 300 times, one hour of marketing a day, $0 budget. Channel: TikTok. https://www.youtube.com/watch?v=qeY283nBhIA
2. Prayer Lock (Story 3), a subscription app that locks other apps: 2 TikToks a day in one format, onboarding from 5 to 15 minutes tripled conversion. Channel: TikTok, then Spark Ads on organic UGC. https://www.youtube.com/watch?v=yBjcmMhXSDk
3. Coherence (Story 12), a breathing app: ideas tested on X first, winners moved to short video, one big hit turned into a series. Channel: X, then short video. https://www.youtube.com/watch?v=nsn94Ad47GY

Copy this week: make "11:02 pm, asleep" a 6-second template and post it twice a day.

### Channel research
Skipped. You asked not to search the web.

### Verdict
**Market now.** Marketability passes (G-1, G-4). Marketing reality fails. The product is ready to be posted about. You are not posting enough. Measure the funnel in the same 14 days, because Rule 9 says never scale a broken funnel.

Do:
1. Post one template twice a day (G-9, G-10).
2. Talk to 5 users (G-12).
3. Count installs by source (G-13).

Stop:
1. Stop new sound packs until trial-to-paid is known (G-10: that time goes to posting).
2. Stop posting without a fixed format (G-9).

## Store review
### Score
15. This is a pre-check, not a promise of approval. 11 `likely` fails drive the score. The repo has 4 screen files; `src/supabase` is missing, so storage rows stay `unknown`. Google Play rows are skipped: the README says iPhone app.

### Findings
Likely fails first.
- S-5.1.1v | fail (likely) | Accounts exist (`SignIn.tsx:7`, `supabase.auth`). No delete path: `Settings.tsx:8` is "TODO: account section" [repo] | Add a Delete account row, a confirm step, and a server function that removes the user and their data.
- S-4.8 | fail (likely) | Google login (`SignIn.tsx:1`, `:6`). No `expo-apple-authentication` in `package.json` [repo] | Add Sign in with Apple as an equal button, or hide Google login on iOS.
- S-5.1.1i | fail (likely) | No privacy link in Settings, paywall or sign-in [repo]. The App Store Connect privacy URL is not set [founder] | Add a Settings row and a paywall link. Set the URL in App Store Connect.
- S-5.1.1ii | fail (likely) | `NSCameraUsageDescription` is "Needs camera" (`app.json:9`). It is generic, and no source file uses the camera [repo] | Remove `expo-camera` and the key. Or write a real reason.
- S-PM1 | fail (likely) (check page) | No `expo.ios.privacyManifests` in `app.json` and no `PrivacyInfo.xcprivacy` [repo] | Add the privacy manifest config. Confirm on Apple's page.
- S-3.1.1-restore | fail (likely) (check page) | No `restorePurchases` call anywhere [repo] | Add a Restore button on the paywall and in Settings.
- S-3.1.2c | fail (likely) | Price is hard-coded "$29.99/year" (`Paywall.tsx:14`). No Terms or Privacy links [repo] | Show the store price string. Add both links.
- S-3.1.2-renew | fail (likely) (check page) | No auto-renew or cancel wording [repo] | Add one line under the button: renews automatically, price, how to cancel.
- S-3.1.2-trial | fail (likely) | "Start your FREE trial" (`Paywall.tsx:13`) gives no length, no price after, no end date [repo] | Build the text from the offer data. Check eligibility.
- S-2.1 | fail (likely) | Visible "TODO: account section" (`Settings.tsx:8`). "Reminder time" and "Sound" are plain text with no control. Bundle ID is `com.example.sleeptide` (`app.json:6`) [repo] | Remove the placeholder. Wire or hide the rows. Confirm the bundle ID matches App Store Connect.
- S-2.5.4 | fail (likely) | `UIBackgroundModes` has `audio` and `location` (`app.json:10`). No location feature or package exists [repo]. Sound packs may justify `audio` [founder] | Delete `location`. Explain `audio` in the review notes.
- S-5.1.1iv | fail (possible) | Notification permission request on first render (`Onboarding.tsx:6`) [repo] | Move the ask to a reason screen.
- S-5.1.5 | fail (possible) | `location` background mode with no feature (`app.json:10`) [repo] | Remove it.
- S-1.5 | fail (possible) | No contact row in Settings [repo] | Add a Contact row.
- S-4.5.4 | fail (possible) | Push ask has no context and Settings has no toggle [repo] | Add a short explainer and a toggle.
- S-IPAD | fail (possible) | `supportsTablet` is true (`app.json:7`). The README says iPhone app [repo] | Set iPhone only, or build iPad layouts and screenshots.
- S-3.1.2-manage | fail (polish) | No manage-subscription row [repo] | Add `showManageSubscriptions` or the Apple link.
- S-ENC | fail (polish) (check page) | No `usesNonExemptEncryption` key [repo] | Add the key.
- S-3.1.1 | pass | In-app purchase through `react-native-purchases`. No Stripe, PayPal or outside links [repo].
- S-1.4.1 | pass | No medical wording. "Sleep better tonight" is a soft claim [repo].
- S-2.2 | pass | No beta or demo labels [repo].
- S-2.3 | console | Store text and screenshots live in App Store Connect [unknown] | Check that screenshots show the real app.
- S-4.1 | unknown | The icon is not in the repo [unknown] | Check the icon and name for trademark overlap.
- S-1.6 | unknown | `src/supabase` is missing, so token storage is not visible [unknown] | Check that session tokens use secure storage.
- S-PM2 | unknown | `ios/` and `node_modules` are not present [unknown] | Build once and read the privacy report.
- S-3.1.2a | unknown | Product IDs live in RevenueCat [unknown] | Check that sound packs are sold as the right product type.
- S-5.2 | unknown | Sound files are not in the repo [unknown] | Confirm you own or license every sound.
- S-ICON | unknown | No icon file or `icon` key in the repo [unknown] | Check a 1024 px icon without transparency.
- n/a: S-5.1.1v-SIWA, S-5.1.1iii, S-5.1.2-AI, S-ATT, S-5.1.3, S-2.5.1, S-2.5.2, S-4.2, S-4.3, S-1.2, S-1.3 (not in the Kids category [founder]), S-4.7, S-5.6.1, S-3.1.3.

### Fix first
1. Add Delete account in Settings. Verify: a test account deletes its row, files and session.
2. Add Sign in with Apple next to Google. Verify: both buttons show on a clean iOS install.
3. Rebuild the paywall with the store price, trial terms, renewal line, Restore and Terms and Privacy links. Verify: a sandbox purchase and a restore both work.

## iOS quality
### Score
8. The paywall (22 weight) and permissions (13 weight) drive it. Many rows rest on 4 stub screens, so the number may rise fast. Unknown rows (weight 68) stay out of the score. You are before phase 5, so `nice` fails wait (Rule 3): Q-PRV-9, Q-NTF-6, Q-PAY-12, Q-PRF-4. Q-PAY-6 and Q-PAY-10 share a fix with S-3.1.2-trial and S-3.1.1-restore.

### Findings
Fails by area, `must` first.

Onboarding
- Q-ONB-1 | fail (must) | No Skip or Close on the step (`Onboarding.tsx:9`) [repo] | Add Skip on every step.
- Q-ONB-4 | fail (should) | No replay row in Settings [repo] | Add "How it works".
- Q-ONB-8 | fail (should) | No `ScrollView` in `Onboarding.tsx` [repo] | Wrap each step.
- Q-ONB-3 | pass | No media or fetch blocks the first screen [repo].

Permissions
- Q-PRV-1 | fail (must) | Request on first render, no reason (`Onboarding.tsx:6`) [repo] | Add a reason screen first.
- Q-PRV-2 | fail (must) | No `getPermissionsAsync` call [repo] | Check status on foreground.
- Q-PRV-3 | fail (must) | No `Linking.openSettings()` [repo] | Add an "Open Settings" button for a denial.
- Q-PRV-4 | fail (must) | "Needs camera" (`app.json:9`) [repo] | Rewrite or remove.
- Q-PRV-9 | fail (nice) | `expo-camera` has no use in the 4 files [repo] | Remove it.

Notifications
- Q-NTF-1 | fail (must) | No benefit line before the system prompt [repo] | Add "Allow notifications so we can remind you to wind down".
- Q-NTF-3 | fail (should) | "Reminder time" is plain text, no control (`Settings.tsx:6`) [repo] | Add a time picker and a toggle.
- Q-NTF-6 | fail (nice) | No test notes [repo] | Add an `xcrun simctl push` note.

Paywall
- Q-PAY-1 | fail (must) | Only a headline and a price, no benefit rows (`Paywall.tsx:12`) [repo] | Add 3 benefit rows.
- Q-PAY-6 | fail (must) | No today, reminder or first-charge date [repo] | Build the text from the store offer.
- Q-PAY-8 | fail (must) | No plan or cancel access in the app [repo] | Add a Settings row.
- Q-PAY-10 | fail (must) | No Restore [repo] | Add it.
- Q-PAY-11 | fail (must) | "FREE" with no charge after the trial [repo] | State the price after the trial.
- Q-PAY-2 | fail (should) | No free versus paid list [repo] | Add one.
- Q-PAY-7 | fail (should) | No intro-offer eligibility check [repo] | Use RevenueCat `customerInfo`.
- Q-PAY-9 | fail (should) | No refund path [repo] | Link Apple's refund page.
- Q-PAY-12 | fail (nice) | No `.storekit` test file [repo] | Add one.

Accessibility
- Q-ACC-2 | fail (must) | `Pressable` has no `accessibilityRole` (`Paywall.tsx:15`) [repo] | Set `accessibilityRole="button"`.
- Q-ACC-17 | fail (should) | No audit or VoiceOver checklist [repo] | Add a release checklist.
- Q-ACC-3 | pass | No `allowFontScaling={false}` in the 4 files [repo].

Errors and design
- Q-LOD-4 | fail (must) | `buy` has no `try/catch`. `offerings.current!.annual!` (`Paywall.tsx:7`) breaks when no offering loads or the user cancels, so the button does nothing [repo] | Catch errors and show a message with retry.
- Q-DES-2 | fail (should) | No success or failure feedback after a purchase [repo] | Show a state.
- Q-DES-8 | fail (should) | Visible "TODO: account section" (`Settings.tsx:8`) [repo] | Remove.
- Q-DES-9 | fail (should) | Hard-coded "$29.99/year" (`Paywall.tsx:14`) [repo] | Use the store price string.

Performance
- Q-PRF-3 | fail (should) | `expo-camera` is unused [repo] | Remove it.
- Q-PRF-4 | fail (nice) | No Sentry or MetricKit setup [repo] | Add one later.

Localization
- Q-LOC-1 | fail (must) | All text is hard-coded in JSX, no i18n package [repo] | Move strings to a translation file when you plan a second language.
- Q-LOC-4 | fail (should) | Hard-coded `$` price [repo] | Use the store price string.

Settings
- Q-SET-1 | fail (should) | Settings lacks subscription, privacy, support and replay rows [repo] | Add them.
- Q-SET-5 | fail (should) | No `mailto:` support path [repo] | Add a support row.

Unknown rows, with a device test:
- Q-ACC-4, Q-ACC-5, Q-ACC-16: set the largest text size and tap every control.
- Q-ACC-6, Q-ACC-9, Q-ACC-13: turn on Reduce Motion, Reduce Transparency and VoiceOver.
- Q-ACC-7, Q-ACC-8, Q-ACC-10, Q-DES-7: inspect the theme colors and run the Accessibility Inspector audit.
- Q-SYS-10: test Dark Mode. This is the key row for people who use the phone in bed at night. `app.json` has no `userInterfaceStyle` and no theme file exists [repo].
- Q-PRF-1, Q-PRF-2: time a Release build on an older iPhone.
- Q-ONB-2, Q-ONB-5, Q-ONB-6, Q-PAY-3, Q-DES-5, Q-DES-6, Q-DES-11, Q-NTF-5: the root layout and routes are not in the repo. Read them.
- Q-NTF-2, Q-NTF-4: scheduling code is not in the repo. Check interruption level and cancel logic.
- Q-PRV-6, Q-PRV-10, Q-LOD-8, Q-SET-2, Q-LOC-2, Q-LOC-3, Q-LOC-6: check on a device or in the missing files.

N/A: Q-ONB-7, Q-PRV-5, Q-PRV-7, Q-PRV-8, Q-PAY-4, Q-PAY-5 (hard paywall, no close), Q-ACC-1, Q-ACC-11, Q-ACC-12, Q-ACC-14, Q-ACC-15, Q-ACC-18, Q-ACC-19, Q-DES-1, Q-DES-3, Q-DES-4, Q-DES-10, Q-DES-12, Q-LOD-1, Q-LOD-2, Q-LOD-3, Q-LOD-5, Q-LOD-6, Q-LOD-7, Q-PRF-5, Q-PRF-6, Q-PRF-7, Q-PRF-8, Q-LOC-5, Q-LOC-7, Q-HAP-1 to Q-HAP-5, Q-SET-3, Q-SET-4, Q-SYS-1 to Q-SYS-9, Q-WEB-1 to Q-WEB-3.

### Fix first
1. Ask for notification permission after a reason screen, with Skip on every step. Verify: a clean install shows no system prompt on screen 1.
2. Add `try/catch` and feedback to the purchase button. Verify: cancel a sandbox purchase and see a message, not a dead button.
3. Add Settings rows: manage subscription, support, privacy, replay onboarding. Verify: each row opens the right target.

## Score
**24 / 100.** This is the mean of growth 48, store review 15 and iOS quality 8.

| Module | Score |
| --- | --- |
| Growth | 48 |
| Store review | 15 |
| iOS quality | 8 |

A blocker sits under the number. Do not submit the next build before you fix these 11 `likely` store-review fails:
S-5.1.1v, S-4.8, S-5.1.1i, S-5.1.1ii, S-PM1, S-3.1.1-restore, S-3.1.2c, S-3.1.2-renew, S-3.1.2-trial, S-2.1, S-2.5.4.

Unofficial. Distilled from 207 Starter Story interviews. Not affiliated with Starter Story.
