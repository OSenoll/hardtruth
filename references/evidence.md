# Repo evidence

What the audit looks for in the user's project before it asks anything. Every item is a hint, not proof. In the report, a finding that comes from here ends with `[repo]`.

The audit is read-only. No installs, no builds, no network calls to the product, no file changes except under `.hardtruth/`.

## What to look for

| Item | How | Feeds |
| --- | --- | --- |
| Build start | First commit date: `git log --reverse --format=%ad --date=short \| head -n 1`. If the folder is not a git repo, or the history is shallow (`git rev-parse --is-shallow-repository` prints `true`), write `unknown (no git history)`. | Rule 1, phase timeline |
| First marketing sign | First commit that adds something the public can see: a landing page or site, a waitlist, a store listing (metadata, screenshots), ad or social assets, a launch post. Find candidates with `git log --reverse --diff-filter=A --format='%ad %h' --date=short --name-only` and look for folders or files such as `site/`, `website/`, `landing/`, `www/`, `marketing/`, `fastlane/metadata/`, `store/`, `ads/`, `social/`, `press/`. Internal strategy, positioning or planning docs **do not count**: they are planning, not marketing. If nothing public is in the repo, write `none found in repo` and ask the founder. With no git repo or a shallow history, write `unknown (no git history)`: a shallow clone shows every file as added on the same day. | Rule 1 (time from build start to first marketing) |
| Platform | `package.json` (React Native, Expo, Next.js, ...), `app.json`, `*.xcodeproj`, `Podfile`, `build.gradle`, `AndroidManifest.xml`, `pubspec.yaml`, web framework config files; a Chrome extension has a `manifest.json` with `manifest_version`. | Mobile or web, which channel column to use |
| Paywall / billing | Dependencies or imports: RevenueCat (`react-native-purchases`, `purchases`), Superwall, Adapty, StoreKit, `expo-in-app-purchases`, Google Play Billing (`com.android.billingclient`), Stripe, Paddle, Lemon Squeezy, Chrome Web Store payments through Stripe or ExtensionPay. Note hard paywall vs freemium if the code shows it (a gate before the main screen). | Rule 4, checklist |
| Analytics | PostHog, Mixpanel, Amplitude, Firebase Analytics, Segment, Plausible, Umami. Search for event calls in onboarding and paywall code. | Phase 2 gate, Phase 5 gate, checklist (per-step tracking) |
| Onboarding | Routes, screens or components named onboarding, welcome, intro, quiz, survey. Count steps roughly. Look for questions about the user, a personal result, a commitment screen, a signup wall before value. | Rule 5, checklist |
| Review prompt | `requestReview`, `expo-store-review`, `SKStoreReviewController`, `in_app_review`. Note where it fires (a success moment or app start). | Checklist, ASO |
| Recent focus | `git log --since=30.days --format='%ad %s' --date=short --name-only`. Group the changes into feature, fix, marketing, infra. With no git repo or a shallow history, write `unknown (no git history)` and ask the founder. | "What you worked on", Rule 1, Phase 4 |

## Rules

- Prefer counts and dates over impressions: "41 of 52 commits in the last 30 days touched app features, 0 touched marketing [repo]".
- One finding per item at most. Do not list every dependency.
- When the code and the founder disagree, show both and mark them `[repo]` and `[founder]`.
- Never read `.env` files, keys, or customer data. Never print secrets you happen to see.
- A monorepo or a repo with several apps: ask which product the audit is about, before anything else.
