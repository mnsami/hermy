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
# agent is the sub-agent making the call, from the payload's top-level
# agent_id (Claude Code's, and Copilot CLI's), kept to [A-Za-z0-9_-] and 128 characters; empty
# when it is absent, as in the main agent's own calls, or no string.
def word: (. >= 48 and . <= 57) or (. >= 65 and . <= 90) or (. >= 97 and . <= 122) or . == 45 or . == 95;
[inputs] | if length == 1 then .[0] | {paths: [.tool_input | if type == "string" then if $big then empty else [split("\n")[] | select(contains("*** ")) | rtrimstr("\r") | capture("^[\\s\u001c-\u001f]*\\*\\*\\* (?:(?:Update|Add|Delete) File|Move to): (?<p>.+)\\z") | .p | (., capture("^(?<t>(?:.*[^\\s\u001c-\u001f])?)[\\s\u001c-\u001f]*\\z").t)] | unique[] end else objects | (.file_path, .notebook_path, .path) | select(. != null) | if type == "string" then . else error("a path that is not a string") end end], command: ((.tool_input | objects | .command) // ""), cwd: (.cwd // ""), call: $c, session: (.session_id | if type == "string" then (if [explode[] | select(word | not)] == [] then . else $s end) else $s end), agent: (.agent_id | if type == "string" then [explode[] | select(word)][:128] | implode else "" end)} else error("not one value") end
