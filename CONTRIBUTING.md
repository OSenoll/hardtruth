# Contributing

Thanks for helping. hardtruth is only useful if every judgment it makes can be traced to a source, so most of these rules are about sources.

## Proposing a rule or a change to the playbook

Open a "New rule" issue first. Give:

- the rule in one sentence,
- the source: a founder interview (video link and timestamp), a public report, or an official policy page,
- which phase it belongs to.

Rules without a public source are not merged. Personal experience is welcome in the discussion, but it does not become a rule on its own.

## Writing style

- Plain English, short sentences, active voice. One idea per sentence.
- Every judgment in a report cites a rule, a phase, a guideline number or a benchmark.
- Write in your own words. Never paste text from books, paid reports or policy pages; link to them instead.
- Numbers keep their source and year.

## Adding a module

A module is three things:

1. `skills/<name>/SKILL.md`: the steps the agent follows.
2. `references/<name>.md`: the checklist or rubric the steps use, with sources.
3. Tests in `tests/modules.test.sh` for the headings, keys and check count the skill depends on.

A module run alone writes to `.hardtruth/reports/`. Only `phase` and `audit` write to `.hardtruth/audits/`, because the plan guard reads those.

## Running the tests

```
sh tests/plan-guard.test.sh
bash tests/content.test.sh
sh tests/build.test.sh
sh tests/repo.test.sh
sh tests/modules.test.sh
sh tests/card.test.sh
```

`tests/e2e/run.sh` runs real audits on the fixture repos. It costs model tokens, so CI does not run it.

Before a pull request, scan for words that must never ship (your name, your product):

```
HARDTRUTH_PRIVATE_WORDS="word1|word2" bash tests/content.test.sh
```
