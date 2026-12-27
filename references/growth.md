# Growth reference

Answers two questions: **can this product be marketed**, and **is the founder actually marketing it**. Rules and phases are in `playbook.md`; channel shares and channel playbooks are in its `## Channels` section; numbers to compare with are in `benchmarks.md`.

Every check has an ID, a weight (`must` = 3, `should` = 2, `nice` = 1, see "Module score" in `report-format.md`), how to verify it, and the rule it comes from.

## Marketability

Can a stranger understand, want and find this product?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| G-1 | must | The buyer fits in one sentence: who, which problem, which moment. | Ask the founder for it. Pass if it names a person, not "everyone" or "people who want to be productive". | Rule 2 |
| G-2 | must | People like the buyer already gather in a place you can name: a subreddit, a YouTube niche, a TikTok hashtag, a forum, a Discord. | Founder answer, or the channel research below. Pass with at least 2 named places that have recent activity. | Rule 1 |
| G-3 | should | People already search for this: App Store keywords, Google queries, or videos about the problem. | Look for competitors in the same category (Rule 2). Pass if at least 3 paid competitors exist; zero competitors is a fail, not an opportunity. | Rule 2 |
| G-4 | must | The value shows in a few seconds of video or one screenshot: a before and after, a result, a reaction. | Ask the founder to describe the 3-second version. Pass if it is visual and concrete. | Rule 6, Channels |
| G-5 | should | There is a moment users want to share: a result, a score, a streak, something made with the product. | Repo: share sheets, export, image generation, `Share.share`, `UIActivityViewController`, `navigator.share`. Founder answer otherwise. | Channels |
| G-6 | should | The price fits the category. | Compare with `benchmarks.md` and the 3 competitors from G-3. Pass if within the category range or the founder can say why not. | Rule 4 |
| G-7 | nice | The name and icon are easy to remember and search. | Pass if the name is one or two plain words that can be spelled after hearing it once. | No playbook rule; low weight on purpose |

## Marketing reality

Is the founder doing it, or only planning to?

| ID | Weight | Check | How to verify | Source |
| --- | --- | --- | --- | --- |
| G-8 | must | Marketing started before or with the build, not after. | `evidence.md` rows "Build start" and "First marketing sign". Fail if the gap is more than 2 months. | Rule 1 |
| G-9 | must | One primary channel with one repeatable format. | Founder answer: which channel, which format, how many posts in the last 14 days. Fail with no channel or with 3+ channels at once. | Rule 6 |
| G-10 | must | Posting volume: at least 10 posts or 50 direct contacts in the last 14 days on the primary channel. | Founder answer. | Rule 11 |
| G-11 | should | A public page or store listing a stranger can open today, with a clear next step (download, waitlist, buy). | Repo: landing page, store links, `site/`, `public/`, store URL in README or config. | Rule 1 |
| G-12 | must | The founder talked to at least 5 users or prospects in the last 30 days. | Founder answer. | Rule 10 |
| G-13 | should | Installs or signups are measured per channel, not only views. | Repo: analytics events, UTM handling, attribution SDKs, App Store campaign links. | Rule 8 |
| G-14 | should | Paid spend waits until one organic format has worked. | Founder answer on ad spend vs proven format. Fail if ads run without a proven organic format. | Rule 7 |
| G-15 | nice | A second channel is being tested only after the first works. | Founder answer. | Rule 12 |

## Four ways to reach people

There are four ways to tell people about a product ([Hormozi's leads course](https://www.acquisition.com/training/leads10)). Show what the founder did in the last 14 days:

| Way | What counts | Last 14 days |
| --- | --- | --- |
| People you know | private messages to friends, old colleagues, past users | number or `unknown` |
| Content | public posts and videos | number or `unknown` |
| Strangers | private messages or emails to people who fit the buyer | number or `unknown` |
| Ads | money spent | amount or `unknown` |

- `unknown` is not zero. Ask for it, and never guess a number.
- All four known and near zero: this is the main finding of the report (Rule 1).
- An empty way is not a fault. One channel done well beats four done badly (Rule 6). Name one way to do more of: the way that fits the primary channel in the report. Content can start before the product (Phase 1). First users can come from direct messages (Phase 3). Cold messages fit B2B and services; for a consumer app, mostly to find creators (`## Channels` in `playbook.md`). Ads only after organic works (Rule 7).
- The target stays G-10. Hormozi's [rule of 100](https://www.acquisition.com/training/leads10) asks for 100 actions a day for 100 days: name it as a heavier pace if the founder asks for one, it is not a pass line.
- Messages to strangers follow each platform's rules and the law on commercial email. One person, one real reason, no bulk sending. People you know who say "nice idea" are not proof of demand: only a payment or real use is.

## Starter Story match

Pick the 3 stories in `playbook.md` `## Stories` closest to this product: same platform first, then same buyer or category, then same price model. For each, one line: what they did for the first 100 users and which channel grew them. Then one line on what this founder can copy this week. Cite the story number and link.

## Channel research

Run this only after the user says yes: it searches the web. Ask first, in one line ("I can search the web for places your buyers gather. OK?").

1. Search for the buyer's problem in plain words with `site:reddit.com`, on YouTube, and as TikTok hashtags. Reddit pages often refuse automated reads: use the search results themselves.
2. List up to 5 places: name, link, a size or activity signal (members, recent views, post dates), and the rule for self-promotion if the place has one.
3. For each competitor from G-3: where its public posts or ads are, if you can see them.
4. Pick the place that matches the primary channel row in `playbook.md` `## Channels` for this platform.

Never post, comment or send messages on the user's behalf. The research only lists places; the founder decides.

## Verdict

End the growth report with `## Verdict`: one of

- **Market now**: marketability passes, marketing reality fails. The product is ready; the founder is not posting.
- **Fix the product first**: G-1, G-2 or G-4 fail. More posts will not help until a stranger understands the product.
- **Keep going**: both pass. Name the next scale step from the founder's phase.

Then a short list for the next 14 days: 3 things to do and 2 things to stop, each tied to a check ID.
