# Offer reference

Answers one question: **is the thing you offer good enough to say yes to?** Growth asks whether people hear about the product. This file asks what they hear, and whether a stranger would want it, believe it, get it soon and find it easy.

The first four parts follow Alex Hormozi's value equation: people judge an offer by the result they want, how likely it feels, how long it takes and how much work it is ([his free lesson](https://www.acquisition.com/training/offers4)). The checks are in our own words and made for small apps. hardtruth is not affiliated with him or with Acquisition.com.

It is a way to think, not a formula. Never multiply or divide the parts, and never turn them into a price or a sales forecast.

Every check has an ID, a weight (`must` = 3, `should` = 2, `nice` = 1, see "Module score" in `report-format.md`), how to verify it, and the source. "Value equation" in the source column means the lesson above. Rules are in `playbook.md`.

## Where to look

Read the words a buyer reads, in the order they meet them:

1. Store name, subtitle, first lines of the description, screenshot captions (`fastlane/metadata`, `store/`, `docs/`, or text the founder pastes). On the web: title, `h1`, the first paragraph and the button. Browser extension: `name` and `description` in `manifest.json`.
2. The first screens, up to the first result the app gives.
3. The paywall or the pricing page.

Quote the exact words in every finding, with the file. A README or an internal document is not what buyers read: use it to learn the facts, never to pass a check. One exception: in idea mode the README can be the pitch. A buyer-facing text you cannot see is `unknown`, not a fail.

## Result

What changes for the buyer?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| O-1 | must | The first line a stranger reads names the result they get, not the feature or the category. | Read place 1. Pass if a stranger can say what is different for them afterwards. "Habit tracker with widgets" fails. "Fall asleep without your phone" passes. | Value equation |
| O-2 | should | The result is one the buyers already ask for, in their own words. | Compare the promise with reviews, user talks or competitor reviews the founder has. No such words anywhere: `unknown`. | Rule 10 |
| O-3 | should | The same main promise stands in the store or landing text, the first screens and the paywall. | Put the three lines side by side. Fail if a buyer meets a different promise on the way. | Phase 0 (one-sentence identity) |
| O-4 | should | The offer says how it differs from what the buyer does today. | Read place 1 for one clear difference from a competitor or the free way. "Better" and "smarter" are not differences. It can name the old way ("no more lists"); it never needs a competitor's name. | Rule 2 |

## Belief

Why should they think it works for them?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| O-5 | must | There is proof beside the promise: a real review, a real number, or the real product giving the result. | Look in places 1 and 3. A new app with no users passes with a real demo or the founder's own true result. | Value equation |
| O-6 | should | The buyer can see or try the product before they pay. | First screens before the paywall, a demo, a video of the real screens. | Rule 5 |
| O-7 | must | The founder can back every claim. | List each number, review, "proven" and health or money claim. Ask where it comes from. An invented one fails. A certain health or money result fails when the founder has no evidence for it ("so you get your money back"), also in a pitch: say what the product does instead. A claim the founder has not answered for yet is `unknown`. One person's result never backs a health or money claim: that needs real evidence, and S-1.4.1 in `store-review.md` applies. No claims at all: does not apply. | Honesty rule below |
| O-8 | should | The offer answers the buyer's biggest doubt, before or on the paywall. | Take the doubt from user talks, the newest personas report or the founder. Often: "I tried this kind of app before and stopped." Look for one line that answers it. | Value equation |

## Time

When do they get something?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| O-9 | must | The buyer gets a first useful result in the first session. | Count the screens from the first open to the first result, and write the number. A welcome text is not a result unless it is what the buyer came for. | Rule 5 |
| O-10 | should | The offer says when the first result comes, and the time is true. | Look for a time in places 1 to 3 ("tonight", "in 5 minutes"). Compare it with the count in O-9. | Value equation |
| O-11 | should | The buyer sees progress before the trial or the refund window ends. | Trial length against what the app shows by that day. More than half of 3-day trial cancellations happen on the first day (`benchmarks.md`). No trial and no refund window: does not apply. | Value equation, benchmarks |

## Effort

What does it cost them besides money?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| O-12 | must | Nothing is asked before the first result that the first result does not need. | List every account, form, permission and question before it. A question that shapes the result is fine. | Rule 5 |
| O-13 | should | The app does the hard part. | Look for defaults, templates, import or a ready first step. An empty screen with a plus button fails. | Value equation |
| O-14 | should | The offer says how much the buyer must do, and it is small and true. | Look for the daily or weekly effort in words ("one card a day"). Compare it with the app. | Value equation |

## Price and risk

Does saying yes feel safe?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| O-15 | should | The price stands beside something the buyer pays today. | Founder answer or place 3: a competitor, the current way, or what the problem costs. Compare with `## Prices` in `benchmarks.md`. An invented comparison fails O-7. No price yet: does not apply. | Rule 4 |
| O-16 | should | The buyer's risk is small and said beside the price: a trial, a refund, easy cancelling. | Place 3. A guarantee that exists but is not shown there fails. A promise the founder cannot keep fails too: Apple decides App Store refunds, so for App Store purchases an iOS app must not promise its own. On Google Play and on the web the developer can refund. No price yet: does not apply. | [Guarantees lesson](https://www.acquisition.com/training/offers8) |
| O-17 | should | The paywall sells the result first, and the features after it. | Read its first line and first benefit row. No paywall or pricing page yet: does not apply. | Value equation |

## Honesty

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| O-18 | must | No false pressure. No timer that starts again, no invented "3 left", no old price that nobody ever paid. | Search place 3 and the code for timers, stock counts and crossed-out prices. A real deadline or a real limit passes. No price and no pressure anywhere: does not apply. | [Scarcity lesson](https://www.acquisition.com/training/offers9): limits must be genuine |

Never invent a review, a number, a user or a result. This holds for the report and for every line you write for the founder.

A `[simulated]` finding never fails a check on its own. Use a personas report to know which doubt to look for (O-8) and whether the pitch was understood (O-1), then judge the real text.

## Weakest part

Name one part, the one to fix first:

1. If O-18 or O-7 fails, it is `honesty`. A better line on top of a false claim makes it worse.
2. Skip a part where no check passed or failed: list it as not known.
3. A part with a failed `must` comes before a part without one.
4. Between the parts that are left, take the lowest share of passed weight (passed ÷ passed plus failed). On a tie, take the first in this order: `result`, `belief`, `time`, `effort`, `price`. An easy, fast way to something nobody wants is still not wanted.
5. When nothing failed: `none`, or `unknown` when a `must` check that applies has no answer yet.

`top_fixes` starts with the weakest part, then the other failed `must` checks.

## Better offer

Write three lines, each beside the line that stands there now:

- **Store or landing line:** result, for whom, and by when, in one sentence.
- **First screen line:** the first thing the buyer gets today.
- **Paywall line:** the result, the proof, then the price and the way out.

Rules:

- Use only facts from the repo or the founder. A claim that O-7 marks `fail` or `unknown` is not a fact, also when it stands in the product today: leave an open slot. A fact nobody gave stays an open slot, for example `<how many people finished week one>`, with one line on how to get it.
- Use the buyers' own words when there are any.
- Write each line in the language of the text it replaces. The report itself follows the language rule in `report-format.md`.
- Keep a line that already works, and say so.
- When the product cannot keep the better promise yet, say what must change in the product first.
- **Store limits.** An app name has 30 characters in both stores, so the full sentence goes in the description's first line or a screenshot caption, and a short form in the subtitle. On the App Store, never name another app in a subtitle, make a claim you cannot prove, or put a price in the name, subtitle or screenshots ([2.3.7](https://developer.apple.com/app-store/review/guidelines/)). On Google Play, put no price, promotion or ranking in the title. Never use an anonymous testimonial ([metadata policy](https://support.google.com/googleplay/android-developer/answer/9898842)).
- **Paywall limits.** With a trial or a subscription, the line keeps the trial length, the price after it, the period and the renewal clear (S-3.1.2-trial, S-3.1.2-renew, S-G-SUB, S-G-TRIAL in `store-review.md`).
- A bonus is worth adding only when it removes effort or doubt, such as a template or an import. Extra features to make the list longer are not a bonus.

## How to test it

- Change one line at a time, for the weakest part first.
- **Cheap look:** in Claude Code, `/hardtruth:personas` in idea mode, to see whether the new line is understood. It never proves demand.
- **Real test:** show the old and the new line to real people from the audience and ask what they would get. Or use the new line as the hook of the next posts and compare installs, not views (Rule 8).
- A store or paywall A/B test needs enough traffic. With a few installs a day it cannot tell the two lines apart: say so, and use talks instead (Rule 10).

## Idea mode

Use it when nothing is built. A landing page for a product that is not built counts as the pitch. Judge the pitch only: O-1, O-2, O-4, O-7, O-10, O-15 and O-18. The other checks do not apply. The score is `unknown` in idea mode. `weakest_part` follows the same steps. End with the cheapest real test from Phase 1 of the playbook.

## Limits

- The report judges the words and the first steps. It does not know whether people will buy: never predict sales.
- The value equation comes from selling services and courses. We left out what does not fit a small app: price ramps on sales calls, pay-per-result deals, and the founder's own time as a guarantee.
- No number in this file is a conversion promise.
