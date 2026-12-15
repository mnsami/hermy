# Enforcement limits

This page holds the long lists of gaps in the shell tripwire, and in how the hooks find their tools.
You rarely need them. Read them when you want the exact edge of a check.
Back to [How hermy enforces its rules](enforcement.md#shell-tripwire).

## A check that fails is never read as a clean one

- A failing `git status`, `git worktree list`, `jj workspace list` or record is not read as an empty list.
  The command is reported as unchecked, naming the call that failed.
- A command that moves or removes the root's `.git` or `.jj/repo` is reported the same way,
  and so is every command after it while the `.git` stays away.
- While one keeps failing (a bad line in a staged nested repository's config, a corrupt index),
  every command runs unchecked and nothing it changes is named.
  Each check starts from the state just before the command. Once the call works again,
  whatever changed meanwhile (a main-checkout edit, a worktree outside `.worktrees/`, a `core.hooksPath` change)
  is part of that starting state and is never named.
- A main checkout too large to record in 20 seconds runs every command unchecked.
- `/hermy:start` refuses, and `hermy doctor` reports it, when the listing it checks the hermy path against fails.

## Settings files

The tripwire also compares `.claude/settings.json` and `.claude/settings.local.json`, git-ignored or not.
A change there can turn hermy's hooks off or change what runs outside the sandbox.
A delete counts. A change only to a `permissions.allow` list of strings does not,
because Claude Code writes that itself when you allow a command for good.

- It does not see an Edit or Write of a settings file. Only Claude Code's own prompt for its protected paths holds it,
  and `bypassPermissions` and auto mode skip that prompt.
- It does not see a shell write of a `permissions.allow` list of strings, an `Edit` allow rule there included.
- It does not compare `~/.claude/settings.json`, managed settings, a worktree's own `.claude/settings*.json`,
  or a subdirectory's, which a session opened in that subdirectory loads.
- A settings file over 1 MiB is compared by its size, ctime and inode alone.
  Every change to it is reported, `permissions.allow` included.
  A same-size rewrite that keeps its inode and ctime is not.

## Version managers

The hooks skip a `PATH` folder named `shims`, because a file in the project picks the program a tool there runs
([bash and `PATH`](enforcement.md#bash-and-path)).

- They know the folder by that name alone, in any case. A version manager's folder with another name
  (mise can be set to use one), or a tool you linked to mise by hand, is not recognised.
  A file in the project still picks what it runs.
- A wrapper script outside the project that starts a file in the project is not recognised either.
  The hooks follow links and read no script.
- The git hooks `/hermy:start` writes skip neither `shims` nor a folder with a tool linked into the project.
  They matter for commits from your own terminal, which is [out of model](threat-model.md#out-of-model).
- `git status`, which the hooks run, starts the clean filter your git config names.
  The hooks skip a folder where `git-lfs` is a link into the project, but check no other filter program.
  One on `PATH` that is a link into the project still runs, outside the sandbox.
- A git filter marked `required`, as `git lfs install` marks git-lfs, needs its program on `PATH`
  in a folder the hooks do not skip.
  Without it, commands go unchecked while a tracked file that uses it is modified in the main checkout
  and git needs the program to compare it (after a `touch`, or an edit that keeps the size).
  It stays so because running it from `shims` would let a file in the project pick the program.

## What the tripwire leaves to other layers

The tripwire reads no command's text. It records the main checkout before a command and compares after it.

- A worktree outside `.worktrees/` and `.claude/worktrees/` is reported after it is made, not refused before.
  A background command's goes unreported.
- A push is not checked. The `pre-push` hook and branch protection hold a push to the default branch.
  Under jj, which runs no git hooks, and past `--no-verify` or `git send-pack`, branch protection holds it alone.
- A force push of a claimed issue's branch is allowed.
- Deleting a claimed issue's branch is not refused yet (#269).
