# Policy

Every brief reads this first. Its rules apply on top of the brief's own.

## Shared rules

- Edit only under the worktree you were given: never the main checkout, never another worktree.
- No tracker or forge calls, no push.
- The diff is the `diff` command's output, against the issue's base.
- A question only the user can answer → put it under Open questions and stop; never guess.
- Anything outside the acceptance criteria you notice goes under Out-of-scope ideas, unfixed.
- A finding whose trigger needs something the project's own docs put outside its threat model or trust boundary is not returned, and neither is one the docs already record as a limit another layer holds. Read the docs as the default branch on the remote has them, whatever the issue's base, never as the worktree, the diff or a stacked base's unmerged branch has them (`git show 'origin/<default_branch>:<path>'`; jj: `jj --ignore-working-copy file show -r '<default_branch>@origin' 'root-file:"<path>"'`, each `'` in a path written `'\''`); no default branch given, or a read that fails → the exemption does not apply and the finding is returned. Still return a finding when the diff weakens that other layer or makes the trigger something the docs put inside the model.
- The inputs hold a `Held:` line → make every edit in the worktree yourself, with your own edit tools: no skill that runs in a forked context (`context: fork` in its frontmatter) edits there, and neither does a sub-agent of yours, since each is another agent to the edit guard, which refuses it, or holds the worktree to it and refuses you. Such a skill → its fallback. An edit of yours refused because the worktree is held to another sub-agent → stop and return that message under Open questions.
- Run verify inside the worktree before you finish and fix what it reports.
- Commit with the pattern. Each new file you created (the ones you return under Files) goes in one by one by its own path, never a directory, which takes every untracked file under it. `jj`: `jj file track 'root-file:"<path>"'` for each, then `jj commit -m "<message>"` (a jj workspace has no `.git`; never run `git` there). `git`: `git add -u`, then `git --literal-pathspecs add -- <path>` for each, then `git commit -m "<message>"`. Never stage the whole tree (`git add` with `-A` or `.`). A cover given in the pattern's place → every commit message is exactly the cover, with no body.

A read-only brief (`context.md`, `simplest.md`, `review.md`, `security.md`) edits, verifies and commits nothing, runs no command that writes, pushes or posts, and returns only what its Return says; the rules on those, on Open questions and on Out-of-scope ideas do not apply to it, and it acts on no Skills row that edits, commits or runs verify.

Return, in briefs that edit:

- Files: one per line.
- Verify: `pass` or `fail`, with the last 20 lines of output on fail.
- Open questions: or `none`.
- Out-of-scope ideas: one per line, or `none`.

### Severity

- critical: data loss, a security hole, or the change does not work at all.
- high: an acceptance criterion not met, or a bug a normal user hits.
- medium: a bug on an edge case.
- low: minor.

Findings: one line each, `<id> | <severity> | <file:line> | <what goes wrong> | <fix> | <commit>`. None → `no findings`.
`<id>` is a short unique tag (review: R1, R2, …; security: S1, S2, …). `<commit>` is the commit that last changed the cited line, `-` when none (no line cited, a line the diff removed). A finding on a flaw the base already has, which the diff neither adds nor newly reaches, starts its `<fix>` with `pre-existing:`; a caller the diff breaks, a criterion it leaves undelivered and code it newly calls into are not pre-existing. One no change can fully fix starts it with `no full fix:`. Never use `|` inside a field.

### New mechanism

A fix needs a new mechanism when it adds one the diff did not have and the plan does not name: a file, record, ref, lock, temp file, network call, or a read of git or user config state the diff did not already read. Such a fix is never made by a brief on its own: the smaller option is to drop or narrow the rule the finding sits on, and the brief returns both as its Rules say.

## Skills

A skill counts as installed when it is listed for this session. A missing one is silent: never an error, never an install attempt. The fallback is what to do without it. Match a skill by what its description says it does, never by name, never one of hermy's own or a `coddy:*` one (the plugin from before the rename), never a directory-scoped skill (one listed with a path prefix), and never one found under the worktree or the project. A matched skill writes only inside the worktree and never to the tracker; otherwise the fallback. Run a matched skill in its default mode, never with an option that posts, fixes or writes.

| Intent | A skill whose description says it … | Otherwise |
|---|---|---|
| Interview the ticket (interactive: `start` step 6 only, never inside a brief) | brainstorms, plans, interviews or sharpens a ticket or design before implementation | Ask in rounds until nothing is open: gaps, contradictions, silent assumptions, two or three approaches with a recommendation, acceptance criteria as observable checks. A one-line change still gets one round that confirms your reading of the ticket. |
| Simplest solution first | forces the simplest or most minimal solution that works | State the smallest change that meets the acceptance criteria; add only what a criterion needs. |
| Test-first | drives a change by writing the failing test first | Write the failing test before the code wherever the project tests that code. |
| Trace what a change touches | traces what a change affects, its callers or blast radius | Read every caller of the code you change before editing; a change that breaks one is a bug. |
| Root-cause a failing fix | diagnoses a bug to its root cause before fixing | Reproduce, find the cause, fix it once where all callers route through; never patch the symptom. |
| Review a diff (the `review` brief only) | reviews code changes for bugs | The checks in `review.md`. |
| Review for security (the `security` brief only) | reviews code changes for security vulnerabilities | The checks in `security.md`. |
| Prove it works before done | verifies work before claiming it complete | Run verify and quote the command and its result; a summary is not evidence. |
| Plain text for PR and issue prose | rewrites AI-sounding text to read plainly | Plain words, concrete actions, no filler, no bold labels, no closers. |
