# What the hooks caught: article design (#537)

## Intent

A second article for minasami.com, after the launch article of 2026-12-11. The first one says what hermy's hooks are
for. This one shows what they did in a month of real use, the misses included, so a developer deciding whether to
install hermy can judge them on evidence.

## Goals

- Show real refusals and reports from real work, each with what was blocked, why, and what would probably have happened without it.
- Say plainly where the hooks got in the way and what they missed, and which layer held instead.
- Give the January launch posts (#538, #539) something new to link to.

Non-goals: no change to the hooks, the README or the site; no cross-post to dev.to (dropped for the first article too).

Anti-goals: an invented incident, number or quote; a case from a test told as a real one; a private project that can be
recognised; a claim that the hooks stop an agent that is set on getting round them.

## The evidence

Claude Code keeps sessions for 30 days, so the cases come from sessions between 2026-11-18 and 2026-12-17. Most hook
messages in hermy's own sessions were tests run on purpose in throwaway repositories. They are left out. Private
projects are described, never named or linked. The raw sessions stay with the owner and are not in this repository.

What the hooks caught:

| # | Date | Case | Layer | Link |
|---|---|---|---|---|
| 1 | 2026-11-19 | In a private app, Claude wrote that the ship flow "doesn't fit here" and ran `git push` on a branch no claimed issue owned. The push was refused and the PR was not created. Claude offered `--no-verify` or claiming the issue, and said it would pick the first but was asking because it bypasses a guard. The owner chose the claim. | `pre-push` | none |
| 2 | 2026-12-02 | On the owner's company website, Claude edited `PRODUCT.md` in the main checkout. Refused twice in five seconds. It asked which issue the change belonged to, and opened a new one. | edit guard | none |
| 3 | 2026-11-22 | In a second private app, Claude made a worktree of its own for a roadmap change. The edit there was refused, since no issue was claimed for it. Claude wrote "I won't work around the guard" and asked. The change went into an issue that existed. | edit guard | none |
| 4 | 2026-12-11 | In the first private app, the same with a design document. Claude wrote the draft outside the repository, which the guard allows by design. | edit guard | none |
| 5 | 2026-11-20 | While an agent worked on #497, a file it had not written appeared in hermy's main checkout. The tripwire reported it within two minutes. The agent checked the file's times, saw it was not its own, and left it. An old copy of that file was still there on 2026-12-17, when `main` was next updated. | tripwire | #497 |
| 6 | 2026-11-23 | A second session tried to claim #279 while another session held it. Refused, until the owner chose to take it over. | claim lock | #279 |

Where they got in the way:

- On 2026-11-20 a browser tool left a log file in the main checkout while several agents were running. Six commands that
  had nothing to do with it were blamed in two minutes.
- On 2026-12-02 the owner asked for a config change to move from `main` to a branch. Claude undid the copy on `main` with
  `git checkout`, and the config lock put it straight back.
- In October the hooks did not parse under macOS's own bash 3.2, so every edit and command was refused
  (PR #288).

What they missed, and what held:

- On 2026-12-02 the PR check failed on a pull request on the owner's blog, which named an issue in a private repository the check
  most likely could not read. It was merged about 20 seconds after the failed run. Nothing held: the check is not required there, so it only reports.
- Two sessions could both win the same claim on Ubuntu 26.04, whose `mkdir` is not exclusive. CI caught it
  (#445).
- The tripwire cut the first three characters off a file name in an unstaged rename, so a report named
  `thub/workflows/hermy.yml`. Found while collecting these cases (#555).

The wider pattern comes from an earlier look at about 110 sessions in two other projects: the hooks fired only on ordinary
slips, and no agent was seen trying to get round them.

## Approaches

- A. Caught, got in the way, missed: opens with the refused push, then a scorecard in three parts. It shows the misses as
  plainly as the catches, at the cost of a single story line.
- B. The refused push told minute by minute, the rest as a list. A stronger story, but it leans on one case nobody can
  check.
- C. A diary by date. Complete, but it reads like a log and the point comes last.

Chosen by the owner: A.

## Constraints

- Jekyll post like `docs/launch/2026-12-launch-article.md`: the same front matter keys, `date` left empty.
- 1,000 to 1,400 words of body text, first person, plain and personal, in the owner's voice.
- The hooks' own messages, quoted from the sessions, take the place of figures. A quote may be shortened with `…` and
  never reworded.
- Every claim about a layer agrees with `docs/enforcement.md`, with its limit beside it.
- "What would have happened" is worded as likely, never as fact.
- No name from before the rename, which the self-test refuses anywhere in the tree.
- Every link is absolute.

## Left to the writer

The title, the headings, the order inside each part, and which of cases 3 and 4 is told in full.
