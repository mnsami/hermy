# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

Static HTML and CSS, no build step, served by GitHub Pages from a folder of its own (issue #530) at https://hermy.dev/.

## Users

Developers who run Claude Code (or Copilot CLI) on a repository with a GitHub, GitLab or Jira tracker. They reach the page through a shared link or a search, and decide whether to install hermy into their agent.

## Product Purpose

hermy is an issue-driven workflow for Claude Code. Every change the agent makes is tied to a claimed issue, lives in its own worktree and lands through a pull request. The tracker holds the state; the plugin holds the habits. The flow is `/hermy:onboard` → `/hermy:next` → `/hermy:start <issue>` → `/hermy:ship`. Success for the page: a visitor installs it.

## Positioning

The workflow is enforced, not suggested: hooks reject an edit outside a claimed issue's worktree, and branch protection plus a required PR check send every change to the default branch through a PR that closes an open, assigned issue.

## Operating Context

Runs in the terminal, inside Claude Code or Copilot CLI, on macOS, Linux and WSL. Other agents (Codex, Cursor, Gemini CLI, Antigravity CLI) and the terminal use `get.sh`. Trackers are reached through MCP plugins.

## Capabilities and Constraints

- Install: `claude plugin marketplace add mnsami/hermy`, then `claude plugin install hermy@hermy`; Copilot CLI: `copilot plugin install <path to a hermy checkout>`; other agents: `curl -fsSL https://raw.githubusercontent.com/mnsami/hermy/main/get.sh | bash`. The page's lines match `README.md` verbatim.
- Not supported: native Windows, claude.ai and Cowork.
- The limits of the guardrails live in `docs/enforcement.md` and `docs/threat-model.md`; the landing page carries the pitch only and links them.

## Brand Commitments

- Name: hermy, lower case. No name from before the rename appears on the page.
- Mascot: Hermit, a hermit crab (`assets/hermy.svg`). A hermit crab claims one shell and lives in exactly one; two crabs never share a shell.
- Colours: navy `#1B2A4A`, shell `#FFC857` / `#F4A93B`, crab `#FF7A59` (`assets/README.md`).
- Voice: plain, concrete, no hype; it states what the tool does and does not do.
- Look: the developer-tool category standard, executed straight, at the craft level of bun.sh and biomejs.dev (the owner's choice over the rolled directions, 2026-12-01).
- Agents: "Runs in Claude Code and Copilot CLI today. Codex, Cursor and Gemini CLI are on the roadmap." (ROADMAP M4).

## Evidence on Hand

- A real recorded run: `/hermy:start 1` → plan → implement → two hardening passes → review → `/hermy:ship` opening a PR, in a scratch repo (mnsami/hermy-demo), as a 67-second GIF.
- Mascot `assets/hermy.svg`, icon `assets/hermy-icon.svg`, social image `assets/hermy-social.png` (1280×640).
- CI badge and release version from `.claude-plugin/plugin.json`.
- No users, testimonials, star counts or benchmarks: none may be invented.

## Product Principles

- Show the run, do not describe it.
- Claim only what the hooks and checks enforce.
- Install in one copy-paste.
