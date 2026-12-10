---
title: "hermy: an issue-driven workflow for Claude Code, and why it enforces its own rules"
published: false
tags: ai, claudecode, git, productivity
cover_image: https://hermy.dev/assets/hermy-social.png
# canonical_url: fill in with the minasami.com post's URL before publishing
canonical_url:
---

## Where it came from

Before hermy, my normal workflow started with brainstorming. I built up a lot of context, and that context was too valuable to throw away or leave unrecorded. I used certain skills and plugins together with the LLM to brainstorm, bounce ideas around and reach an implementation plan and an outcome.

Then I ran an implementation phase, then a code review and a security review, all manually. After some time it felt repetitive, and that is what inspired hermy: automating my development process.

## What hermy does with it

hermy is an issue-driven workflow for Claude Code. Every change is tied to a claimed issue, lives in its own worktree and lands through a pull request. The tracker holds the state. The plugin holds the habits.

The issue keeps the context. When I run `/hermy:start 42`, it claims issue 42 and makes a worktree for it under `.worktrees/42`. It thinks the issue through with me. The plan it settles on is posted as a comment on the issue, and in a headless run its questions are too. They stay there. If a run stops, running `/hermy:start 42` again resumes from the latest plan comment instead of starting over.

Then one command runs the loop I used to run by hand:

1. Think the issue through with me.
2. Plan, and wait for my approval of the plan.
3. Implement.
4. Harden the result, twice.
5. Run a code review and a security review on the whole diff, fix what is blocking, and repeat up to a set number of rounds.

When that is done, `/hermy:ship` runs the project's verify command, pushes the branch and opens the pull request. The pull request is where the change goes next.

![A recorded run: /hermy:start claims an issue, plans, implements, hardens and reviews it in its own worktree, then /hermy:ship opens the pull request](https://hermy.dev/assets/demo.gif)

That is a real recorded run in a scratch repository, about a minute long. I have no numbers on how much time it saves, and I am not going to make any up.

## Why it is enforced

I wanted every piece of work to come out as a pull request, and only a pull request, so that I can review the outcome afterwards.

A loop that runs on its own needs that held by tooling. A line in a prompt is advice. It works until the model is steered off it by a long context, a confusing issue or text it read on a web page. So for a loop that runs unattended, I wanted the pull request to be the only way out, and I wanted something other than the prompt to say so.

I should be plain about the history. In the skills-only version, no agent broke the rules. There was no incident that made me add the hooks. The hooks are there by design: they went in on 2026-10-01, the day of the first commit.

## The six layers

Each layer stops one kind of slip. Each has a limit, and the limits matter more than the layers, so every one is stated here. The full version, one section per layer, is in [How hermy enforces its rules](https://github.com/mnsami/hermy/blob/main/docs/enforcement.md).

**Edit guard.** A hook on Claude's Edit, Write and NotebookEdit tools. It rejects an edit in the project outside `.worktrees/<issue>/`, and an edit inside one before the issue is claimed. Its limit: `.claude/` stays editable, settings files included, except `.claude/worktrees/`, which is held to the claim. Only Claude Code's own prompt holds the settings files. Auto mode and `bypassPermissions` skip that prompt ([settings files](https://github.com/mnsami/hermy/blob/main/docs/enforcement-limits.md#settings-files)). Files outside the project pass. A claim is a lock under `.git/hermy`, and a shell command can rewrite it.

**Shell tripwire.** A shell command's writes cannot be predicted from its text, so this layer compares the main checkout before and after each command and reports what changed. Its limit: it reports after the fact and does not read the command, so it refuses no push. It does not see background commands, and a worktree made outside `.worktrees/` and `.claude/worktrees/` is reported only once it exists.

**Config lock.** `.hermy.yml` is the switch for the local layers, so a shell command that removes or rewrites it is undone. Its limit: it compares the file around each command only. With the sandbox off, one command can remove the config and every leftover together, and nothing then tells that from a project that was never set up.

**Git hooks.** `/hermy:start` installs a `pre-commit` and a `pre-push` that refuse the default branch and any branch no claimed issue owns. Their limit: `--no-verify` skips them, and jj runs none. A force push of a claimed branch passes.

**Branch protection.** This is yours to set, on GitHub or GitLab. It requires a pull request for the default branch, and it holds when a command edits, commits and pushes in one go. Its limit: it protects nothing until you set it. hermy cannot set it for you, because no MCP tool reads or writes protection. On GitHub, `/hermy:onboard` asks whether the default branch requires a pull request and names the rule and the required check to set. On GitLab it names the protected branch and Pipelines must succeed. On Jira it says nothing, so you set protection by hand.

**PR check.** A GitHub Action, or a GitLab job, named `closes a claimed issue`. It fails a pull request unless it closes an issue that is open and assigned. It goes by the closing reference, not the branch name, so it also holds for a cloud agent, or for a branch hermy did not name. Its limits: it blocks a merge only once you require it. A PR can edit the check's own workflow. Jira has no such check.

The first three run as Claude Code and Copilot CLI hooks, and Copilot CLI has limits of its own ([per host](https://github.com/mnsami/hermy/blob/main/docs/enforcement.md#per-host)). The git hooks need a `/hermy:start` run on your machine, and the last two live on your forge.

## What it cannot stop

hermy is not a sandbox. The hooks stop the common slips and report many shell writes after they happen. An agent that is set on getting round them can. Claims are cooperative: a shell command that writes to `.git/hermy` defeats "only the claiming session may edit or push".

The [threat model](https://github.com/mnsami/hermy/blob/main/docs/threat-model.md) draws the line. In scope is what an agent can do through its tools: shell commands inside the host's sandbox and file tools under the edit guard and the host's prompts. The sandbox does not bound Edit or Write. Honest mistakes and prompt injection are both in scope. Out of scope is anything that needs a shell write the sandbox blocks, no sandbox at all, `bypassPermissions`, a background process, or your own terminal. If a command runs outside the sandbox, one command can switch the local layers off, and hermy does not claim otherwise. The [tripwire's long list of gaps](https://github.com/mnsami/hermy/blob/main/docs/enforcement-limits.md) is written down too.

So the hard stops are the two layers you set on the forge: branch protection and the required PR check. Together they send every change to the default branch through a pull request that closes an open, assigned issue. They hold only with the settings the README lists under [how it enforces](https://github.com/mnsami/hermy/blob/main/README.md#how-it-enforces):

- No token the agent can reach may change repository settings.
- A required approving review, with stale approvals dismissed when a new commit is pushed.
- A required code-owner review on every CI file, since a pull request can edit the check's own workflow.
- A plan that offers these. A private GitHub repository needs Pro, Team or Enterprise. On GitLab, required approvals and code-owner review need Premium.

Without them, only the local layers hold. On Jira there is no PR check, so branch protection is the only hard layer. On GitHub, `/hermy:onboard` asks whether the default branch requires a pull request and names the rule and the required check for you to set by hand; on GitLab it names the protected branch and Pipelines must succeed; on Jira it says nothing. It names neither the approving review nor the code-owner review, and I would rather say so here than have you find it later.

## Install

```bash
claude plugin marketplace add mnsami/hermy
claude plugin install hermy@hermy
```

Then, in your project: `/hermy:onboard` → `/hermy:next` → `/hermy:start <issue>` → `/hermy:ship`. Onboard is a short wizard that writes `.hermy.yml` once per project. Next recommends an issue. Start does the loop above. Ship opens the pull request.

hermy runs in Claude Code and Copilot CLI today. The [README](https://github.com/mnsami/hermy/blob/main/README.md) covers other agents, the requirements and the Copilot CLI install. It runs on macOS, Linux and WSL, and not on native Windows.

The code, the issues and the full enforcement docs are at [github.com/mnsami/hermy](https://github.com/mnsami/hermy), and there is a one-page summary at [hermy.dev](https://hermy.dev). If you find a gap the docs do not list, open an issue.

---

# For the owner, not part of the post: Show HN first comment

Plain text, no Markdown, since HN renders none. Replace the placeholder with the minasami.com URL before posting.

```text
Author here. hermy is a plugin for Claude Code (Copilot CLI works too) that ties every change to a claimed issue, does the work in its own git worktree, and lets it leave only as a pull request.

I built it because my workflow was repetitive: brainstorm with an LLM until there is a plan, then implementation, code review and security review, all by hand. hermy posts the plan as a comment on the issue (in a headless run, its questions too), so the context is recorded, and one command runs the loop.

Because the loop runs on its own, I wanted the pull request to be the only way out, held by tooling and not by a prompt. The first version was skills only and no agent broke the rules; the hooks are by design.

It is not a sandbox. The hooks stop common slips and report many shell writes after the fact, and a determined agent can get round them. The hard stops are branch protection and a required PR check that you set on the forge, and they hold only with the settings the README lists. The limits of each layer are written down in the enforcement docs.

Longer write-up: https://REPLACE-WITH-MINASAMI.COM-POST-URL
Code: https://github.com/mnsami/hermy
```
