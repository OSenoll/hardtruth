# Store review reference

Finds App Store and Google Play rejection risks by reading the repo. Each row names the rule, when it applies, what to look for in code, what a pass looks like, and the usual fix. Weights: `likely` (likely rejection) = 3, `possible` = 2, `polish` = 1 (see "Module score" in `report-format.md`).

Read on 2026-12-17. Apple's guidelines page said "Last Updated: October 16, 2026". Rules change: when a row matters for a decision, open the official page and check it.

- Apple App Review Guidelines: https://developer.apple.com/app-store/review/guidelines/
- Apple, offering account deletion: https://developer.apple.com/support/offering-account-deletion-in-your-app/
- Apple privacy manifest files: https://developer.apple.com/documentation/bundleresources/privacy-manifest-files
- Apple required reason APIs: https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api
- Google Play policies: https://play.google.com/about/developer-content-policy/ (Payments, Subscriptions, Data safety, Account deletion, Target API level, Sensitive permissions)

**Status values.** `pass`, `fail`, `n/a` (the trigger does not apply), and `console`: the answer lives in App Store Connect or Play Console, not in the repo (privacy URL, Data safety form, age rating, review notes). `console` counts as `unknown` in the score. "Nothing found in the repo" is never a pass for a console item.

Rows marked *(check page)* rest on documentation the research could not load in full. Report them, but tell the founder to confirm on the official page before acting.

## Detect the stack

| Stack | Look for | Notes |
| --- | --- | --- |
| Expo / React Native | `app.json`, `app.config.js`/`.ts`, `eas.json`, `package.json` | iOS strings live in `expo.ios.infoPlist` or in plugin options (for example the camera plugin's permission text). Android permissions live in `expo.android.permissions` and in plugins. Read `ios/` and `android/` if they exist. |
| Swift | `*.xcodeproj`, `Info.plist`, `*.entitlements`, `Package.swift`, `Podfile` | |
| Flutter | `pubspec.yaml`, `ios/Runner/Info.plist`, `android/app/src/main/AndroidManifest.xml` | |
| Kotlin / Android | `build.gradle(.kts)`, `AndroidManifest.xml`, `libs.versions.toml` | |

Skip the Apple section for an Android-only app and the Google Play section for an iOS-only app.

## Apple App Store

### Accounts, login and privacy

| ID | Weight | Rule | Applies when | Look for | Pass | Fix |
| --- | --- | --- | --- | --- | --- | --- |
| S-5.1.1v | likely | 5.1.1(v) account deletion | Users can create an account (email, social, anonymous, or made on the web). | Account signals: `signUp(`, `createUserWithEmailAndPassword`, `supabase.auth`, `FirebaseAuth`, `ASAuthorization`. Deletion: `deleteUser`, `deleteAccount`, `delete-account`, `admin.deleteUser`, a "Delete account" row. | A path in the app (usually Settings) deletes the account and its personal data, not only deactivates it. A web page is fine if the app links straight to it. No "email us to delete". | Add a Delete account row, a confirm step, and a server function that removes the user, their rows and files. Mention active subscriptions. |
| S-5.1.1v-SIWA | possible | Account deletion page: Sign in with Apple token | Deletion exists and Sign in with Apple is used. | `appleid.apple.com/auth/revoke`, `revokeToken`, stored Apple refresh token. | Deleting the account also revokes the Apple token. | Store the refresh token at sign-in; call revoke on delete. |
| S-4.8 | likely | 4.8 Login Services | A third-party login (Google, Facebook, X, GitHub...) sets up the main account. | `GoogleSignin`, `@react-native-google-signin`, `react-native-fbsdk-next`, `signInWithOAuth({ provider`, `google_sign_in`. Then an equal option: `expo-apple-authentication`, `ASAuthorizationAppleIDProvider`, `sign_in_with_apple`, entitlement `com.apple.developer.applesignin`. | An equal, privacy-friendly login is offered (Sign in with Apple is the usual way), or an exemption applies (only your own account system, enterprise, education, government ID, a client for one service). | Add Sign in with Apple as an equal button and enable the capability. |
| S-5.1.1i | likely | 5.1.1(i) privacy policy | Always. | `privacy` links in Settings, sign-up and the paywall. | A working policy link in the app and in App Store Connect (`console`), covering what is collected, why, retention, deletion and third-party SDKs. | Add a Settings row and a paywall link; update the policy to match the SDK list. |
| S-5.1.1ii | likely | 5.1.1(ii) permission purpose strings | The app or an SDK asks for any permission. | Every `NS*UsageDescription` in `Info.plist` or `expo.ios.infoPlist` (camera, microphone, photos, location, contacts, calendars, tracking, Face ID, health, motion, Bluetooth, speech). | Each string says which feature uses it and why ("<App> uses the camera to scan receipts"). No generic, empty or placeholder text; no string for a permission the app never asks for; localized if the app is. A missing key for an API the code calls crashes the app. | Rewrite the strings; remove unused keys and plugins; add translations. |
| S-5.1.1iii | possible | 5.1.1(iii) data minimization | The app reads photos or contacts. | Full photo library access (`expo-media-library`, `PHPhotoLibrary`) where a picker would do; `CNContactStore`. | The system picker or share sheet is used when full access is not needed. | Switch to the system picker. |
| S-5.1.1iv | possible | 5.1.1(iv) access | Any permission request. | The app blocks itself when a permission is denied; prompts at first launch before any value. | Denial leaves a usable path; the ask comes in context. | Add a fallback; move the ask to the moment of use. |
| S-5.1.2-AI | likely | 5.1.2(i) sharing data with third-party AI | User data is sent to an outside AI service. | `api.openai.com`, `api.anthropic.com`, `generativelanguage.googleapis.com`, `@anthropic-ai/sdk`, `openai`, a server function that forwards user text to a model. | The app tells the user that data goes to a third-party AI and gets permission before the first send; the policy names the provider. | Add a consent screen before the first AI call, store the choice, update the policy. |
| S-ATT | likely | 5.1.2(i) App Tracking Transparency *(check page)* | The app links user data with other companies' data for ads or ad measurement. | `requestTrackingAuthorization`, `expo-tracking-transparency`, `NSUserTrackingUsageDescription`, `advertisingIdentifier`; ad and attribution SDKs (`react-native-fbsdk-next`, AppsFlyer, Adjust, Branch, `google-mobile-ads`). | When tracking: the prompt comes before any tracking, with a purpose string, and features work if the user says no. When not tracking: no prompt code. | Add the prompt and string, or remove the SDK. |
| S-5.1.3 | likely | 5.1.3 health data | HealthKit or fitness data. | `HKHealthStore`, health packages, entitlement `com.apple.developer.healthkit`. | Health data is never used for ads, never written falsely, not stored in iCloud; the policy says how it is used. | Keep ad SDKs away from health data; drop an unused entitlement. |
| S-5.1.5 | possible | 5.1.5 location | The app uses location. | `requestAlwaysAuthorization`, `expo-location`, `UIBackgroundModes` with `location`. | Location only where a feature needs it; "while in use" by default. | Use "while in use"; remove background location. |
| S-1.5 | possible | 1.5 developer information | Always. | A support email or contact row in the app. | Users can reach the developer from the app; support URL set (`console`). | Add a Contact row. |
| S-1.6 | possible | 1.6 data security | User data is stored or sent. | `http://` URLs, `NSAllowsArbitraryLoads`, API keys in the bundle, tokens in plain storage. | HTTPS only; secrets on the server; sensitive tokens in the Keychain (for example `expo-secure-store`). | Move keys to the server; use secure storage. |

### Privacy manifest

| ID | Weight | Rule | Applies when | Look for | Pass | Fix |
| --- | --- | --- | --- | --- | --- | --- |
| S-PM1 | likely | Privacy manifest files *(check page)* | Every iOS app, and every SDK it ships. | `PrivacyInfo.xcprivacy` in the app target; in Expo `expo.ios.privacyManifests`; SDK manifests under `Pods/` and `node_modules/**/ios/`. | The app has a manifest with tracking, tracking domains, collected data types and accessed API types; it matches the App Store privacy answers. | Add the manifest (Xcode or Expo config); update old SDKs that ship none. |
| S-PM2 | possible | Required reason APIs *(check page)* | Your code or an SDK uses user defaults, file timestamps, system boot time, disk space or active keyboards. | `UserDefaults`, `NSUserDefaults`, MMKV, `modificationDate`, `systemUptime`, `volumeAvailableCapacity`, `activeInputModes` in `ios/`, `Sources/`, `Pods/`. | Each used category is declared with an approved reason code from Apple's list. | Add the category and reason; upgrade the SDK that lacks its own manifest. |

### In-app purchase and subscriptions

| ID | Weight | Rule | Applies when | Look for | Pass | Fix |
| --- | --- | --- | --- | --- | --- | --- |
| S-3.1.1 | likely | 3.1.1 in-app purchase | The app unlocks digital features, content or subscriptions. | IAP: `react-native-purchases`, `react-native-iap`, `StoreKit`, `purchases_flutter`. Problems: `stripe`, `paypal`, `paddle`, `buy.stripe.com`, `Linking.openURL` to a pricing page, "buy on our website", license-key unlocks. | Every digital unlock goes through IAP, with no buttons or text that steer to an outside payment. Physical goods and services may use other payments. | Route digital goods through IAP; remove outside payment links. Check the 3.1.3 exceptions before claiming one. |
| S-3.1.1-restore | likely | 3.1.1 restoring purchases *(check page)* | Subscriptions or non-consumable purchases. | `restorePurchases`, `Purchases.restorePurchases()`, `AppStore.sync()`, `restoreCompletedTransactions`. | A visible Restore button on the paywall or in Settings, with success and failure messages. | Add the button. |
| S-3.1.2c | likely | 3.1.2(c) subscription information | Auto-renewing subscriptions. | Paywall files: `paywall`, `priceString`, `localizedPriceString`, `introductoryPrice`. | Before the buy button: plan name, length, the real localized price from the store (not hard-coded), what the user gets, and working links to Terms of Use and the Privacy Policy. | Show the store's price string; add both links (Apple's standard EULA is fine if you have none). |
| S-3.1.2-renew | likely | 3.1.2 auto-renew wording *(check page)* | Auto-renewing subscriptions. | Paywall copy: "renews automatically", "cancel anytime", "charged to your Apple ID". | The copy says it renews automatically, the price and period, and how to cancel; the price is the clearest number on screen. | Add a short line under the button. |
| S-3.1.2-trial | likely | 3.1.2(a) and 3.1.1, free trials | A free trial or introductory offer. | `introPrice`, `freeTrial`, `isEligibleForIntroOffer`, `checkTrialOrIntroductoryPriceEligibility`. | Before the trial starts: its length, the price after it, and what happens at the end. Trial text is hidden for users who are not eligible. Never "free" alone. | Build the text from the offer data; check eligibility. |
| S-3.1.2a | possible | 3.1.2(a) what a subscription may sell | Subscription products. | Product IDs and what each unlocks. | Ongoing value, periods of 7 days or more, works on all the user's devices. | Sell one-time perks as one-time purchases. |
| S-3.1.2-manage | polish | 3.1.2, manage subscription | Subscriptions. | `showManageSubscriptions`, `managementURL`, a link to `apps.apple.com/account/subscriptions`. | Settings has a manage or cancel row. | Add the row. |
| S-3.1.3 | likely | 3.1.3 other purchase methods | The app claims an exception (reader app, physical goods, person-to-person) or links out for payment. | External purchase links, the external link entitlement. | The claimed exception really applies, in that storefront. | Remove the link or drop the claim. |

### Completeness, content and quality

| ID | Weight | Rule | Applies when | Look for | Pass | Fix |
| --- | --- | --- | --- | --- | --- | --- |
| S-2.1 | likely | 2.1 app completeness | Always. | Placeholder text (`lorem`, `TODO`, `coming soon`) in visible strings, test URLs (`localhost`, `staging.`), debug menus in release, dead buttons. Login apps: a demo account for review (`console`). | Final build, live backend, every link works, the reviewer can get in, IAP products ready, review notes explain anything unusual. | Remove placeholders; hide debug code in release; add a demo account and review notes. |
| S-2.3 | likely | 2.3 accurate metadata | Always. | Store text in `fastlane/metadata/`, docs or screenshot folders: claims like "#1", features not in the build, competitor names in keywords. | Screenshots show the real app; name, text and keywords match what the build does; age rating answers are true. | Retake screenshots; remove claims and competitor names. |
| S-2.2 | possible | 2.2 beta testing | The store build says beta, demo or preview. | `beta`, `demo`, `preview`, `early access` in strings and store text. | No such labels in the release build. | Remove them. |
| S-2.5.1 | likely | 2.5.1 public APIs only | Native code. | Private API use: `_UIApplication`, `LSApplicationWorkspace`, `dlsym` with private names. | Public APIs only. | Remove private calls. |
| S-2.5.2 | possible | 2.5.2 downloaded code | Over-the-air updates or remote code. | `expo-updates`, `react-native-code-push`, remote `eval(`, `new Function(`. | Updates only fix or tune the reviewed behavior; no new main features outside review. | Keep updates small; ship features through review. |
| S-2.5.4 | likely | 2.5.4 background modes | `UIBackgroundModes` is set. | Values such as `audio`, `location`, `voip`, `fetch`, `processing`, `remote-notification`. | Each mode serves a visible feature. | Delete unused modes; explain kept ones in review notes. |
| S-4.5.4 | possible | 4.5.4 push notifications | Push is used. | `expo-notifications`, `@react-native-firebase/messaging`, `registerForRemoteNotifications`, entitlement `aps-environment`. | The app works if push is denied; no sensitive data in payloads; marketing pushes only after an explicit opt-in, with an opt-out; the ask comes with context. | Add a short explainer before the ask; add a Settings toggle. |
| S-4.2 | likely | 4.2 minimum functionality | The app is mostly a web page, a list of links or marketing. | A `WebView` as the main screen (`react-native-webview`, `WKWebView`, Capacitor or Cordova config), no native screens. | Native value beyond the website: native navigation, device features, offline use, notifications. | Add real native features. |
| S-4.3 | likely | 4.3 spam | One codebase ships as several apps, or the category is crowded (wallpapers, templates, flashlights). | Several bundle IDs for one codebase in `eas.json`, flavors or schemes. | One app per idea, clearly different from near copies. | Merge the apps; add a real difference. |
| S-4.1 | likely | 4.1 copycats | Always. | App name, icon and branding. | Original name and icon; no other brand's trademark. | Rename; redraw. |
| S-1.2 | likely | 1.2 user-generated content | Users post, chat or comment, or an AI makes shareable content. | `report`, `block`, `flag`, moderation code; terms accepted at sign-up. | A content filter, a report flow, user blocking, a contact for complaints, and terms against abuse. | Add report and block; add a moderation queue. |
| S-1.3 | likely | 1.3 and 5.1.4 kids | The app is for children or in the Kids category. | Ad and analytics SDKs, outside links, purchases. | No third-party ads or analytics; a parental gate before links and purchases. | Remove the SDKs or leave the Kids category. |
| S-1.4.1 | likely | 1.4.1 medical claims | Health, medical or mental health claims. | Copy with `diagnose`, `cure`, `treat`, `blood pressure`, `glucose`, `therapy`, `depression`, `anxiety`, `crisis`. | No claim that the phone alone measures vital signs; accuracy claims backed; a "not medical advice" note where it applies; crisis content points to real help lines. | Soften the claim; add the note and help links. |
| S-4.7 | possible | 4.7 chatbots and mini apps | The app hosts a chatbot or runs remote mini apps. | Chat UI calling a model; a web view that runs remote apps. | Content filtering, reporting and blocking; an age limit where content goes beyond the rating. | Add filter, report and age handling. |
| S-5.2 | possible | 5.2 intellectual property | Third-party names, logos, music or fonts. | Asset folders; brand names in copy. | You own or license every asset. | Replace the asset. |
| S-5.6.1 | possible | 5.6.1 review prompts | The app asks for ratings. | `requestReview`, `expo-store-review`, `in_app_review`, a custom rating dialog. | Only the system review API; no custom dialog that filters unhappy users. | Use the system API. |
| S-ENC | polish | Export compliance *(check page)* | Every iOS build. | `ITSAppUsesNonExemptEncryption` in `Info.plist`, or `usesNonExemptEncryption` in `app.json`. | The key is set (`false` when the app only uses the system's HTTPS). | Add the key. |
| S-ICON | polish | 2.1 and 2.3 assets | Always. | The 1024 px icon has transparency; the launch screen is missing. | A 1024 × 1024 icon without transparency. | Flatten the icon. |
| S-IPAD | possible | 2.4.1 iPad | An iPhone app declares iPad support. | `supportsTablet`, `TARGETED_DEVICE_FAMILY`. | It works on iPad, with iPad screenshots; or it is iPhone-only. | Fix layouts, or set iPhone only. |

## Google Play

| ID | Weight | Rule | Applies when | Look for | Pass | Fix |
| --- | --- | --- | --- | --- | --- | --- |
| S-G-DS | likely | Data safety section | Always. | Every SDK in `package.json`, `build.gradle(.kts)`, `pubspec.yaml` (analytics, crash, ads, attribution, purchases, push); network calls that send user content. Compare with the Play Console answers (`console`). | The form covers all data sent off the device by you and by SDKs, and matches the privacy policy. | Update the form from the SDK list; read each SDK's own Data safety guide. |
| S-G-DEL | likely | Account deletion | Users can create an account. | The account signals from S-5.1.1v; a public web page for deletion requests. | An in-app path and a web link that works without the app, named in Play Console (`console`). | Build the web page; enter its URL in Play Console. |
| S-G-PERM | likely | Sensitive permissions | The manifest asks for sensitive permissions. | `AndroidManifest.xml` and `expo.android.permissions`: `READ_SMS`, `READ_CALL_LOG`, `ACCESS_BACKGROUND_LOCATION`, `READ_CONTACTS`, `READ_MEDIA_IMAGES`, `MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, `USE_FULL_SCREEN_INTENT`, `SCHEDULE_EXACT_ALARM`, `SYSTEM_ALERT_WINDOW`. | Each one serves a core feature; SMS and call log only for default handlers; background location, broad storage and package queries have a declaration; photos use the system picker. | Remove the permission (`tools:node="remove"`) or file the declaration. |
| S-G-API | likely | Target API level | Every release. | `targetSdkVersion` / `targetSdk` in Gradle; `expo-build-properties`; Flutter's target setting. | New apps and updates target Android 16 (API 36) since 2026-08-31. | Raise the target and test the behavior changes. |
| S-G-BILL | likely | Payments: Play Billing | Digital goods or subscriptions. | `com.android.billingclient`, `react-native-purchases`, `react-native-iap`; problems: `stripe`, `paypal`, web checkout links. | All digital purchases use Play Billing, unless the app is enrolled in an allowed alternative billing program for that country. | Move to Play Billing; remove outside links. |
| S-G-SUB | likely | Subscriptions | Subscriptions. | Paywall copy; a link to `play.google.com/store/account/subscriptions`. | Price, billing period, auto-renewal and whether a subscription is required are clear up front; a yearly price is not shown only as a monthly number; an easy cancel path. | Fix the price display; add the manage link. |
| S-G-TRIAL | likely | Subscriptions: free trials | A trial or intro price. | `freeTrial`, `introductory` in paywall code. | Before sign-up: trial length, price after, what is included, that it turns into a paid plan, and how to cancel. | Add the text. |
| S-G-UGC | likely | User-generated content *(check page)* | Users post or chat, or an AI chat exists. | Report and block UI, moderation. | In-app report and block, filtering, terms. | Add them. |
| S-G-AI | possible | AI-generated content *(check page)* | Generative AI features. | Model calls, image generation. | Users can report offensive AI output in the app. | Add a report action. |
| S-G-HEALTH | likely | Health apps and Health Connect | Health data. | `androidx.health.connect`, health packages, `BODY_SENSORS`. | Never used for ads; the Health Connect declaration is done (`console`). | Declare or remove. |
| S-G-FGS | likely | Foreground service types *(check page)* | Foreground services. | `android:foregroundServiceType`, `FOREGROUND_SERVICE_*`. | A declared type and a Play Console justification. | Add them. |

## Quick sweeps

Run these first to find which rows apply (adjust the paths to the stack):

- Outside payments: `stripe|paypal|paddle|lemonsqueezy|buy\.stripe|checkout\.session`
- Restore: `restorePurchases|AppStore\.sync|restoreCompletedTransactions`
- Account deletion: `deleteUser|delete[-_ ]?account|admin\.deleteUser|auth/revoke`
- Login providers: `GoogleSignin|fbsdk|signInWithOAuth|expo-apple-authentication|ASAuthorizationAppleID`
- Tracking: `AppsFlyer|adjust|branch|google-mobile-ads|advertisingIdentifier|requestTrackingAuthorization`
- iOS permission strings: `NS[A-Za-z]+UsageDescription`
- Android permissions: `uses-permission|android\.permission`
- Privacy manifest: files named `PrivacyInfo.xcprivacy` outside `node_modules`
- Billing: `billingclient|react-native-purchases|react-native-iap|in_app_purchase`
- Targets: `targetSdk|compileSdk|IPHONEOS_DEPLOYMENT_TARGET`
- Placeholders in visible strings: `lorem ipsum|TODO|coming soon|localhost|staging\.`
- Health claims: `diagnos|cure|treat|blood pressure|glucose|medical advice`
- Data sent to AI: `api\.openai\.com|api\.anthropic\.com|generativelanguage`

## Limits

- This is a pre-check, not legal advice and not a promise of approval. Reviewers decide.
- Console-only items cannot be proven from code; they stay `console`.
- Rows marked *(check page)* use documentation the research could not load in full on 2026-12-17.
- Rule numbers move when the stores update their policies. The read date is at the top.
