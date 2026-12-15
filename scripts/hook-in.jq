# hermy_in's program (issue.sh): $c and $s are the call id and session sed
# read, $big whether the payload is over 1 MiB.
# paths holds file_path, notebook_path and path (Copilot CLI's), each that is
# there, so the guard holds the edit to each; a non-null one that is no
# string fails jq. A tool_input that is a string is Copilot CLI's apply_patch:
# paths holds every file its Update File, Add File, Delete File and Move to
# lines name, and none for a string naming none, which the guard refuses.
# Copilot's parser (codex's) trims whitespace around a hunk header, so a
# header with leading whitespace counts too, and each path is held as
# written and trimmed. Split as a plain string, not a regex: jq's regex
# split is quadratic, and a guard past its timeout lets Copilot's edit through.
# Trimmed by one match anchored at the start, for the same reason: an
# unanchored sub of trailing whitespace is quadratic in a run of it inside
# the path. Even so, reading one costs up to about a second per MiB (a
# million lines holding "*** "), so a string in a payload over 1 MiB is not
# read: no paths, which the guard refuses.
[inputs] | if length == 1 then .[0] | {paths: [.tool_input | if type == "string" then if $big then empty else [split("\n")[] | select(contains("*** ")) | rtrimstr("\r") | capture("^[\\s\u001c-\u001f]*\\*\\*\\* (?:(?:Update|Add|Delete) File|Move to): (?<p>.+)\\z") | .p | (., capture("^(?<t>(?:.*[^\\s\u001c-\u001f])?)[\\s\u001c-\u001f]*\\z").t)] | unique[] end else objects | (.file_path, .notebook_path, .path) | select(. != null) | if type == "string" then . else error("a path that is not a string") end end], command: ((.tool_input | objects | .command) // ""), cwd: (.cwd // ""), call: $c, session: (.session_id | if type == "string" then (if [explode[] | select((. < 48 or . > 57) and (. < 65 or . > 90) and (. < 97 or . > 122) and . != 45 and . != 95)] == [] then . else $s end) else $s end)} else error("not one value") end
