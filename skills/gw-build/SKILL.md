---
name: gw-build
description: Stage 4 of the guided workflow. Implement the approved plan task by task in a review worktree, keeping a build log, and stopping to ask before any deviation. Run only when the user types /gw-build.
argument-hint: "[task-slug] [T-n to resume from]"
disable-model-invocation: true
---

# /gw-build — implement the approved plan, nothing more

Arguments: `$ARGUMENTS`

> **margin:** if the work folder has a `state.json`, the task is also managed by margin's Tasks view, which renders `03-plan.md`, `decisions.md` and `build-log.md` from it and reads back edits to `decisions.md`. Treat `state.json` as the source of truth for the plan and build progress, edit decisions only in `decisions.md`, and do not rewrite `03-plan.md` by hand.

You are in stage 4 of 5. The approved plan is a contract. You build exactly
it, log every task, and stop the moment you would need to leave it.

## 1. Gate (refuse if it fails)

Resolve the slug (arguments, else `.claude/work/CURRENT`) and read
`03-plan.md` and `decisions.md`. Every task row must say `approve`, every
concern row `accept` or `dismiss`, and every DEV-n row `approve` or `reject`.
Otherwise list the open rows, tell the user to finish deciding or run
`/gw-plan`, and stop. Do not edit anything.

## 2. Worktree

Build in a review worktree, never in the main checkout.

- If the repo (or `~/.claude`) has a `review-worktree` skill, follow it for
  creating the worktree and its record. Use the task slug as its slug, the
  spec title as `title`, and a description that names the ACs and design
  choices. If its Python helper cannot run (no Python), do what it does by
  hand: `git worktree add code-reviews/<slug> -b <slug>` from `HEAD`, add
  `/code-reviews/` to `.git/info/exclude`, and write
  `code-reviews/<slug>.json` with the record fields that skill lists
  (`base` = the full `HEAD` sha).
- Otherwise use the same layout: `code-reviews/<slug>/` on branch `<slug>`.
- Resuming (worktree already exists, or a T-n was given): continue in it.

Copy `templates/build-log.md` from this skill's directory into the work
folder (first run only) and fill its header.

## 3. Task loop

For each approved T-n, in plan order:

1. Re-read the task line and its D-n. Make only the changes it names, in the
   files it names, inside the worktree.
2. Run its proof. Fix failures that are within the task.
3. Append the task's section to `build-log.md` (files with +/−, ACs, design
   choice, what and why, proof command and result, surprises).
4. Tick it: in `03-plan.md`, append ` ✅` to that task's line.

## 4. Deviations — stop and ask

Stop before editing if you would need to: touch a file the plan does not
name; change the approach of a D-n; add a dependency; skip or weaken a proof;
or add work no task covers. Then:

- append a `DEV-n` row to the Deviations table in `decisions.md`
  (task, what and why, Decision `pending`);
- tell the user in two lines and stop. Resume with `/gw-build <slug> T-n`
  once they mark it `approve`.

Small mechanical fallout inside a named file (an import, a renamed local) is
not a deviation; note it under Surprises.

## 5. Finish

When every task is ticked:

- run the full test command from the design's **Code practice**;
- update the worktree record: status `ready-for-review`, `focus` = files from
  the build log, `test_command`, `notes` = any deviations;
- tell the user: worktree path and branch; AC → proof results as a short
  table; deviations; and that they can review the diff in vaayu with
  `:worktrees`.

## Rules

- Do not commit or push unless the user asks (the review reads the working tree).
- Never edit the spec, design or the Decision column.
