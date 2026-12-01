---
version: 1
slug: "site-index-html"
primary_target: "site/index.html"
related_targets: []
---

## Scope

`site/index.html`, hermy's one-page GitHub Pages site (issue #530), served at https://hermy.dev/. Mode: Persuade.

## Visitor, job, action

- Visitor: a developer on Claude Code or Copilot CLI, arriving from a shared link (the cold users of #283) or a search.
- Belief within five seconds: every change the agent makes goes through a claimed issue and a pull request, enforced by hooks.
- Action: copy the install lines. Proof: the recorded run (`assets/demo.gif`), mnsami/hermy-demo#1 to PR #2. On a narrow viewport the demo is a second run recorded in a 52-column terminal (`assets/demo-narrow.gif`, mnsami/hermy-demo#3 to PR #4); under reduced motion it is a still of the wide run (`assets/demo-still.png`).
- Copy is the pitch only: the repo description, the install lines verbatim from `README.md`, one agents line ("Runs in Claude Code and Copilot CLI today. Codex, Cursor and Gemini CLI are on the roadmap.", roadmap linking `ROADMAP.md`), links to `README.md`, `docs/enforcement.md`, `docs/threat-model.md`, `ROADMAP.md`. No limits copy, no docs copied, no name from before the rename.
- Craft bar: bun.sh and biomejs.dev.

## Direction contract

THESIS: The category standard, executed straight: a dark developer-tool page whose first screen proves the claim with a real recorded run. It refuses a costume metaphor and any copy beyond the pitch.

OWN-WORLD: Near-black ground #0D1117, raised surfaces #161B22 with #30363D hairlines and 8 to 10 px radii, ink #E6EDF3, muted #9DA7B3. Crab coral #FF7A59 for the primary action and the prompt glyph; shell yellow #FFC857 for the mascot and small highlights; navy #1B2A4A inside the demo frame. One self-hosted sans with character for text and headings; a mono for commands only.

STORY: The visitor reads that hermy ties every agent change to a claimed issue, its own worktree and a PR, sees it happen in the recorded run, and copies the install for their agent.

FIRST VIEWPORT: At 1440 x 900: nav with the mascot and wordmark left, README, Enforcement, Threat model, Roadmap and GitHub right. Left column, about 600 px: mascot at 96 px, the headline (the repo description whole, as one line), the agents line, the install block with Claude Code, Copilot CLI and Other agents tabs and a Copy button as the primary action. Right column: the demo GIF in a terminal frame about 660 px wide. A row of three short facts starts at the fold. At 390 wide the columns stack: headline, install, demo.

FORM: The category standard, chosen over the roll (canon, not on the ordered list). seed:bb78046bd4f68baa

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
