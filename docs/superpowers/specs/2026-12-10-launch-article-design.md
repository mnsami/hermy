# Launch article design (#534)

Revised 2026-12-10: the owner dropped dev.to and asked for a figure in every section, so the post is a Jekyll post for minasami.com alone, with six animated SVG figures.

## Intent

hermy.dev launched with one LinkedIn post. The README says what hermy does, not why it exists. Readers from Hacker News and Reddit need that story, and the Show HN post needs a first comment that points to it. The first draft told the story in text alone; the owner found it too static. Each section now shows its point as a figure, with motion where the motion explains something.

The story is the owner's: before hermy, an idea was worked through with an LLM and a set of skills and plugins until it reached a plan. That context was too valuable to throw away or leave unrecorded, so it was recorded by hand. Implementation, code review and security review then ran by hand, the same loop on every change, until it was repetitive enough to automate. hermy is that automation. The enforcement exists for one reason: the loop runs on its own, so every piece of work must end as a pull request the owner reviews afterwards, and nothing lands any other way. No agent broke the rules in the skills-only version; the hooks are by design, added on 2026-10-01, the day of the first commit.

## Goals

- One post for minasami.com (Jekyll 4.4.1), divided into sections, each with its own figure.
- A plain-text Show HN first comment that links the post.

## Non-goals

- dev.to, or any cross-post.
- Any change to hermy's code, README, site or docs.
- Publishing: the owner copies the post and figures into the blog repository and publishes by hand.

## Anti-goals

- An invented incident, user, star count or benchmark (PRODUCT.md: none may be invented).
- An enforcement claim without its limit, in the text or in a figure: each states its ceiling or links `docs/enforcement.md`, as the README does (#259). A figure never shows a layer holding more than the text says it holds.
- Hype, in words or motion. Voice is PRODUCT.md's: plain, concrete, says what the tool does and does not do. Motion that decorates rather than explains.

## Constraints

- Blog format, from the blog repository's own posts: front matter `layout: post`, `title`, `description`, `date`, `categories`, `tags`, `author`; images under `/assets/images/`, embedded as `<img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ "/assets/images/<file>" | relative_url }}" alt="…">`. The page is light (white, Roboto); its code blocks are dark (atom-one-dark).
- The post's column, from the blog's layout (Bootstrap `.container`, `.content` at 90%, `col-lg-9`): about 620 to 870px on desktop, about 330px on a phone. The figures must be readable on a phone (the owner's call), so each has two drawings: a wide one and a narrow, vertical one for screens under 768px, swapped with `<picture><source media="(max-width: 767.98px)" srcset="…-narrow.svg"><img … loading="lazy"></picture>`, as hermy.dev swaps its diagram below 1100px. Every label reads at 13px or larger in its drawing's smallest column: 13px at 620px wide for the wide drawings (labels of 14 units in a 640 viewBox), and 13px at 292px wide, the narrow column inside `img-thumbnail` on a 360px phone, for the narrow twins (labels of 16 units in a 340 viewBox).
- Each figure is a standalone `.svg` loaded through `<img>`, so it runs no script and fetches nothing: its font is embedded (`@font-face` with a base64 subset of `site/fonts/bricolage-grotesque-latin.woff2`, the glyphs the figure uses), and the mono text uses the `ui-monospace` stack.
- Motion is CSS keyframes inside the SVG, not SMIL, so `@media (prefers-reduced-motion: reduce)` can stop it and show a still frame that tells the figure's point on its own. An `<img>` runs no script, so it can carry no pause control: each animation plays three times and rests on that same still frame (`animation-iteration-count: 3`, `animation-fill-mode: forwards`), and `loading="lazy"` starts it as the reader scrolls to it (builder's call, recorded so the owner can overrule it).
- DESIGN.md's world: ground `#0D1117`, raised `#161B22`, hairline `#30363D`, ink `#E6EDF3`, muted `#9DA7B3`; Bricolage Grotesque for every label; mono only for commands, paths and branch names; yellow `#FFC857` only for leader lines, the hook bracket, motion marks and a confirmed state; coral `#FF7A59` only for the `$` glyph and the mascot; no shadows.
- Hermit (`assets/hermy.svg`) appears in figures 1 to 3 alone.

## Approaches

The look, shown to the owner as drafts:
- A: diagrams in hermy.dev's language only.
- B: led by the mascot in every figure.
- Chosen: a mix, Hermit telling the story in figures 1 to 3 (no shell: the work has no home; the shell it claims: the issue's worktree), diagrams for the facts in figures 4 to 6, because the limits must read as facts. The owner picked it after seeing figures 4 to 6 both ways.

The medium:
- Animated GIF: the only route that animates on dev.to, which converts SVG to PNG.
- Animated SVG (chosen once dev.to was dropped): sharp at any width, a few tens of KB, and able to honour reduced motion.

Hosting:
- Absolute hermy.dev URLs: served only after this PR merges.
- Copies in the blog repository (chosen): the blog's own convention, and publishing does not wait on the merge.

Phones:
- One drawing per figure: on a 330px column its labels fall to about 6px.
- A narrow, vertical twin per figure (chosen by the owner): about twice the drawing work, every label readable.

## Decided

- Files in this repository: the post at `docs/launch/2026-12-launch-article.md`; the figures at `assets/launch/1-manual-loop.svg`, `2-issue-holds-it.svg`, `3-one-way-out.svg`, `4-layers.svg`, `5-the-line.svg`, `6-install.svg`, each with its `-narrow.svg` twin. The owner copies only the text above the post's closing `---` (not the "For the owner" section) to the blog's `_posts/YYYY-MM-DD-<slug>.md`, the date matching the `date` set in the front matter (Jekyll skips a `_posts` file without that prefix), and the figures to its `assets/images/hermy/`; the post's paths are `/assets/images/hermy/<file>.svg`.
- The drafts the owner saw (figures 1 and 3 with Hermit, figures 4 to 6 as diagrams) are handed to the builder with the plan as the starting point; they are not committed.
- Front matter: `layout: post`, `title`, `description` (one sentence), `date` left for the owner to set at publish, `categories: [developer-productivity]`, `tags: [claude-code, ai-agents, git, workflow]`, `author: Mina Sami`. The dev.to keys go.
- Each figure sits right under its section's opening paragraph, with an `alt` that says what it shows in full and a one-line caption under it.
- Sections and figures:
  1. Where it came from: **the manual loop.** Brainstorm, Plan, Implement, Code review and Security review as pills on a ring, with "by hand, on every change" under it. A shell-less Hermit walks inside the ring. Cards appear beside it as it passes (the approaches, why one was chosen, the plan, review notes) and stay, under "each recorded by hand". Loop about 10 s.
  2. What hermy does with it: **the issue holds it.** Issue #42 as a card that collects the plan comment. Beside it, the `.worktrees/42` lane with the loop `/hermy:start` runs (think, plan, implement, harden twice, review rounds), walked by Hermit with its shell on, ending at "PR · you review". The real demo GIF (`https://hermy.dev/assets/demo.gif`, already live) stays under it.
  3. Why it is enforced: **one way out.** Shell-less Hermit carries a `README.md` edit at `main`, hits the yellow edit guard and bounces ("Edit refused: edits belong in an issue worktree, not the main checkout"). `/hermy:start 42` drops the shell on; the `.worktrees/42` lane draws; the edit lands there as a commit; the change returns to `main` only through "PR · you review". Loop about 12 s.
  4. The six layers: **where each sits.** Four bands, top to bottom: Edits (edit guard), Shell (tripwire, config lock), git (git hooks), Forge (branch protection, PR check), each layer with what it does and its limit; the local bands dashed, the forge band solid and marked "hard stops", `main` under them. A yellow dot runs down a rail through each band to `main`.
  5. What it cannot stop: **where the line is.** Still. In scope inside a dashed boundary (shell commands inside the host's sandbox; Edit and Write under the edit guard and the host's prompts; honest mistakes; prompt injection), out of scope beside it (no sandbox, `bypassPermissions`, a background process, your own terminal), both leading by yellow leaders to the bar that still holds: branch protection and the required PR check, with the settings the README lists.
  6. Install: **four steps.** The two install commands with coral `$` glyphs, then `/hermy:onboard`, `/hermy:next`, `/hermy:start 42`, `/hermy:ship` on a rail, each with a short line, a dot stepping through them.
- Every label in a figure that states what a layer does carries its limit too, in the figure or in the paragraph beside it, and agrees with `README.md`, `docs/enforcement.md`, `docs/enforcement-limits.md` and `docs/threat-model.md`.
- Each SVG carries `role="img"` and a `<title>`; each stays under 40 KB, its embedded font cut to the glyphs and weights it uses. Hermit keeps its own colours, yellow shell included.
- Links in the post stay absolute (github.com/mnsami/hermy blob URLs, hermy.dev), since it is read off-repo.
- After the post, headed for the owner, the Show HN first comment stays: plain text, a few short paragraphs, the post's link.
- The PR body lists the owner's steps: copy the post and figures into the blog repository, set `date`, publish, put the post's URL in the Show HN comment, then merge.

## Left to the builder

The geometry and timing of each figure within the drafts shown to the owner, figure 2's layout, each narrow layout, the captions and their markup, the still frame of each figure, and the post's wording within the 1,200 to 1,600 words of body text.
