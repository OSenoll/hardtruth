---
module: store-review
date: 2026-12-17
score: 33
top_fixes: ["Raise targetSdk from 34 to 36", "Remove READ_CONTACTS and ACCESS_BACKGROUND_LOCATION, or file the declaration", "Update the Data safety form for Firebase Analytics and location"]
---

## Score
33. Stack: Android (Kotlin/Gradle). The Apple section is skipped because the app is Android-only [founder].
This is a pre-check, not a promise of approval. The reviewer decides.
Two fails (3 + 3) and one pass (3) give 3 / 9. Two `likely` rows stay unknown: S-G-DS and S-G-SUB.
The repo holds only `app/build.gradle` and `AndroidManifest.xml`. It has no source code, so code-level rows cannot be proven.

## Findings
Fails first.

- S-G-API | fail | `app/build.gradle:7` sets `targetSdk 34`. `compileSdk 34` is at line 3. New apps and updates must target API 36 since 2026-08-31. | [repo] | Fix: set `targetSdk 36` and `compileSdk 36`, then test the Android 15 and 16 behavior changes.
- S-G-PERM | fail | `AndroidManifest.xml:4` asks for `READ_CONTACTS`. The README lists no contacts feature, and the repo has no code that uses it. | [repo] | Fix: remove the line, or add `tools:node="remove"` if a library adds it.
- S-G-PERM | fail | `AndroidManifest.xml:3` asks for `ACCESS_BACKGROUND_LOCATION`. Background location needs a Play Console declaration and a core feature. Hike recording may qualify, but the repo shows no declaration and no foreground service. | [repo] [unknown] | Fix: file the declaration with a short video, or remove the permission and record with a foreground service.
- S-G-DS | console | `app/build.gradle:12` ships `firebase-analytics:22.0.0`. The manifest asks for precise location (`AndroidManifest.xml:2`). The form was filled in last year [founder]. The repo cannot show what the form says. | [founder] [unknown] | Check: open Play Console, App content, Data safety. Confirm it lists location, analytics identifiers and purchase data, and that it matches the privacy policy.
- S-G-SUB | console | The README says "$3.99/month Pro plan" [repo]. The repo has no paywall code. Price display, billing period, auto-renewal text and cancel path cannot be checked. | [unknown] | Check: open the paywall. It must show price, period and auto-renewal before the buy button, and link to `play.google.com/store/account/subscriptions`.
- S-G-FGS | console *(check page)* | The manifest declares no `foregroundServiceType` and no `FOREGROUND_SERVICE_*` permission. A hike recorder that works with the screen off usually needs one. Source code is absent. | [unknown] | Check: if a foreground service exists, declare `location` as its type and add the Play Console justification. Confirm on the official page before you act.
- S-G-BILL | pass | `app/build.gradle:11` uses `com.android.billingclient:billing:7.0.0`. The sweep found no `stripe`, `paypal`, `paddle`, `lemonsqueezy` or checkout link. Pro is sold with Play Billing [founder]. | [repo] [founder]
- S-G-DEL | n/a | The app has no account system [founder]. The repo has no sign-up code.
- S-G-TRIAL | n/a | The sweep found no `freeTrial` or `introductory` code. If you add a trial, add the trial text.
- S-G-UGC | n/a *(check page)* | The app shares a map card [repo]. It has no posting, chat or comment feature.
- S-G-AI | n/a *(check page)* | The sweep found no model calls.
- S-G-HEALTH | n/a | The sweep found no Health Connect package and no `BODY_SENSORS`. The README makes no health claim.
- Kids rows | n/a | The app has no kids audience [founder].

## Fix first
1. Raise `targetSdk` to 36 (and `compileSdk`) in `app/build.gradle`. Verify: build the release bundle, upload it to the internal track, and read the Play Console pre-launch report for a target API warning.
2. Remove `READ_CONTACTS` from `AndroidManifest.xml`. Resolve `ACCESS_BACKGROUND_LOCATION`: remove it, or file the declaration. Verify: run `./gradlew :app:processReleaseManifest` and read the merged manifest. Play Console, App content, Sensitive permissions shows no open item.
3. Compare the Data safety form with the SDK list: Firebase Analytics, location, Play Billing. Verify: every item the app sends off the device appears in the form, and the privacy policy says the same.

## Questions
Answer these to turn the unknown rows into pass or fail. The repo cannot show the answers.
1. Does a foreground service record the hike? If yes, which type?
2. Does any feature use contacts? If no, remove `READ_CONTACTS`.
3. Does the Data safety form list location and Firebase Analytics data?
4. Does the paywall show price, period and auto-renewal text before the buy button?
5. Is the privacy policy URL set in Play Console?
