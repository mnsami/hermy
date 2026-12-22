---
layout: post
title: "What hermy's hooks caught in a month of my own work, and what they missed"
description: "Five refusals and one report from real sessions, three times the hooks got in the way, and three things they missed, with the hooks' own messages quoted."
date:
categories: [developer-productivity]
tags: [claude-code, ai-agents, git, workflow]
author: Mina Sami
---

## A push that was refused

On 19 November, Claude was working in one of my private apps. It decided that the hermy ship flow did not fit the change, and wrote: "The hermy ship flow doesn't fit here … I'll push it and open the PR directly." The push was refused.

The refusal came from a git hook that hermy installs. It refuses commits and pushes on the default branch and on any branch no claimed issue owns, and a claim is a lock recording that one session is working on that issue. Under jj, git runs no hooks, so it does not apply there. The message: "a push to …, which no claimed issue owns, is refused: issue work belongs on a claimed issue's branch. Run /hermy:start <issue>, or push with --no-verify."

Claude asked me: "There are two ways through. Pick one: 1. `git push --no-verify` skips the hook for this one push. It's a single docs commit, so I'd do this, but it bypasses a guard, so I'm asking first."

The branch held one commit, a design document, part of which no longer matched what had shipped, as Claude noted. I claimed the issue instead. Without the hook, the document would most likely have landed in a pull request closing no issue, with the stale part in it.

That is what the hooks of [hermy](https://github.com/mnsami/hermy) did in my work.

## What the evidence is

Claude Code deletes sessions after 30 days, so this covers 18 November to 17 December. I left out my own tests, since a test is not an incident. Two of the six cases are from hermy's own development, and the work on them happened on public issues, which I link. The refusals themselves were in my sessions, not in those issues. The other four are from private projects, which I do not name, and I show no code from them. I have no count of "mistakes prevented" and I would not trust one if I had it.

## What they caught

On 2 December, in my company's website, Claude tried to edit `PRODUCT.md` in the main checkout. The edit guard, a check that runs before each file edit and refuses ones outside a claimed worktree, refused it, twice within five seconds: "edits belong in an issue worktree, not the main checkout. Run /hermy:start <issue>, then edit under .worktrees/<issue>/." Without it, the edit would likely have sat in the main checkout, tied to nothing.

On 22 November, in a second private app, Claude had made a worktree of its own for a roadmap edit. The guard answered: "issue … is not In Progress yet. …" Claude wrote "I won't work around the guard" and asked, and the change went into an existing issue. Without it, the change would likely have sat in a worktree tied to no issue.

On 11 December, in the first app, the same refusal came for a design document. Claude wrote: "The repo's hermy guard only allows edits once an issue is in progress, so I'll draft this outside the repo." The guard lets files outside the project pass, by design, so that is no bypass. Without it, the document would likely have gone into the repository, tied to no issue.

On 20 November, while an agent worked on [#497](https://github.com/mnsami/hermy/issues/497), the tripwire, which compares the main checkout before and after each shell command, reported: "that command changed the main checkout: .github/copilot-instructions.md. Issue work belongs in .worktrees/<issue>/. Undo it." The agent answered: "My commands only touched the worktree and the scratchpad, so I'll check that file read-only before doing anything else." The file was 1 minute 46 seconds old. I do not know what wrote it. The tripwire reports after the fact and does not read the command, so it can only say that something appeared. Without it, most likely nobody would have noticed. A report cleans nothing up, either: an old copy of that file was still in the main checkout on 17 December, and I had to move it aside.

On 23 November, in [#279](https://github.com/mnsami/hermy/issues/279), a second session tried to take an issue the first one held. The claim lock said: "issue 279 is claimed by session … To take it over deliberately: …". Claude asked me, and I took it over. Without the lock, the two sessions would likely have edited the same worktree, unaware of each other. The lock is cooperative: a shell command that writes to `.git/hermy` defeats it.

## Where they got in the way

On 20 November a browser tool left a log file in the main checkout while several agents ran at once. Six commands that had not touched it were blamed within two minutes, each with "that command changed the main checkout: …". With agents side by side it cannot tell whose write it saw.

On 2 December I asked for a config change to move from main to a branch. Claude undid the copy on main with `git checkout`, and the config lock, which puts `.hermy.yml` (the file that switches the local layers on) back after a shell command changes it, put it back: "that command changed .hermy.yml, which switches the hermy guardrails, so it has been restored. If that came from git (a pull or checkout), accept it with /hermy:config …" It puts back any change a shell command makes, whoever meant it, and I ended up typing "what is wrong?". It compares the file around each command only, so a background command's change is not seen, and an edit through the edit tool goes through once I say yes.

On 27 October, before the month this post covers, [PR #288](https://github.com/mnsami/hermy/pull/288) fixed a case where, under macOS's own bash 3.2, the hook scripts did not parse. Every edit and shell command was refused, in every project, set up for hermy or not. A crash in the edit guard or the shell check refuses every edit and command, which is safe, and also a very efficient way to stop all your work. A timeout lets the call through on Claude Code versions before 2.1.295.

## What they missed

On 2 December the check on a pull request on my blog failed with "no linked issue. Add 'Closes #<issue>' to the PR description." The PR named an issue in a private repository, which the check most likely could not read. It was merged about 20 seconds after the failed run. Nothing held it: a PR check blocks a merge only once you require it, and I had not.

[Issue #445](https://github.com/mnsami/hermy/issues/445), fixed in mid-November: on Ubuntu 26.04 two sessions could both win the same claim, because its `mkdir` is not exclusive under a race. In 2,000 rounds of two bare `mkdir` calls at once, both succeeded 1,786 times. No agent saw this. A CI self-test caught it.

[Issue #555](https://github.com/mnsami/hermy/issues/555): a tripwire report named `thub/workflows/hermy.yml`, with the first three characters of `.github` cut off. I found it collecting these cases and fixed it.

## The wider look

Before the month this post covers, I looked at about 110 sessions in two other projects of mine. The hooks fired there only on ordinary slips, and I saw no agent try to get round them.

I see the hooks as a net for habits. An agent that wants the main checkout badly enough would write a shell command to get there, and the docs say a determined agent can get round the local layers. What I saw was an agent reaching for the quick path, being told no, and asking me, in four of the six cases. In the other two it drafted outside the repository, or checked the file read-only.

The hard stops are on the forge: branch protection and the required PR check. They hold only with [the settings the docs list](https://github.com/mnsami/hermy/blob/main/docs/enforcement.md#what-the-hard-layers-need), among them a person in the merge and no credential the agent can reach that changes them. My blog shows what happens when you skip one. For someone deciding on hermy, the local hooks cost some noise, and when the edit guard or the shell check crashes it refuses every edit or command. They caught slips, in words I could read. They did not stop my own merge, and they should not have had to.

## Install

```bash
claude plugin marketplace add mnsami/hermy
claude plugin install hermy@hermy
```

The code and the issues are at [github.com/mnsami/hermy](https://github.com/mnsami/hermy).

---

# For the owner, not part of the post

To publish: copy the text above the `---` into a post on minasami.com, set `date`, and put the post's link on [#537](https://github.com/mnsami/hermy/issues/537).

Confirm or change before publishing, since each states an opinion or a feeling that is not in your sessions:

- "A crash in the edit guard or the shell check refuses every edit and command, which is safe, and also a very efficient way to stop all your work", and the feeling behind typing "what is wrong?".
- Check that #555 is closed before publishing, since the post says it was fixed.
- "I would not trust one if I had it", about a count of mistakes prevented, and "They did not stop my own merge, and they should not have had to."
- The blog's failed check: the post says the check "most likely could not read" the issue in the private repository. Nobody has confirmed that. The post links neither the blog's PR nor its run, nor the earlier look at 110 sessions.
- The blog's pull request can still be found from the date and the 20 seconds, and that leads to the name of a private repository, which is already public in that PR. Dropping the date and the 20 seconds would make it harder to find. You decide.
- I do not know what wrote `.github/copilot-instructions.md` on 20 November, and the session history from that day is gone. If you remember what wrote it that night, say so and I will put it in.
