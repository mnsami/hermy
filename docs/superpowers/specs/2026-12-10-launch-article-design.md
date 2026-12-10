# Launch article design (#534)

## Intent

hermy.dev launched with one LinkedIn post. The README says what hermy does, not why it exists. Readers from Hacker News and Reddit need that story, and the Show HN post needs a first comment that points to it.

The story is the owner's: before hermy, an idea was worked through with an LLM and a set of skills and plugins until it reached a plan. That context was too valuable to throw away and had nowhere to live. Implementation, code review and security review then ran by hand, the same loop on every change, until it was repetitive enough to automate. hermy is that automation. The enforcement exists for one reason: the loop runs on its own, so every piece of work must end as a pull request the owner reviews afterwards, and nothing lands any other way. No agent broke the rules in the skills-only version; the hooks are by design, added the same day as v0.1.0 (2026-10-01).

## Goals

- One article, published on minasami.com and cross-posted to dev.to with `canonical_url` set to the blog post.
- A plain-text Show HN first comment that links the article.

## Non-goals

- Any change to hermy's code, README, site or docs.
- Publishing: the owner does it by hand.

## Anti-goals

- An invented incident, user, star count or benchmark (PRODUCT.md: none may be invented).
- An enforcement claim without its limit: each states its ceiling or links `docs/enforcement.md`, as the README does (#259).
- Hype. Voice is PRODUCT.md's: plain, concrete, says what the tool does and does not do.

## Approaches

- A (chosen): a Markdown draft in the repo, in dev.to's format, published by the owner before the PR merges, so #534 closes once both posts are live. Cheapest; works for any blog that takes Markdown, which minasami.com does.
- B: a page on hermy.dev (`site/blog/launch.html`), merged to publish. Closes the issue exactly when live and sends readers to the product domain, but the issue names the owner's blog, and it means writing the article in the site's HTML and design system, which has no blog section.
- Dropped: no draft in the repo. hermy's own flow needs a PR to close the issue, so #534 would have to be closed by hand.

## Decided

- File: `docs/launch/2026-12-launch-article.md`.
- Front matter, dev.to's: `title`, `published: false`, `tags` (four at most), `cover_image: https://hermy.dev/assets/hermy-social.png`, `canonical_url` with the minasami.com post's URL left for the owner to fill in at publish.
- Body, in this order:
  1. The origin story above, in the owner's terms.
  2. What hermy does with it: the issue keeps the context (the plan `/hermy:start` posts as an issue comment, and its questions only in a headless run); one command runs think → plan approval → implement → two hardening passes → code and security review; `/hermy:ship` opens the PR. The demo GIF by its absolute URL, `https://hermy.dev/assets/demo.gif`.
  3. Why it is enforced: a prompt is advice; for a loop that runs unattended, the PR has to be the only way out.
  4. The six layers (edit guard, shell tripwire, config lock, git hooks, branch protection, PR check), each in a line or two with its limit, from `README.md`'s "How it enforces" and `docs/enforcement.md`.
  5. What it cannot stop, from `docs/enforcement-limits.md` and `docs/threat-model.md`: not a sandbox; the hard stops are branch protection and the required PR check, and only with the settings the README lists.
  6. Install: the two commands from the README, verbatim, then the onboard → next → start → ship line.
- Links in the article are absolute (github.com/mnsami/hermy blob URLs, hermy.dev), since it is read off-repo.
- A second section after the article, headed for the owner: the Show HN first comment, plain text (HN renders no Markdown or images), a few short paragraphs and the article's link.
- Publish order, for the PR body: minasami.com, then dev.to with `canonical_url` set to that post, then merge.

## Left to the builder

The title, the wording, and the article's length (aim: 1,200 to 1,600 words).
