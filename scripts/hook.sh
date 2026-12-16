#!/bin/sh
# The Claude Code hooks' launcher: hooks/hooks.json runs it under /bin/sh,
# through env -u, and it runs issue.sh under a bash -p (no BASH_ENV, no
# function from the environment). The hooks run outside Claude Code's
# sandbox, so a bash, git, sed or jq a command in the project planted on
# PATH would run unsandboxed: every entry that is empty or relative (the
# hook's working directory, which follows the Bash tool's cd), gone, spelled
# physically with a colon (which would split it into a relative one) or a %
# (after which dash and BusyBox read a path option, and may skip the entry,
# so the bash tested would not be the one run), named shims, in any case, as
# given, by a link on the way or where it lands (a version manager's
# stand-ins, asdf's or mise's: a file in the project, .tool-versions or
# mise.toml, which a command there can write, picks the program each runs), or
# lies, physically, at or under the project dir or the checkout of a session
# opened in a subdirectory or worktree: the nearest directory above whose
# .git git takes for a main checkout's (a real directory with no commondir,
# a plain HEAD whose first 255 bytes, as git reads them, read as a ref or an
# object id up to a NUL, objects and refs), else the
# topmost one holding a .git at all and, with none git takes, the project a
# /.worktrees/ path names, since root resolution walks past a .git that is
# no repository, a link or a commondir, and a command can plant those. An
# entry is followed a component at a time (f, as bin/hermy's follow does), so
# its own spelling and every link on the way count, not only where it lands:
# a link in the project a command repointed outside it, or one outside that
# goes through one there. Dropped too is an entry where a program guard, snap,
# trip or link runs (the names in the PATH loop, the core's unpath's too, with
# git-lfs, which git status runs as a clean filter) is a
# link that, followed the same way, enters the project, its target made or
# not, or that cannot be followed yet can run; one that reaches nothing,
# outside the project, is let be. A link is read with the readlink in
# /usr/bin, /bin or NixOS's /run/current-system/sw/bin (u, PATH for that call
# alone), never one on the caller's PATH; with none, an entry with a link on
# the way, or such a program that is one, is dropped. A HEAD is read the same way, with a head and a tr in those, so a
# huge one stalls no hook; with none, no .git is taken. The rest is kept in its physical spelling, and the first
# bash left runs, once a -c : of it has: one that cannot run is refused,
# exit 2, as no bash is, since /bin/sh's own exit for an exec that fails (1,
# 126, 127) blocks nothing; a bash that goes between the two still gets that
# exit, or, under dash, the next one left. Every call names its program, not a
# variable holding its path, which Anthropic's plugin check cannot follow,
# and goes through exec, which runs a file, never an exported function of that
# name, which macOS's /bin/sh imports. The -c : runs as ./bash in that bash's
# directory, since dash's exec by name goes on past a file it cannot run, then
# by name from here, as the last line runs it, since a version manager's bash
# in a directory of another name can fail on the version the working directory
# names.
# bin/hermy drops those at or under the root it resolves too (unpath,
# the same walk). Shell builtins alone until then, readlink, head and tr aside.
# POSIX sh, run without -p, which dash and BusyBox reject.
r=${CLAUDE_PROJECT_DIR:-$PWD} t='' w='' k='' h='[0-9a-fA-F]' u=/usr/bin:/bin:/run/current-system/sw/bin
h=$h$h$h$h$h$h$h$h$h$h; h=$h$h$h$h
case $r in /*) c=$r
  while [ -n "$c" ]; do
    if [ -e "$c/.git" ] || [ -L "$c/.git" ]; then
      t=$c l=''
      [ ! -L "$c/.git" ] && [ -f "$c/.git/HEAD" ] && [ ! -L "$c/.git/HEAD" ] && [ -x "$c/.git/objects" ] && [ -x "$c/.git/refs" ] && [ ! -e "$c/.git/commondir" ] && [ ! -L "$c/.git/commondir" ] && { l=$( (PATH=$u; exec head -c 255) < "$c/.git/HEAD" | (PATH=$u; export LC_ALL=C; exec tr '\000' '\n')); } 2>/dev/null
      # shellcheck disable=SC2254 # h is a pattern: 40 hex digits
      case $l in 'ref: refs/'*|'ref:refs/'*|$h*) k=1; break ;; esac
    fi
    c=${c%/*}
  done ;;
esac
[ -n "$k" ] || case $r in */.worktrees/*) w=${r%%/.worktrees/*} ;; esac
o() { x=$1; while [ -n "$x" ]; do { [ "$x" -ef "$r" ] || [ "$x" -ef "$t" ] || [ "$x" -ef "$w" ]; } && return 0; x=${x%/*}; done; return 1; }
nl='
'
# f: absolute path $1 followed into d, physical; status 2 when a directory on
# the way lies at or under the project (o), 1 when it cannot be followed (past
# 40 links, a step that is no directory, a link unread), or, with no $2, when
# $1 or a link on the way names a shims, in any case, nothing but / and .
# after it (a tool linked to a file of that name is no such folder). d
# itself is the caller's to check. .[.] is the parent directory: Anthropic's
# plugin check reads two dots together as a path above the plugin.
f() {
  p=$1 d='' i=0
  while [ -n "$p" ]; do
    [ -d "${d:-/}" ] || return 1
    ! o "$d" || return 2
    c=${p%%/*}; case $p in */*) p=${p#*/}; p=${p:-.} ;; *) p='' ;; esac
    case $c in ''|.) continue ;; .[.]) d=${d%/*}; continue ;; esac
    [ -n "$2" ] || case $c in [Ss][Hh][Ii][Mm][Ss]) case $p in *[!/.]*|*.[.]*) ;; *) return 1 ;; esac ;; esac
    if [ -L "$d/$c" ]; then
      [ "$i" -lt 40 ] || return 1
      i=$((i + 1))
      y=$( (PATH=$u; exec readlink -n "$d/$c") 2>/dev/null && printf x) || { y=$( (PATH=$u; exec readlink "$d/$c") 2>/dev/null && printf x) && case $y in *"$nl"x) y=${y%?x}x ;; *) false ;; esac; } || return 1
      y=${y%x}
      case $y in '') return 1 ;; /*) d='' ;; esac
      p=$y${p:+/$p}
    else d=$d/$c; fi
  done
  d=${d:-/}
}
s=$PATH: n='' b=''
while [ -n "$s" ]; do
  e=${s%%:*}; s=${s#*:}
  case $e in /*) f "$e" && [ -d "$d" ] && ! o "$d" || continue ;; *) continue ;; esac
  case $d in *:*|*%*|*/[Ss][Hh][Ii][Mm][Ss]) continue ;; esac
  e=$d
  for q in awk bash cat cksum cmp comm cp cut find git git-lfs grep head jj jq ln mkdir mktemp mv ps readlink rm rmdir sed sleep sort stat tr wc xargs; do
    [ -L "$e/$q" ] || continue
    f "$e/$q" tool || { [ "$?" = 1 ] && [ ! -x "$e/$q" ]; } || continue 2
  done
  n=$n${n:+:}$e
  [ -n "$b" ] || [ ! -f "$e/bash" ] || [ ! -x "$e/bash" ] || b=$e
done
[ -n "$b" ] || { printf '%s\n' "hermy: no bash on PATH outside the project at $r, so the hermy ${1-} hook cannot run, and the call is refused. An entry that is empty, relative or lies in the project is skipped, since a command in the project could plant a bash there, and so is one with a % in its name, which some shells cannot search. Also, a version manager's shims folder is skipped, since a file in the project picks the program it runs, and so is a folder where a program the hooks run is a link into the project." >&2; exit 2; }
PATH=$n
export PATH
{ (cd "$b" && exec ./bash -p -c :) && (exec bash -p -c :); } </dev/null >/dev/null 2>&1 || { printf '%s\n' "hermy: the bash at $b/bash, the first on PATH outside the project, cannot run, so the hermy ${1-} hook cannot run, and the call is refused." >&2; exit 2; }
exec bash -p "${0%/*}/issue.sh" "$@"
