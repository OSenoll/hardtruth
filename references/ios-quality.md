# iOS quality reference

What makes an iOS app feel finished: onboarding, permissions, notifications, paywall, accessibility, design, errors, performance, localization, polish, settings, system features and the store page. Weights: `must` = 3, `should` = 2, `nice` = 1 (see "Module score" in `report-format.md`).

Inspired by [A Best-in-Class iOS App](https://www.swiftjectivec.com/introducing-the-best-in-class-book) by Jordan Morgan. Every check here is written in our own words; the page numbers point to where the book teaches the topic. Buy the book for the reasoning and the Swift code. The React Native and Expo hints are ours, not the book's.

## How to use

- A grep hit is a lead, not a pass. Read the code at the hit, then judge.
- Some checks need the running app (largest text size, VoiceOver, Reduce Motion). From the repo alone, mark them `unknown` and say how to test them, unless the code makes the answer clear.
- Rules that the stores enforce (account deletion, Sign in with Apple, privacy manifest, paywall legal text, review prompts) live in `store-review.md`. They are not repeated here.
- Android and web products skip this module; say so in one line.

## 1. Onboarding and first launch (Book 3, "Onboarding" p.612)

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-ONB-1 | must | Can the user skip or leave onboarding at any step? | People who already know the app, or dislike being forced, leave if there is no exit. | RN/Swift: find the onboarding screens; look for a Skip / Close / "Not now" control on every step, not only the first. | Onboarding, p.619 |
| Q-ONB-2 | should | Does onboarding show only the value of the app and nothing heavy (no long terms, no feature carousel of many items)? | First impressions are short; extra screens cost users. | Count onboarding steps in the flow file; flag more than about 3 value screens before the first real action. Look for a modal with full terms. | Onboarding, p.613 |
| Q-ONB-3 | must | Is onboarding quick, with no loading spinner or media download that blocks the first screen? | A wait before any value is an early exit. | grep for `Video`, `expo-av`, `fetch(` inside onboarding components; check that media is bundled or prefetched in the background. | Onboarding, p.622 |
| Q-ONB-4 | should | Can the user open onboarding or a tutorial again later (Settings or Help)? | Some people install to look around and want the tour later. | grep Settings screen for a "replay", "tutorial", "how it works" row that resets the seen flag. | Onboarding, p.619 |
| Q-ONB-5 | should | Is the "seen onboarding" flag stored, and is it skipped on a reinstall or second device when data syncs? | Repeating the same intro on every device is annoying. | RN: `AsyncStorage` / `SecureStore` key for onboarding-done; check whether the flag is also read from the backend profile. Swift: `UserDefaults`, `NSUbiquitousKeyValueStore`. | Onboarding, p.620-623 |
| Q-ONB-6 | should | Is sign-in or account creation delayed until the user has seen what the app does? | A sign-up wall before any value loses people who only wanted a look. | Check the routing gate (`app/index.tsx`, root layout, `WindowGroup`): can an unauthenticated user reach a real screen? | Onboarding, p.625 |
| Q-ONB-7 | nice | If legal text is needed, is it shown small and out of the way but still reachable? | Required, but nobody wants a wall of it. | grep for terms / privacy links in onboarding; check they are links or footnote text, not a blocking modal. | Onboarding, p.624 |
| Q-ONB-8 | should | Does the onboarding layout survive rotation, the largest text size and a small phone (it scrolls, it does not clip)? | The simplest screen breaks first when text grows. | RN: `ScrollView` wrapper on each step, no fixed heights on text containers. Run the app at the largest accessibility size and look. | Onboarding, p.618-619 |

## 2. Permissions and privacy

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-PRV-1 | must | Does every permission request come after a plain-language reason, at a moment that makes sense, and not as the first thing on launch? | A cold system prompt gets denied, and a denial cannot be asked again. | RN: grep `requestPermissionsAsync`, `requestPermission`, `Notifications.requestPermissionsAsync`, `Camera.request`; check the call site is inside a user action or a pre-prompt screen. Swift: `requestAuthorization`. | Notifications p.1233; Security and Privacy p.1262 |
| Q-PRV-2 | must | Is the permission state checked again every time the data is used, not just once? | People can switch permissions off in Settings at any time. | grep `getPermissionsAsync`, `getForegroundPermissionsAsync`, `authorizationStatus`; check the check runs on foreground / before reads. | Security and Privacy p.1262 |
| Q-PRV-3 | must | When a permission is denied, does the app explain what is lost and offer a button that opens system Settings? | A dead end is worse than a clear next step. | RN: `Linking.openSettings()` or `Linking.openURL('app-settings:')`. Swift: `UIApplication.openSettingsURLString`. | Security and Privacy p.1262 |
| Q-PRV-4 | must | Does every `Info.plist` / `app.json` usage-description string state a real, specific reason? | Vague or missing reasons crash the app or invite App Review rejection. | `app.json` / `app.config.*` `ios.infoPlist` keys `NS*UsageDescription`; Swift `Info.plist`. Check each requested capability has one and the text names the benefit. | Security and Privacy p.1269 (Face ID example) |
| Q-PRV-5 | should | If the app tracks behavior, is it clear what is collected and can the user turn it off in the app? | Trust, and the privacy label on the store must match reality. | grep analytics SDK init (`posthog`, `amplitude`, `mixpanel`, `Sentry`, `ATTrackingManager`); find a Settings toggle that actually disables the SDK. | Security and Privacy p.1264 |
| Q-PRV-6 | must | Are sensitive values (tokens, secrets, keys) in the Keychain, and not in plain storage? | Plain storage is readable on a backed-up or jailbroken device. | RN: `expo-secure-store` / `react-native-keychain`; flag tokens in `AsyncStorage`. Swift: Keychain Services, flag `UserDefaults` for secrets. | Security and Privacy p.1266 |
| Q-PRV-7 | should | Do text fields set the right content type (email, password, one-time code, name, address)? | Autofill, strong password prompts and privacy tools depend on it. | RN: `textContentType`, `autoComplete`, `keyboardType`. Swift: `textContentType`. | Security and Privacy p.1265; Text that Works p.937 |
| Q-PRV-8 | should | If the app uses Face ID or a passcode lock, does it start on a user tap, and does it have a fallback and a usage string? | An automatic scan prompt feels abrupt; a missing string crashes. | RN: `expo-local-authentication`; check `NSFaceIDUsageDescription` and a fallback path. Swift: `LAContext`. | Security and Privacy p.1268-1272 |
| Q-PRV-9 | nice | Are third-party SDKs few, and is each one justified? | Each SDK adds privacy exposure and launch cost. | List `package.json` dependencies / Podfile; flag unused ones and ad or tracking SDKs. | Security and Privacy p.1273; Launch Time p.631 |
| Q-PRV-10 | nice | Is any data sync (iCloud, backend) described clearly to the user, and is it opt-in when the data is personal? | People care where their notes and goals go. | grep settings copy for sync / cloud text; check the first-run flow. | Security and Privacy p.1257-1262 |

## 3. Notifications

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-NTF-1 | must | Is the notification permission asked with a "Allow notifications so ..." style benefit line, not cold? | The reason shown before the system prompt decides the yes rate. | grep for the pre-prompt screen text near `requestPermissionsAsync`. | Notifications p.1233 |
| Q-NTF-2 | should | Are notifications given an interruption level that matches their urgency (passive, active, time sensitive)? | Misuse makes the app noisy or gets it muted. | RN: `expo-notifications` content `interruptionLevel`, or server APNs payload `interruption-level`. Swift: `UNNotificationInterruptionLevel`. | Notifications p.1234 |
| Q-NTF-3 | should | Is there an in-app notification settings screen, and is it linked from the system Settings page? | Users want to tune categories without leaving the app. | Swift: `.providesAppNotificationSettings` and `openSettingsFor`. RN: a Settings row with per-type toggles. | Notifications p.1236 |
| Q-NTF-4 | should | Is the right trigger type used (time interval, calendar, location) and are stale scheduled ones cancelled when the user changes a setting? | Orphan notifications keep firing after the user asked them to stop. | grep `scheduleNotificationAsync`, `cancelScheduledNotificationAsync`, `UNCalendarNotificationTrigger`. | Notifications p.1232 |
| Q-NTF-5 | must | Does tapping a notification open the right screen, and does it work from a cold start? | A tap that lands on the home screen feels broken. | RN: `addNotificationResponseReceivedListener` and `getLastNotificationResponse`; Swift: `didReceive response`. | Notifications p.1223-1231 |
| Q-NTF-6 | nice | Is notification testing documented (simulated payload)? | Repeatable tests prevent silent regressions. | Look in docs/scripts for `xcrun simctl push` or equivalent. | Notifications p.1237 |

## 4. Paywall, in-app purchase, subscriptions, refunds

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-PAY-1 | must | Does the paywall explain the value of the paid plan, not only the price? | A price alone feels like a demand; value feels like a reason. | Read the paywall component: look for benefit rows, imagery and copy beyond the price block. | In-App Purchases p.689-691 |
| Q-PAY-2 | should | Is it clear what is free and what is paid, without making the free part look bad? | Informed choice builds trust. | Paywall component: free vs paid comparison or a list of what unlocks. | In-App Purchases p.691-693 |
| Q-PAY-3 | should | Is the time before the first paywall chosen on purpose (discoverable locks, onboarding step with a demo, or after repeated use)? | A sales pitch at the first second feels cheap. | Find where the paywall is presented (route gate, `presentPaywall`); describe when a new user first sees it. | In-App Purchases p.693-699 |
| Q-PAY-4 | nice | If paid features are visible in the free tier, are they clearly marked (lock or "Pro" label)? | Avoids a "gotcha" feeling. | grep for lock icon / "Pro" badge near gated controls. | In-App Purchases p.695 |
| Q-PAY-5 | must | Does the paywall have a visible, easy-to-hit close control when it is not a hard gate? | A hidden close button reads as a trap and risks review problems. | Paywall component: close/X/"Not now" with a reasonable tap target and contrast. | In-App Purchases p.704 |
| Q-PAY-6 | must | For a trial, does the screen state today, the reminder date and the first charge date? | No surprise charges, fewer refunds. | Paywall copy: dates and amounts from the store product (`introductoryPrice`, trial period), not hard-coded text. | In-App Purchases p.703 |
| Q-PAY-7 | should | Does the promo copy follow the user's real state (eligible for trial, already used trial, already subscribed)? | A "Try free" button for a used trial is a false promise. | RN: RevenueCat `customerInfo`, `introEligibility`; Swift: StoreKit `isEligibleForIntroOffer`. Check copy branches. | In-App Purchases p.704 |
| Q-PAY-8 | must | Can the user see their plan, renewal date and manage or cancel it from inside the app? | It reduces support load and refund requests. | RN: RevenueCat `managementURL`, `Purchases.showManageSubscriptions`. Swift: `AppStore.showManageSubscriptions`. Check a Settings row exists. | In-App Purchases p.702 |
| Q-PAY-9 | should | Is there a way to start a refund request from the app, and is the result handled? | Easy refunds cost less than angry reviews. | Swift: `Transaction.beginRefundRequest`. RN: a link to Apple's refund page or support path. | In-App Purchases p.701 |
| Q-PAY-10 | must | Is "Restore purchases" present and working? | Required by store rules; needed on new devices. | grep `restorePurchases`. | In-App Purchases p.702 (subscription status section) |
| Q-PAY-11 | must | Is the sales copy honest (no fake urgency, no hidden costs, no tricks)? | A bad reputation costs more than a few conversions. | Read the paywall copy and compare with the store product; flag countdowns and fake scarcity. | In-App Purchases p.704 |
| Q-PAY-12 | nice | Are all paywall states tested (not subscribed, trial, active, expired, grace, billing retry)? | State bugs show the wrong screen to paying users. | Look for StoreKit test config (`.storekit`) or sandbox test notes. | In-App Purchases p.704-705 |

## 5. Accessibility

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-ACC-1 | must | Does every tappable element that has no visible text (icon button, image button) have an accessibility label? | VoiceOver users hear nothing or "button". | RN: `accessibilityLabel` on `Pressable`/`TouchableOpacity` that contain only an icon. grep for `<Pressable` with `Icon` child and no label. Swift: `.accessibilityLabel`. | VoiceOver p.34; UIAccessibility p.22-30 |
| Q-ACC-2 | must | Are the role and state correct (button, header, link, selected, disabled, checked)? | Gives the right spoken type and state. | RN: `accessibilityRole`, `accessibilityState`. Swift: `.accessibilityAddTraits(.isButton)`, `.isHeader`. | VoiceOver p.39-41 |
| Q-ACC-3 | must | Does text follow the user's text size setting, with no blanket opt-out? | Fixed text locks out people who need big text. | RN: grep `allowFontScaling={false}`; check `maxFontSizeMultiplier` is generous, not 1.0. Swift: text styles, `UIFontMetrics`, no fixed `.font(.system(size: N))`. | Dynamic Type p.191-208; Text that Works p.927 |
| Q-ACC-4 | must | Does the layout still work at the largest accessibility text size (no clipping, wraps or scrolls)? | Big text breaks fixed layouts. | Test in simulator with Larger Accessibility Sizes. RN: `ScrollView` around screens, `flexWrap`, `minHeight` not `height` on text rows. | Dynamic Type p.209-222; Text that Works p.929 |
| Q-ACC-5 | should | Do side-by-side rows switch to stacked layout when text is large? | Horizontal rows clip first. | RN: use `PixelRatio.getFontScale()` or `useWindowDimensions` to switch `flexDirection`. Swift: `dynamicTypeSize.isAccessibilitySize`. | Dynamic Type p.214 |
| Q-ACC-6 | must | Does the app respect Reduce Motion (animations tone down or turn off)? | Motion can cause nausea or vertigo. | RN: `AccessibilityInfo.isReduceMotionEnabled`, Reanimated `useReducedMotion`; grep long animations, parallax, auto-play Lottie. Swift: `accessibilityReduceMotion`. | User Preferences in SwiftUI p.277; Adaptable Interfaces p.236 |
| Q-ACC-7 | should | Is meaning never carried by color alone (error, success, selected)? | Color-blind users and Differentiate Without Color. | Look for red/green-only states; check an icon or text accompanies them. RN: `AccessibilityInfo` has no direct flag, so inspect the design. | User Preferences in SwiftUI p.278 |
| Q-ACC-8 | must | Is text contrast at least 4.5:1 (7:1 for small or custom colors)? | Low contrast is unreadable in sunlight and for low vision. | Extract text and background token pairs from the theme file; compute contrast; run Accessibility Inspector Audit. | Dark Mode p.1109; Accessibility Inspector p.365-376 |
| Q-ACC-9 | should | Does it honor Reduce Transparency and Bold Text (no blur-only legibility)? | Blur over busy content fails for some users. | RN: `AccessibilityInfo.isReduceTransparencyEnabled`, `isBoldTextEnabled`; check blurs have a solid fallback. | User Preferences in SwiftUI p.275; Adaptable Interfaces p.232 |
| Q-ACC-10 | should | Is the reading order and grouping sensible (cards grouped into one element, decorative items hidden)? | Too many stops make VoiceOver tiring; too few hide controls. | RN: `accessible={true}` on cards with a combined label, `accessibilityElementsHidden`, `importantForAccessibility`. Swift: `.accessibilityElement(children: .combine)`. | VoiceOver p.43-47; SwiftUI Techniques p.324-328 |
| Q-ACC-11 | must | Do swipe-only or long-press-only actions have an accessible equivalent (custom actions)? | Gesture-only features are invisible to VoiceOver and Switch Control. | RN: `accessibilityActions` + `onAccessibilityAction`. Swift: `.accessibilityAction`. grep `PanResponder`, `Swipeable`, `onLongPress`. | Custom and System Actions p.76-87 |
| Q-ACC-12 | must | Does a custom modal or sheet have a way to close with the VoiceOver escape gesture and keep focus inside? | Users get trapped in a custom overlay. | RN: `accessibilityViewIsModal`, `onAccessibilityEscape`, `Modal` usage. Swift: `accessibilityPerformEscape`, `.accessibilityAddTraits(.isModal)`. | VoiceOver p.45-47; Navigation and Interactions p.177 |
| Q-ACC-13 | should | When content changes after an action (new screen, toast, error), is it announced or is focus moved? | A silent change leaves VoiceOver users unaware. | RN: `AccessibilityInfo.announceForAccessibility`, `setAccessibilityFocus`. Swift: `AccessibilityNotification.Announcement`. | Posting and Consuming Notifications p.246-269 |
| Q-ACC-14 | should | Do meaningful images have text alternatives, and decorative ones are hidden? | Silent images lose information; noisy ones slow users. | RN: `Image` with `accessibilityLabel` or `accessible={false}`. Swift: `Image(decorative:)`. | Image Adjustments p.152-161; VoiceOver p.43 |
| Q-ACC-15 | should | Do sliders, steppers and custom controls expose a value ("3 of 10")? | Without a value, the control is unusable. | RN: `accessibilityValue={{min,max,now,text}}`. Swift: `.accessibilityValue`. | UIAccessibility p.32 |
| Q-ACC-16 | should | Are tap targets at least about 44 points? | Small targets are hard for motor-impaired users and everyone outdoors. | RN: `hitSlop`, `minHeight: 44` on icon buttons. grep small `width: 24/28` Pressables. | Design: Gestures p.563; Accessibility Inspector audit p.365 |
| Q-ACC-17 | should | Does the team run the Accessibility Inspector audit and a VoiceOver pass as a routine step? | Accessibility drifts without checks. | Look for a release checklist, CI note or test doc mentioning audit / VoiceOver. | Accessibility Inspector p.356-378; Epilogue p.384 |
| Q-ACC-18 | nice | Is there a "Reduce Motion" style option or setting for GIFs and auto-playing media? | Auto-playing loops bother many users. | RN: check Lottie / video `autoPlay`, respect the system flag. | Accessibility Settings p.345 |
| Q-ACC-19 | nice | Does the app work with Voice Control and Switch Control (visible labels match spoken names)? | Voice users say the label they see. | Check visible button text equals `accessibilityLabel` (not a different phrase). | Voice Control p.99; Switch Control p.88 |

## 6. Design, navigation, feedback and copy

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-DES-1 | must | Do destructive actions ask for confirmation or offer undo? | Accidental deletes destroy trust and data. | grep `Alert.alert` near delete/remove; look for an undo snackbar or `UndoManager`. | Feedback and Reinforcement p.505-517; Undo and Redo p.812 |
| Q-DES-2 | should | Does every user action get feedback (visual change, state banner, confirmation)? | People need to know their action worked. | Spot-check save, send, complete flows for a visible success state. | Feedback and Reinforcement p.510-517 |
| Q-DES-3 | should | Is feedback kept in proportion (not every tap fires a sound, banner and animation)? | Overload turns feedback into noise. | Count feedback calls in a common flow. | Feedback and Reinforcement p.518 |
| Q-DES-4 | must | Does every modal screen have an obvious exit control? | A modal without an exit traps the user. | grep modal/sheet components for Close / Cancel / drag-dismiss. | Modality p.501 |
| Q-DES-5 | should | Are navigation patterns standard (tabs for top-level, back navigation, no chevron on a modal)? | Familiar patterns need no learning. | Read the navigation layout; check tab count (about 5) and back-gesture support. | Navigation p.450-467; Bars p.475 |
| Q-DES-6 | should | Is tab or navigation selection kept when the user returns? | Losing place feels like a bug. | RN: persisted navigation state or tabs that stay mounted. | Navigation p.464 |
| Q-DES-7 | should | Are colors from a small set of semantic tokens, with text hierarchy done by color and weight? | Consistency and easier dark mode and contrast fixes. | Theme file: count distinct colors; grep hex literals in components. | Color p.520-540 |
| Q-DES-8 | should | Is copy short, plain and verb-led, with no jargon or raw developer error text? | Users read fast and fear technical words. | grep UI strings for "error", "failed", "null", "exception", "undefined"; check button labels start with a verb. | Copy p.541-550 |
| Q-DES-9 | should | Are dates, currency and plurals formatted with the locale APIs (not string concatenation)? | Hand-built strings break in other languages. | RN: `Intl.DateTimeFormat`, `Intl.NumberFormat`, `Intl.PluralRules`, i18n plural keys. grep `+ " item"` style joins. | Copy p.547-550 |
| Q-DES-10 | nice | Is app voice consistent across screens, store text and website? | A consistent voice builds trust. | Compare sample strings; compare website tone. | Finding Your App's Voice p.438; Your App's Website p.1000 |
| Q-DES-11 | should | Does the layout respect safe areas and the home indicator, without hard-coded status bar heights? | Content hidden under the notch or home bar. | RN: `react-native-safe-area-context`, grep `paddingTop: 20/44/47`. | Device Considerations p.573-583 |
| Q-DES-12 | nice | Does the app avoid complex hidden gestures, and is each gesture also available by a visible control? | Hidden gestures are not found. | grep gesture handlers; check a visible alternative exists. | Gestures p.563-571 |

## 7. Loading, empty states, errors

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-LOD-1 | should | Do loads over about 10 seconds show real progress, not an endless spinner? | An endless spinner reads as frozen. | grep `ActivityIndicator`; find long operations (upload, AI call, export) and check for progress or step text. | Loading States p.722-725, 729 |
| Q-LOD-2 | should | Is the loading indicator honest (never shows more progress than done)? | Fake progress frustrates people. | Read progress bar code; flag timers that fill on their own. | Loading States p.723 |
| Q-LOD-3 | must | Does every list and data screen have an empty state with a hint and a clear next action? | A blank screen looks broken. | grep list components for `ListEmptyComponent`. Swift: `ContentUnavailableView`. | Reloading Data p.866-876 |
| Q-LOD-4 | must | Does every failed load show a human message with a retry action? | Errors will happen; silence or a stack trace is worse. | grep `catch` blocks in data hooks; check UI shows a message and retry, not just `console.log`. | Loading States p.728; Copy p.541 |
| Q-LOD-5 | nice | If skeleton placeholders are used, do they match the real layout? | Wrong shapes cause a visual jump. | Compare skeleton component to the final component. | Loading States p.730 |
| Q-LOD-6 | should | Is cached local data shown immediately (without an animated reload)? | Showing data right away feels faster. | Check screens render from local store first, then refresh. | Reloading Data p.864 |
| Q-LOD-7 | nice | Is pull-to-refresh used only for refreshing existing content? | It is a known pattern with a narrow meaning. | grep `RefreshControl`. | Loading States p.726 |
| Q-LOD-8 | must | Does the app save in-progress user input so a crash or background kill does not lose it? | Lost drafts are the worst failure. | grep draft persistence (`AsyncStorage` writes on change); Swift `SceneStorage`. | Feedback p.505; State Restoration p.736-751 |

## 8. Performance and launch

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-PRF-1 | must | Does the app reach an interactive first screen quickly (target under about half a second native; keep JS startup work minimal)? | Slow launch is the first bad impression. | RN: measure TTI in a Release build on an older device; read root layout for blocking work. | Launch Time p.627-628 |
| Q-PRF-2 | must | Is startup work minimal (no network, heavy parsing or big storage reads before the first frame)? | Everything done at launch delays the screen. | RN: `app/_layout.tsx` / `App.tsx` effects; flag awaits before `SplashScreen.hideAsync`. Swift: `didFinishLaunching`, `willConnectTo`. | Launch Time p.632 |
| Q-PRF-3 | should | Are unused libraries removed? | Extra code costs launch and size. | Compare `package.json` against imports (`depcheck`). | Launch Time p.631 |
| Q-PRF-4 | nice | Is launch measured in Release mode, on several devices, and tracked between versions? | Debug builds mislead. | Look for a performance test, Xcode Organizer notes or a Sentry/MetricKit setup. | Launch Time p.635-637 |
| Q-PRF-5 | must | Do long lists use virtualized components with stable keys and cheap items? | Janky scrolling is visible. | RN: `FlatList`/`FlashList` instead of `ScrollView` + `map`; `keyExtractor`; no inline heavy functions. Swift: lazy stacks. | Scrolling Performance p.653-672 |
| Q-PRF-6 | should | Is heavy work (image decode, parsing, sorting) off the main thread? | Main-thread blocking freezes taps. | RN: look for large synchronous loops in render, large images without resize, `expo-image` use. | Scrolling Performance p.658-671 |
| Q-PRF-7 | should | Are images sized to display size and decoded efficiently? | Oversized images cost memory and frame time. | grep `Image` sources with large assets; check `contentFit`, `resizeMode`, thumbnails. | Scrolling Performance p.671 |
| Q-PRF-8 | nice | Does the app reduce background work when Low Power Mode is on? | Respecting battery earns goodwill. | Swift: `ProcessInfo.processInfo.isLowPowerModeEnabled`. RN: `expo-battery` `isLowPowerModeEnabledAsync`. | Reacting to Low Power Mode p.1140-1148 |

## 9. Localization

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-LOC-1 | must | Are all visible strings in translation files, with none hard-coded in components? | Hard-coded strings never get translated. | RN: grep JSX text literals and `title="..."` outside `t(`; i18n coverage script. Swift: `String(localized:)`, `LocalizedStringKey`, `.xcstrings`. | Localization p.774-777 |
| Q-LOC-2 | should | Do layouts survive long translations (German, Russian) and short CJK text? | Text length varies a lot by language. | Test the longest language; check no fixed widths on text. | Localization p.775-777 |
| Q-LOC-3 | should | Does the layout flip for right-to-left languages (leading/trailing, not left/right)? | Arabic and Hebrew users get a broken UI. | RN: `I18nManager`, `start`/`end` style props instead of `left`/`right`, `writingDirection`. Swift: `leading` / `trailing`. | Localization p.777-780 |
| Q-LOC-4 | should | Are units, dates, numbers, currency and measurements locale-aware? | Imperial-only or US date formats confuse others. | RN: `Intl`, `expo-localization`; grep hard-coded `$`, `MM/dd`. | Localization p.784-786 |
| Q-LOC-5 | nice | Are color and icon meanings checked for other regions (for example red)? | Meaning changes by culture. | Review the design, especially success and error colors and gestures. | Localization p.778 |
| Q-LOC-6 | should | Is the language testable by a launch setting or developer switch? | Teams test what is easy. | Look for a language override or scripts that run the app in each locale. | Localization p.779-783 |
| Q-LOC-7 | nice | Does slang or a clever line get checked per language before shipping? | Jokes can turn into nonsense when translated. | Compare source and translation of voice-heavy strings; check a glossary exists. | Localization p.778 |

## 10. Haptics, motion and feedback polish

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-HAP-1 | should | Are haptics used for meaningful moments (success, warning, error, selection), not on every button? | Overuse makes haptics meaningless. | RN: grep `expo-haptics` (`impactAsync`, `notificationAsync`, `selectionAsync`); count call sites. Swift: `UIImpactFeedbackGenerator`. | Haptics p.802-811 |
| Q-HAP-2 | should | Is the haptic type matched to the meaning (success to success, error to error)? | Users already know the system language. | Review each call's feedback type against the event. | Haptics p.805-807 |
| Q-HAP-3 | should | Is there a setting to turn haptics off? | Some people dislike them. | grep for a haptics preference gating calls (a wrapper is best). | Haptics p.810 |
| Q-HAP-4 | nice | Are small animations used to explain change (not to decorate), with sensible timing? | Good motion informs; bad motion delays. | Review animation durations (about 0.2 to 0.4 s typical) and purpose. | Micro Animations p.791-801 |
| Q-HAP-5 | nice | Do big changes of layout appear without an animation that slows the user? | Fancy transitions on major changes feel slow. | Review `LayoutAnimation` / list reloads on whole screen swaps. | Reloading Data p.864 |

## 11. Settings, account, data in and out

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-SET-1 | should | Does Settings include: notifications, haptics/sound, subscription management, privacy/tracking, help/support, replay onboarding? | A complete Settings screen answers most user questions. | Read the Settings screen rows. | Onboarding p.620; IAP p.702; Security p.1264 |
| Q-SET-2 | should | Can the user export or share their own data in a standard format? | Data ownership builds trust. | grep `Share.share`, `expo-sharing`, `expo-file-system` export; Swift: `Transferable`, `ShareLink`. | Getting Data In and Out p.968-987 |
| Q-SET-3 | should | Is the share or export flow obvious, with progress when it is slow, and clear about supported formats? | A silent export looks broken. | Read export UI. | Getting Data In and Out p.976-982 |
| Q-SET-4 | nice | Does copy and paste work on content people expect to copy? | Basic expectation on a phone. | grep `Clipboard`, `selectable` on `Text`. | Getting Data In and Out p.983 |
| Q-SET-5 | should | Is there a clear support path (email or form) inside the app? | Users who cannot reach you leave bad reviews. | grep `mailto:` / support link in Settings. | Your App's Website p.1000-1010 |

## 12. System integration (widgets, Siri Shortcuts, Spotlight, quick actions, deep links)

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-SYS-1 | should | If a widget exists, does it start small, refresh only the widget that changed, and stay within the reload budget? | Over-reloading gets ignored by the system. | Swift: `WidgetCenter.shared.reloadTimelines(ofKind:)` rather than `reloadAllTimelines()`. RN: `expo-widgets` / `@bacons/apple-targets` setup files. | WidgetKit p.1378-1400 |
| Q-SYS-2 | nice | Does the app tell users that widgets exist and how to add them? | Widgets are hard to discover. | grep Settings / onboarding for a widget hint. | WidgetKit p.1400 |
| Q-SYS-3 | nice | Are common actions exposed through App Intents (one shared code path for the app, widgets and Shortcuts)? | One definition serves Siri, Spotlight and widgets. | Swift: `AppIntent`, `AppShortcutsProvider`. RN: native module or Expo config plugin for intents. | Siri Shortcuts p.1291-1307 |
| Q-SYS-4 | nice | Are shortcuts limited to quick, self-contained actions, with sensible order and short phrases? | There is a small limit and low value for long flows. | Read `AppShortcutsProvider` list and phrases. | Siri Shortcuts p.1303-1306 |
| Q-SYS-5 | nice | Is user content indexed for Spotlight and kept in sync (updates and deletes)? | Stale items point to nothing. | Swift: `CSSearchableItem`, `CSSearchableIndex.deleteSearchableItems`. | Spotlight Search p.1325-1337 |
| Q-SYS-6 | nice | Do Home Screen quick actions have short names, predictable results and handle a logged-out or empty state? | They work from a cold install. | RN: `expo-quick-actions` or `app.json` `UIApplicationShortcutItems`. Swift: `UIApplicationShortcutItem`. | Quick Actions p.1338-1355 |
| Q-SYS-7 | must | Are URL schemes and universal links validated (no destructive actions, bad parameters rejected)? | Any app or web page can call them. | RN: `Linking.addEventListener('url')`, `expo-linking`; read the handler for validation. Check no "delete" route is callable by URL. | URL Schemes p.1414-1419 |
| Q-SYS-8 | should | Is a universal link / associated domain set up with an `apple-app-site-association` file? | Links open the app instead of a browser page. | `app.json` `ios.associatedDomains`; check the website serves `/.well-known/apple-app-site-association`. | Your App's Website p.1004-1006 |
| Q-SYS-9 | nice | Does the app restore the user's place after being killed (state restoration)? | Returning to the same screen feels polished. | Swift: `NSUserActivity`, `SceneStorage`. RN: persisted navigation state. | State Restoration p.736-751 |
| Q-SYS-10 | must | Does Dark Mode work everywhere (semantic colors, no hard-coded white or black, images adapt)? | A half-dark app looks broken. | RN: `useColorScheme`, `userInterfaceStyle` in `app.json` (not forced `light` without reason), theme tokens. Swift: asset catalog with dark variants. | Dark Mode p.1102-1114 |

## 13. Website and store presence

| ID | Priority | Check | Why it matters | How to verify | Chapter, page |
|---|---|---|---|---|---|
| Q-WEB-1 | nice | Does the app website match the app's voice and promise? | A mismatch sets wrong expectations. | Compare site hero copy with in-app copy. | Your App's Website p.1000 |
| Q-WEB-2 | nice | Is there a press kit (short description, plain screenshots, contact)? | It makes press coverage easy. | Check for `/press` page with unframed screenshots and a contact line. | Your App's Website p.1002 |
| Q-WEB-3 | nice | Do the site pages have Open Graph tags (title, description, image) and a Smart App Banner? | Shared links look good and lead to the app. | grep site HTML for `og:title`, `og:image`, `apple-itunes-app` meta. | Your App's Website p.1006-1009 |

---

## Limits

- The book covers native iOS. Checks still apply to React Native, Expo and Flutter apps, but the platform hints differ.
- The book does not cover review prompts, app icons and launch screens, store screenshots, offline handling, account deletion, Sign in with Apple, privacy manifests or tracking prompts. Some of these are in `store-review.md`.
- This is a quality bar, not a rulebook: a `nice` fail is never a reason to delay a launch (Rule 3).
