# Several issues

`start` reads this file when it is given several issues. `$issue` here stands for the id of the issue `start` runs on: nothing fills it in for this file.

Each issue is a track of its own, with its own worktree, `state`, tier, plan, cover and review rounds, run by SKILL.md's rules. You are the lead: you run every step of every track and spawn its sub-agents.

- The issues are every id in the arguments, in the order given; one given twice counts once. That leaves one alone (`42 42`, or words after an id) → read no further: go on in SKILL.md with that issue, no base. SKILL.md was filled in with the first as its issue and the next two as its onto and base: wherever it shows the first, read the id of the track you are on, and no track has a base, so step 3 runs `create $issue '<branch>'` with nothing after it.
- SKILL.md's guards on the issue id (a jira key, a gitlab merge request) run on each id. A stop on one leaves that issue out: name it and why, and go on with the others.
- No sub-agents on this host → say so, follow the briefs yourself, and take steps 8 to 11 one track at a time.
- Internal text (`cover.md`) read on one track, in any step, stays out of every other track's plan, questions, design doc, commits, branch and sub-agent inputs. Once any track has read some, every later track's step 6 uses the interview row's fallback, never a skill, whatever its own issue is.
- Every question names its issue. Headless → each track's questions go to its own issue as its `<!-- hermy:questions -->` comment, and stop that track alone.

## Steps 1 to 7

One issue after another, in the order given, each to its approved plan before the next begins. What is about the project rather than the issue (tier models, a `hooks: off` line) is asked once for all of them. An issue that stops there (a takeover declined, `create` or `claim` refused, `max_in_progress` included) is left out, as above. One that resumes does so as `resume.md` says, where a step it names from 8 on waits for the others' plans.

## Steps 8 to 11

All tracks at once, once every issue has an approved plan or is left out.

- Before each run that edits (`hermy:implement`, fix mode included, and `hermy:harden`), whichever step or reference names it, a resume's in steps 1 to 7 too: `claim $issue --agent`, run as step 4 runs `claim`. It holds the worktree to the next sub-agent that edits there, and the edit guard refuses every other one. Refused → stop that track. The run's inputs get one more line: `Held: this worktree is held to you`.
- Arm every track that is ready first, then spawn their runs in one message.
- Move each track on when its agent has returned; never hold one back for another's stage.
- The `mark` checks run per track: the digest taken before a run goes back to that same issue's `mark` alone.
- A run that returns saying the hold refused its edits in its own worktree → another agent took the hold: say which (`agents` in `issue.sh status`), check `diff $issue` for what that one left there, then arm it again and spawn a fresh run.
- A question in one track is asked while the others go on. A stop in one (a `mark` that fails, 10.6's hand-off, a brief's `no policy path`) stops that track alone.

## End

When every track is done or stopped, one line per issue, those left out included: ready for `/hermy:ship $issue`, or where it stopped and why. `/hermy:ship` takes one issue at a time.
