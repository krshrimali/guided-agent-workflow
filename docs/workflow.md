# The workflow

Five stages. You own the first two and the approval; the agent reasons, builds
and reports. Nothing is built until every plan item is approved.

The agent can also draft the first two for you: it never writes your spec or
design directly, it writes a `*.proposed.md` beside it, and nothing changes
until you accept it (after editing or reverting any part).

```
1. /gw-spec    you write   problem + acceptance criteria (AC-n)        gate: you set status: ready
               agent       proposes a revision -> 01-spec.proposed.md -> /gw-spec accept | discard
2. /gw-design  you write   hypothesis, approach, choices (D-n), practice gate: you set status: ready
               or agent    /gw-design draft -> 02-design.proposed.md -> /gw-design accept | discard
3. /gw-plan    agent       maps D-n onto code, concerns (C-n), tasks (T-n)
                           -> you edit decisions.md: approve / reject / modify
                           -> /gw-plan again revises only rejected/modified items
4. /gw-build   agent       builds approved T-n in code-reviews/<slug>/, logs each task,
                           stops and files DEV-n before leaving the plan
5. review      you         build-log.md + the worktree diff (vaayu :worktrees)
```

`/gw-status` tells you where a task stands and what to run next.

## The work folder

```
<repo>/.claude/work/
  CURRENT              active task slug
  <slug>/
    01-spec.md         AC-n                     (you)
    02-design.md       D-n                      (you)
    0x-*.proposed.md   the agent's revision of a doc, until you accept or discard it
    03-plan.md         C-n, R-n, T-n, coverage  (agent)
    decisions.md       approve/reject/modify per T-n, C-n, DEV-n  (you)
    build-log.md       one section per T-n      (agent)
```

`/.claude/work/` is added to `.git/info/exclude`, so none of it lands in a PR.
The code itself is built in a git worktree at `code-reviews/<slug>/` (also
excluded), compatible with the `review-worktree` skill.

## IDs

| ID | Defined in | Points to |
| --- | --- | --- |
| AC-n | 01-spec.md | — |
| D-n | 02-design.md | — |
| C-n, R-n | 03-plan.md | D-n, files |
| T-n | 03-plan.md | AC-n, D-n, files, proof |
| DEV-n | decisions.md | T-n |

## Versions

- **v0 (this):** skills + templates. The approval gate is checked by
  `/gw-build` itself.
- **v1:** a PreToolUse hook blocks Edit/Write and file-changing shell commands
  until every decision is `approve` (reads stay allowed); a PostToolUse hook
  writes `journal.jsonl`; commits carry `Task:`/`AC:` trailers.
- **v2:** `/gw-report` renders AC → task → files → proof as a page.
- **v3:** packaged as a Claude Code plugin.
