# Existing PR

`start` reads this file at step 3 when the user named a PR or step 1 shows one for the issue. `$issue` here stands for the id of the issue `start` runs on: nothing fills it in for this file.

`<branch>` is the first of these that applies; neither does → back to step 3's next bullet:
- The user named a PR → `pull_request_read` `get` (`owner` and `repo` from `repo`, or from the PR's URL under jira): its branch is `head.ref`. Its `head.repo.full_name` is another repository → stop and say a PR from a fork cannot be continued. gitlab: `get_merge_request` with `merge_request_iid`: its branch is its `sourceBranch`, taken without asking only when its author's username is mine; anyone else's → show the branch, author and URL and take it only on the user's yes, else stop (headless → post them as the `<!-- hermy:questions -->` comment and stop; a later comment of mine saying to go on is that yes). No tool returns its source project, so this stands in for the fork stop.
- The issue has an open PR → its `head.ref`; its `head.repo.full_name` is another repository → stop and say a PR from a fork cannot be continued.
  - github: a `closed_by_pull_requests` reference from step 1 whose `pull_request_read` `get` says `state` is open.
  - jira: the PR linked in the ticket's comments, when `pull_request_read` `get` on it says it is open.
  - gitlab: an entry of step 1's `related_merge_requests` (those rows carry no branch) whose `webUrl` is under `repo`, whose `get_merge_request` says `opened` and whose description closes this issue (one that only mentions it is someone else's work): its `sourceBranch` in place of `head.ref`, by the author rule of the first bullet in place of the fork stop.
