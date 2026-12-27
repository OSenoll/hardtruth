# Security

hardtruth runs inside your own Claude Code session. It has no server, no telemetry and no account.

## Shell scripts on your machine

- **The hook script:** `hooks/plan-guard.sh` (POSIX `sh`). Claude Code runs it on two hook events: after a plan file is written, and before `ExitPlanMode`. It reads the hook's JSON from stdin, reads `.hardtruth/` in your project, and prints a short JSON answer. It makes no network calls and never runs code from your project.
- **Stamp files:** the guard keeps a "this plan was already checked" stamp in `${XDG_CACHE_HOME:-~/.cache}/hardtruth-guard`. It refuses that folder if it is a symlink or owned by another user, and then stays silent instead of blocking.
- **Helper scripts you run yourself:** `scripts/build-skill-zip.sh` and `scripts/card.sh` only read and write inside this plugin or your `.hardtruth/` folder.

## What the skills read

- Your repo, read-only: file names, manifests, git history, and the code paths each check names.
- Never `.env` files, keys, tokens or customer data. A secret the agent sees by chance is never repeated.
- The skills write only inside `.hardtruth/` in your project, plus one exception: in plan mode, the short `## hardtruth check` section appended to the plan file.

## The one module that uses your app

`/hardtruth:personas` is different from the rest: it opens your running app in a browser or simulator and clicks through it as made-up users.

- It starts only after you say yes, and the audit never runs it.
- It prefers a local or staging build with test accounts. It never uses your own account or password, never pays, and never sends messages, posts or invites to real people.
- On a production app it creates no account and stops at the first sign-up or payment wall.
- It keeps profiles, reports and screenshots in `.hardtruth/`. During the run each made-up user saves screenshots in a temporary folder that it deletes at the end. Look at the screenshots before you commit `.hardtruth/`.
- Before each made-up user it resets the app: it clears the site's storage, or uninstalls and reinstalls the app in the simulator. It tells you first, because local data there is lost.
- An app with a live backend is treated as production, also on localhost.
- Your app may record the visits in its analytics and spend its own API credit.

## Network

The audit itself makes no network calls. Only the growth module (`/hardtruth:growth`, or inside `/hardtruth:audit`) may search the web for channels where your users gather, and it asks first. `/hardtruth:personas` loads your own app, which makes its usual network calls. Your code is never sent anywhere except to the model you already use in Claude Code.

## Reporting a problem

Use GitHub's private vulnerability reporting on this repo (Security tab, "Report a vulnerability"). Please do not open a public issue for a security problem.
