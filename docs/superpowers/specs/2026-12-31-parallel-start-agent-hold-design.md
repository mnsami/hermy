# Parallel start and the per-agent hold (#39)

## Intent

The user has a backlog and wants to say `/hermy:start 40 41 42` and have hermy work the three issues at once, each in its own hermy worktree (`.worktrees/<issue>`, git or jj as the config says), each worked by sub-agents of the one lead session. Today `start` takes one issue, and the lock knows a session and a pid alone, so any sub-agent of a session may edit any worktree that session claimed: nothing stops the agent sent to 40 from editing 41.

Claude Code's hooks reference (read 2026-12-31) says a tool hook fired inside a sub-agent or in-process teammate carries `agent_id` and `agent_type` beside the parent's `session_id`. That settles the issue's first acceptance criterion.

## Goals

- The guard holds a sub-agent to the worktree it was sent to, within one session.
- `start` takes several issues and runs their implement, harden and review stages in parallel, the lead driving every stage.
- A single-issue `start` behaves exactly as it does now.

## Non-goals

- Adopting a host's own worktrees (`claim --at`, `.claude/worktrees/<name>`). #285 D3 stands; the user means hermy's worktrees.
- Child processes with their own session id (`claude -p`, `codex exec`). They are other sessions and today's lock rows apply.
- `ship` for several issues at once. It stays one issue per call.

## Anti-goals

- A hold that breaks `start`'s own runs: its implementer, hardening and fix agents are different sub-agents on one worktree, one after the other.
- A change to the `owner` line, which 0.6.0 and 0.7 sessions and `migrate records` read by position.

## Approaches

- **X. The lead runs every stage, one agent per issue per stage.** Keeps fresh-context reviewers, a tier per issue and the `mark` checks. Most skill text. **Chosen by the user.**
- **Y. One worker sub-agent per issue** following steps 8 to 11 itself. Simplest hold, but a sub-agent cannot spawn sub-agents, so each worker would review its own work in one context on one model.
- **Z. One headless process per issue.** Nothing new in the guard, but Claude Code only, each child must take the claim from the lead, and its questions never reach the user directly.

## The hold

Decided by the user: the lead arms a claim, the next sub-agent to edit there is bound, the others are refused.

- **Record.** A file `agent` in the lock directory, `.git/hermy/<issue>/agent`. Absent: no hold, as today. Empty: armed. Otherwise one line, the bound agent's id. The `owner` line is untouched. (My call: a file of its own rather than a sixth owner field.)
- **`claim <issue> --agent`.** A claim as today, by the same rules; then, when the caller ends up the owner, it writes `agent` empty. Run again by the owner it re-arms, dropping the bound id. Without `--agent`, a `claim` that leaves the caller the owner removes the file: the hold ends at the next plain claim, which every `start` runs at its step 4, so a later single-issue `/hermy:start <issue>` on an issue a parallel run bound is not refused. (My call.) `--agent` and `--take` do not combine: `--agent` on another running session's lock is refused as a plain claim is.
- **Payload.** `scripts/hook-in.jq` adds `agent` to the neutral object: the payload's top-level `agent_id`, reduced to `A-Za-z0-9_-` and cut to 128 characters as the other ids are, empty when absent or no string. The core reads `agent` and no host key.
- **Guard.** In `held`, once the owner check lets the edit through and the lock's `agent` is a plain file, not a link, read 129 bytes at most:
  - the payload names no agent (the lead, or a host that sends none) → allowed;
  - the file is empty → allowed, and the id is written once every reading of the path allows the edit, as the owner line's move is, and, for an edit naming several paths, once every path has passed;
  - the file holds the payload's id → allowed;
  - anything else → refused, naming the issue and the bound agent and saying that this agent's own worktree is the one it was sent to.
  Under `guard: warn` it is advice, as the lock's other rules are.
- **`status`.** One more line, `agents: 40=<id> 41=waiting`, for claims that have the file. (My call.)
- **Removal.** `drop` and `sweep` remove the lock directory whole, and `migrate records` moves it whole, so none changes.

### Ceilings to record

- Only Edit/Write/NotebookEdit are held; a sub-agent's shell writes inside another worktree are not, as for sessions today.
- The Bash-tool verbs carry no agent id, so `push`, `state` and `claim --agent` cannot tell the lead from a sub-agent: one can re-arm a claim.
- An armed claim binds whichever sub-agent edits there first. A mis-aimed agent takes it, and the right one is then refused, which the lead sees.
- The lead itself is never held, nor a host whose payload names no agent (Copilot CLI's names it as Claude Code's does, in `agent_id`; measured on 1.0.116).

## Parallel start

- **Arguments.** `/hermy:start <issue> <issue> …`. The skill's second argument not being the word `onto` means several issues. `onto` with several issues → the usage stop.
- **`SKILL.md`** is at 27,826 of its 28,000 bytes, so it gets one guard line naming a new reference, `skills/start/references/parallel.md`, read only then. The skill declares `arguments: issue, onto, base`, so `/hermy:start 40 41 42` sets `$onto=41` and `$base=42`: the two argument guards and the usage string are reworded so that a second argument other than `onto` means several issues, and wording elsewhere in the file may be trimmed to pay for it. What a single-issue run does stays as it is. (My call.)
- **Steps 1 to 7, in the lead, one issue after another in the order given**: fetch, restate, `create`, claim, context, interview, plan approval. An issue that stops there (a takeover declined, `create` refused, `max_in_progress` included, a fork PR) is named and left out; the others go on. An issue with a plan comment or state resumes by `resume.md` as it would alone.
- **Steps 8 to 11, per issue, at once.** Each issue is a track with its own `state`, tier, plan, cover and review rounds, by the single-issue rules.
  - Before each spawn that edits (implement, harden, fix mode): `issue.sh claim <issue> --agent`.
  - Spawns that are ready together go in one message. Where the host runs sub-agents in the background, the lead moves a track on as its own agent returns; where they return together, the tracks move in waves. `parallel.md` is written as "move each track on when its agent has returned", which reads right on both. (My call: no host-specific background mode.)
  - Arm, then spawn, per issue, in that order; the `mark` taken before a read-only run is passed back for that same issue's run alone.
  - The `mark` checks around `context`, `simplest`, `review` and `security` run per issue, as now.
  - A question from one track is asked naming its issue; the other tracks go on. A stop in one track (a failed `mark`, 10.6's hand-off, a brief returning `no policy path`) stops that issue alone.
- **Internal text.** One lead reads every issue, so internal text read on one track stays out of every other track's plan, questions, design doc, commits, branch and sub-agent inputs, and once any track has read some, every later track's step 6 uses the interview fallback, never a skill.
- **End.** One line per issue: ready for `/hermy:ship <issue>`, or where it stopped.
- **Headless.** Each issue's questions go to its own issue as today's `<!-- hermy:questions -->` comment.

The existing `claim *` rule in `allowed-tools` already covers `claim <issue> --agent`.

## Docs

- `ROADMAP.md:24`: the "Parallel-orchestrated … out of scope" line becomes: `start` runs several issues' stages at once; coordinating beyond that stays with other tools.
- `docs/enforcement.md:47` and `docs/threat-model.md`: the hold and its ceilings.
- `CLAUDE.md`: Lock states, the hook object's `agent` key, the skill flow, `parallel.md` among `start`'s references.
- `README.md` and `start`'s `argument-hint` and `when_to_use`: several issues.

## Checks

- `selftest-core.sh`: `claim --agent` arms and re-arms; the guard binds the first agent, allows it again, refuses a second, allows a payload with no agent, ignores a link at `agent`, and leaves an unarmed claim alone; `status` prints `agents:`.
- `selftest.sh`: Claude Code's payload with `agent_id` reaches the guard through the shim; `SKILL.md` names `parallel.md` once and stays under its size limit.

## Measure first

On Claude Code, headless in a scratch repo: whether an edit made by a forked skill run inside a bound sub-agent carries that sub-agent's `agent_id`. `implement` and `harden` inherit every tool and may run a skill by policy.md's map. Another id there means the guard refuses the implementer's own work: then policy.md tells a brief that edits to run no forked skill that edits while its worktree is held, and the ceiling is recorded. The hold's rule itself does not change.

## Left to the builder

- The exact wording of the refusal and of `parallel.md`.
- Where in `held` the bind is written, beside the owner line's move.
