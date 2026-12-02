# hermy Pages site and demo (#530)

## Why

hermy has no page to send anyone to. The cold users #283 needs want a short link, search finds nothing under the new name, and nothing shows a run. One page at `https://hermy.dev/` (a custom domain on GitHub Pages; `mnsami.github.io/hermy/` redirects there), with a recording of a real run, covers all three.

## Goals

- A visitor knows within five seconds that every change the agent makes goes through a claimed issue and a PR, enforced by hooks, and can copy the install for their agent.
- The README shows the same run.

## Non-goals and anti-goals

- No documentation site and no docs copied into the page; the page links `README.md`, `docs/enforcement.md`, `docs/threat-model.md` and `ROADMAP.md`.
- No limits copy on the page (the owner's call): the linked docs carry them.
- No invented users, stars or benchmarks, and no name from before the rename.

## Constraints

- Pages from a branch serves only `/` or `/docs`, and `docs/` holds internal specs, so the page lives in `site/` and a workflow publishes it.
- Static HTML and CSS, no build step. Actions pinned by SHA with a version comment, as in `ci.yml`.
- Install lines verbatim from `README.md`: the Claude Code marketplace pair, `copilot plugin install <path to a hermy checkout>` (the README's measured line), and the `get.sh` curl line.

## Approaches

- **A, chosen: `site/index.html` published by `.github/workflows/pages.yml`**, which copies `site/` and `assets/` into the Pages artifact. One branch, no drift.
- B: a `gh-pages` branch served by Pages: no workflow, but a second branch to push by hand that drifts from `main`.
- C: Jekyll with a theme: a build step and a theme for one page.
- Demo: one GIF (chosen), since a README plays nothing else from the repo; an asciinema player would need a CDN script and the README would still need the GIF.

## Decided

- Look: the developer-tool category standard (chosen over the rolled directions), craft bar bun.sh and biomejs.dev. Direction contract: `.impeccable/surfaces/site-index-html.md`.
- Headline wording from the repo description; agents line "Runs in Claude Code and Copilot CLI today. Codex, Cursor and Gemini CLI are on the roadmap."
- Demo: one real run in the scratch repo mnsami/hermy-demo (issue #1 to PR #2), recorded with asciinema in tmux, the waits cut, the username masked as `demouser`, rendered with agg in hermy's navy as `assets/demo.gif`. The page serves `assets/demo-narrow.gif` (a second run, issue #3 to PR #4, recorded in a 52-column terminal so its text stays legible at 390 px) at 640 px and below, and `assets/demo-still.png` (a frame of the wide run showing the PR opened) under `prefers-reduced-motion`, through one `<picture>`. Each GIF is under 3 MB; the rasters together weigh about 5.7 MB, accepted.
- Domain: `hermy.dev`, set in Settings → Pages; a workflow deployment needs no `CNAME` file. Absolute URLs on the page (`og:url`, `og:image`) use `https://hermy.dev/`, every other URL is relative.
- Diagram: between the hero and the facts, the tracker (GitHub Issues, GitLab and Jira marks) moves the issue Open → In Progress → PR open → Closed beside the repository's branch from `main` to the merge; a wide SVG and a vertical one swap at 1100 px, its lines draw once as it scrolls into view, and under reduced motion it shows finished.
- Menu: below 720 px the nav collapses to a Menu button (`aria-expanded`) that opens the five links as a panel of full-width tap targets; Escape, a link or a tap outside closes it, and without JavaScript the links stay visible.
- Footer: the page is a column at least one viewport tall, so a short page keeps the footer at the bottom.

## Left to the builder

The self-hosted typeface, the three facts under the fold, the copy button's states, the mobile stack, and squeezing the GIF (now 5.1 MB, which every plugin install clones) toward 3 MB.
