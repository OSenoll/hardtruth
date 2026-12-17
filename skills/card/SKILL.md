---
name: card
description: Make a shareable image (SVG) of the newest hardtruth audit: phase, score and module scores. Use when the user says "make a card", "share my score", "hardtruth card", or wants to post the audit result.
---

# hardtruth card

1. Run: `sh "${CLAUDE_PLUGIN_ROOT}/scripts/card.sh" "${CLAUDE_PROJECT_DIR}"`. It reads the newest valid audit in `.hardtruth/audits/` and writes `.hardtruth/card.svg`. (Read raw: `${CLAUDE_PLUGIN_ROOT}` is this plugin's folder, `${CLAUDE_PROJECT_DIR}` the user's project.)
2. If it exits with "no valid audit", offer `/hardtruth:audit` and stop.
3. Tell the user the file path. The card is 1200 × 630, the size X and LinkedIn show in full. To get a PNG, open the SVG in a browser and take a screenshot, or run `rsvg-convert` / `magick` if they have one.
4. The card shows only the phase, the scores and the date: no product name, no findings. Say so, so the user knows it is safe to post.
