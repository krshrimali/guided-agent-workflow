# guided-agent-workflow

Steer Claude Code toward *your* solution. You write the problem and your
design; Claude reasons on it against the real code; you approve, reject or
modify each item; only then does it build — and it leaves a log that tells you
what it did, task by task, before you raise the PR.

```
/gw-spec    -> you: problem + acceptance criteria
               agent: proposes a revised spec; you accept or discard it
/gw-design  -> you: hypothesis, approach, design choices, code practice
               or /gw-design draft: the agent proposes one for you to review
/gw-plan    -> agent: maps your design onto the code, proposes tasks
               you: approve / reject / modify each item in decisions.md
/gw-build   -> agent: builds approved tasks in a review worktree, logs each one
/gw-status  -> where am I, what's next
```

See [docs/workflow.md](docs/workflow.md) for the files, IDs and gates.

## Install

Needs [Claude Code](https://claude.com/claude-code) and a POSIX shell (Git
Bash works on Windows).

```sh
git clone https://github.com/krshrimali/guided-agent-workflow
cd guided-agent-workflow
./install.sh                 # for every repo (~/.claude/skills)
./install.sh ../my-repo      # or for one repo (my-repo/.claude/skills)
```

Start a new Claude Code session in your repo afterwards.

## Use

```text
/gw-spec fix-wrap-cursor Cursor jumps to column 0 when soft-wrap toggles
   ... fill .claude/work/fix-wrap-cursor/01-spec.md, set status: ready
/gw-spec                      # agent reviews your ACs, writes 01-spec.proposed.md
/gw-spec accept               # take its revision (after editing it if you like)
/gw-design                    # fill 02-design.md, set status: ready
/gw-design draft              # ...or let the agent propose one, then accept/discard
/gw-plan                      # agent writes 03-plan.md + decisions.md
   ... edit decisions.md: approve / reject / modify
/gw-plan                      # revises only what you rejected or modified
/gw-build                     # builds in code-reviews/fix-wrap-cursor/
```

Task files live in `.claude/work/<slug>/` and the code in
`code-reviews/<slug>/`; both are added to `.git/info/exclude`, never to your
`.gitignore`.

## UI: margin

[margin](https://github.com/krshrimali/margin)'s **Guided tasks** view (`/?view=tasks`) runs the same workflow
on the same files, with a status strip, a lane per stage, approve/reject/modify on each plan card, a
CodeMirror editor (spec, design, code sketches, pinned code, per-task diffs with line comments), a
hook-gated build runner and a review walkthrough. It keeps structured data in `state.json` next to these
files, renders `03-plan.md`, `decisions.md` and `build-log.md` from it, and reads back hand edits to
`decisions.md`, so you can switch between the terminal and the UI at any point.

## Status

v0: skills and templates, approval checked by `/gw-build`. Hook-enforced gate,
edit journal and a generated review page are next — see the roadmap in
[docs/workflow.md](docs/workflow.md#versions).

## License

MIT
