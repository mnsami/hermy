---
layout: post
title: "hermy: an issue-driven workflow for Claude Code, and why it enforces its own rules"
description: "How hermy grew out of my manual brainstorm, plan, implement and review loop, why it enforces its own rules, and where those rules stop."
date:
categories: [developer-productivity]
tags: [claude-code, ai-agents, git, workflow]
author: Mina Sami
---

## Where it came from

Before hermy, my normal workflow started with brainstorming. I built up a lot of context, and that context was too valuable to throw away or leave unrecorded. I used certain skills and plugins together with the LLM to brainstorm, bounce ideas around and reach an implementation plan and an outcome. Then I ran an implementation phase, then a code review and a security review, all manually. After some time it felt repetitive, and that is what inspired hermy: automating my development process.

<picture><source media="(max-width: 767.98px)" srcset="{{ '/assets/images/hermy/1-manual-loop-narrow.svg' | relative_url }}"><img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ '/assets/images/hermy/1-manual-loop.svg' | relative_url }}" alt="Five steps in a loop, brainstorm, plan, implement, code review and security review, run by hand on every change. A hermit crab with no shell walks the loop. The approaches, the reasons and the plan it produces, and the review notes, are recorded by hand, each time." loading="lazy"></picture>

<p class="text-center text-muted small">Before hermy: five steps by hand, with the context they produced recorded by hand too.</p>

## What hermy does with it

hermy is an issue-driven workflow for Claude Code. Every change is tied to a claimed issue, lives in its own worktree and lands through a pull request. The tracker holds the state. The plugin holds the habits.

<picture><source media="(max-width: 767.98px)" srcset="{{ '/assets/images/hermy/2-issue-holds-it-narrow.svg' | relative_url }}"><img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ '/assets/images/hermy/2-issue-holds-it.svg' | relative_url }}" alt="Issue 42 collects the plan as a comment. Below it, in the .worktrees/42 lane, Hermit the hermit crab, now with its shell on, walks the loop that /hermy:start runs: think, plan, implement, harden twice, review rounds. The lane ends at a pull request you review." loading="lazy"></picture>

<p class="text-center text-muted small">The plan stays on the issue, and the loop runs in its own worktree.</p>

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

<picture><source media="(max-width: 767.98px)" srcset="{{ '/assets/images/hermy/3-one-way-out-narrow.svg' | relative_url }}"><img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ '/assets/images/hermy/3-one-way-out.svg' | relative_url }}" alt="Hermit carries a README.md edit toward main and the edit guard refuses it: edits belong in an issue worktree, not the main checkout. After /hermy:start 42 Hermit has its shell on, the .worktrees/42 lane is drawn, the edit lands there as a commit, and the change returns to main through a pull request that branch protection and the required PR check enforce, with the settings the README lists." loading="lazy"></picture>

<p class="text-center text-muted small">One layer, the edit guard: it refuses an edit to main, and its limits are below.</p>

A loop that runs on its own needs that held by tooling. A line in a prompt is advice. It works until the model is steered off it by a long context, a confusing issue or text it read on a web page. So for a loop that runs unattended, I wanted the pull request to be the only way out, and I wanted something other than the prompt to say so.

I should be plain about the history. In the skills-only version, no agent broke the rules. There was no incident that made me add the hooks. The hooks are there by design: they went in on 2026-10-01, the day of the first commit.

## The six layers

Each layer stops one kind of slip. Each has a limit, and the limits matter more than the layers, so the main ones are stated here. The full version, one section per layer, is in [How hermy enforces its rules](https://github.com/mnsami/hermy/blob/main/docs/enforcement.md).

<picture><source media="(max-width: 767.98px)" srcset="{{ '/assets/images/hermy/4-layers-narrow.svg' | relative_url }}"><img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ '/assets/images/hermy/4-layers.svg' | relative_url }}" alt="Four bands above main. Edits: the edit guard refuses an edit in the project outside a claimed worktree, while files outside the project and .claude/ pass and settings files are held by Claude Code's prompt alone, and Copilot CLI has none. Shell, inside the host's sandbox if it is on: the tripwire reports what a command changed in the main checkout, after the fact, and the config lock puts .hermy.yml back, checking around each command. git: the git hooks refuse main and branches no issue claimed, and --no-verify skips them. Forge, the hard stops: branch protection, and the PR check, which requires that the PR closes an open, assigned issue; both hold with the settings the README lists, and only once you set them." loading="lazy"></picture>

<p class="text-center text-muted small">Each layer with its limit. Only the forge layers are hard stops, with the README settings.</p>

**Edit guard.** A hook on Claude's Edit, Write and NotebookEdit tools. It rejects an edit in the project outside `.worktrees/<issue>/`, and an edit inside one before the issue is claimed. Its limit: `.claude/` stays editable, settings files included, except `.claude/worktrees/`, which is held to the claim. Only Claude Code's own prompt holds the settings files. Auto mode and `bypassPermissions` skip that prompt ([settings files](https://github.com/mnsami/hermy/blob/main/docs/enforcement-limits.md#settings-files)). Files outside the project pass. A claim is a lock under `.git/hermy`, and a shell command can rewrite it.

**Shell tripwire.** A shell command's writes cannot be predicted from its text, so this layer compares the main checkout before and after each command and reports what changed. Its limit: it reports after the fact and does not read the command, so it refuses no push. It does not see background commands, and a worktree made outside `.worktrees/` and `.claude/worktrees/` is reported only once it exists.

**Config lock.** `.hermy.yml` is the switch for the local layers, so a shell command that removes or rewrites it is undone. Its limit: it compares the file around each command only. With the sandbox off, one command can remove the config and every leftover together, and nothing then tells that from a project that was never set up.

**Git hooks.** `/hermy:start` installs a `pre-commit` and a `pre-push` that refuse the default branch and any branch no claimed issue owns. Their limit: `--no-verify` skips them, and jj runs none. A force push of a claimed branch passes.

**Branch protection.** This is yours to set, on GitHub or GitLab. It requires a pull request for the default branch, and it holds when a command edits, commits and pushes in one go. Its limit: it protects nothing until you set it. hermy cannot set it for you, because no MCP tool reads or writes protection. On GitHub, `/hermy:onboard` asks whether the default branch requires a pull request and names the rule and the required check to set. On GitLab it names the protected branch and Pipelines must succeed. On Jira it says nothing, so you set protection by hand.

**PR check.** A GitHub Action, or a GitLab job, named `closes a claimed issue`. It fails a pull request unless it closes an issue that is open and assigned. It goes by the closing reference, not the branch name, so it also holds for a cloud agent, or for a branch hermy did not name. Its limits: it blocks a merge only once you require it. A PR can edit the check's own workflow. Jira has no such check.

The first three run as Claude Code and Copilot CLI hooks, and Copilot CLI has limits of its own ([per host](https://github.com/mnsami/hermy/blob/main/docs/enforcement.md#per-host)). The git hooks need a `/hermy:start` run on your machine, and the last two live on your forge.

## What it cannot stop

hermy is not a sandbox. The hooks stop the common slips and report many shell writes after they happen. An agent that is set on getting round them can. Claims are cooperative: a shell command that writes to `.git/hermy` defeats "only the claiming session may edit or push".

<picture><source media="(max-width: 767.98px)" srcset="{{ '/assets/images/hermy/5-the-line-narrow.svg' | relative_url }}"><img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ '/assets/images/hermy/5-the-line.svg' | relative_url }}" alt="In scope, inside a dashed boundary: shell commands inside the host sandbox, Edit and Write under the edit guard and the host prompts, honest mistakes, and prompt injection. Out of scope: no sandbox at all, bypassPermissions, a background process, and your own terminal. Both lead to branch protection and the required PR check, set on the forge with the settings the README lists. The threat model counts on them for what is in scope and claims nothing for what is out of scope." loading="lazy"></picture>

<p class="text-center text-muted small">What the threat model covers. It counts on the forge layers, with the README settings, for what is in scope, and claims nothing for what is out.</p>

The [threat model](https://github.com/mnsami/hermy/blob/main/docs/threat-model.md) draws the line. In scope is what an agent can do through its tools: shell commands inside the host's sandbox, which on Claude Code `sandbox.allowUnsandboxedCommands: false` keeps a command from leaving, and file tools under the edit guard and the host's prompts. The sandbox does not bound Edit or Write. Honest mistakes and prompt injection are both in scope. Out of scope is anything that needs a shell write the sandbox blocks, no sandbox at all, `bypassPermissions`, a background process, or your own terminal. If a command runs outside the sandbox, one command can switch the local layers off, and hermy does not claim otherwise. The [tripwire's long list of gaps](https://github.com/mnsami/hermy/blob/main/docs/enforcement-limits.md) is written down too.

So the hard stops are the two layers you set on the forge: branch protection and the required PR check. Together they send every change to the default branch through a pull request that closes an open, assigned issue. They hold only with the settings the README lists under [how it enforces](https://github.com/mnsami/hermy/blob/main/README.md#how-it-enforces):

- No token the agent can reach may change repository settings.
- The rule applies to administrators. On GitHub, tick "Applies to administrators"; on GitLab, protect the branch with nobody allowed to push.
- A required approving review, with stale approvals dismissed when a new commit is pushed.
- A required code-owner review on every CI file, since a pull request can edit the check's own workflow.
- A plan that offers these. A private GitHub repository needs Pro, Team or Enterprise. On GitLab, required approvals and code-owner review need Premium.

Without them, only the local layers hold. On Jira there is no PR check, so branch protection is the only hard layer. On GitHub, `/hermy:onboard` asks whether the default branch requires a pull request and names the rule and the required check for you to set by hand; on GitLab it names the protected branch and Pipelines must succeed. It names neither the approving review nor the code-owner review.

## Install

Two commands install it, then four steps reach a pull request.

<picture><source media="(max-width: 767.98px)" srcset="{{ '/assets/images/hermy/6-install-narrow.svg' | relative_url }}"><img class="img-thumbnail img-fluid rounded mx-auto d-block" src="{{ '/assets/images/hermy/6-install.svg' | relative_url }}" alt="Two install commands, claude plugin marketplace add mnsami/hermy and claude plugin install hermy@hermy, then four steps in your project: /hermy:onboard writes .hermy.yml once, /hermy:next recommends an issue, /hermy:start 42 plans, builds and reviews in .worktrees/42, and /hermy:ship opens the pull request for you to review." loading="lazy"></picture>

<p class="text-center text-muted small">Install, then four commands to a pull request.</p>

```bash
claude plugin marketplace add mnsami/hermy
claude plugin install hermy@hermy
```

In your project, onboard is a short wizard that writes `.hermy.yml` once. Next recommends an issue, start does the loop above, and ship opens the pull request.

hermy runs in Claude Code and Copilot CLI today. The [README](https://github.com/mnsami/hermy/blob/main/README.md) covers other agents, the requirements and the Copilot CLI install. It runs on macOS, Linux and WSL, and not on native Windows.

The code, the issues and the full enforcement docs are at [github.com/mnsami/hermy](https://github.com/mnsami/hermy), and there is a one-page summary at [hermy.dev](https://hermy.dev). If you find a gap the docs do not list, open an issue.

---

# For the owner, not part of the post: Show HN first comment

Plain text, no Markdown, since HN renders none. Replace the placeholder with the minasami.com URL before posting.

```text
Author here. hermy is a plugin for Claude Code (Copilot CLI works too) that ties every change to a claimed issue, does the work in its own git worktree, and has it leave through a pull request, which branch protection and a required PR check enforce, with the settings the README lists.

I built it because my workflow was repetitive: brainstorm with an LLM until there is a plan, then implementation, code review and security review, all by hand. hermy posts the plan as a comment on the issue (in a headless run, its questions too), so the context is recorded, and one command runs the loop.

Because the loop runs on its own, I wanted the pull request to be the only way out, held by tooling and not by a prompt. The first version was skills only and no agent broke the rules; the hooks are by design.

It is not a sandbox. The hooks stop common slips and report many shell writes after the fact, and a determined agent can get round them. The hard stops are branch protection and a required PR check that you set on the forge, and they hold only with the settings the README lists. The limits of each layer are written down in the enforcement docs.

Longer write-up: https://REPLACE-WITH-MINASAMI.COM-POST-URL
Code: https://github.com/mnsami/hermy
```
