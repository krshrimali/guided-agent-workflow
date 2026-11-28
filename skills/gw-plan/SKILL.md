---
name: gw-plan
description: Stage 3 of the guided workflow. Reason on the user's design against the real code, write a task plan tied to acceptance criteria, and set up the approve/reject/modify decisions file. Re-run to revise rejected or modified items. Run only when the user types /gw-plan.
argument-hint: "[task-slug]"
disable-model-invocation: true
---

# /gw-plan — reason on the design, then wait for approval

Arguments: `$ARGUMENTS`

> **margin:** if the work folder has a `state.json`, the task is also managed by margin's Tasks view, which renders `03-plan.md`, `decisions.md` and `build-log.md` from it and reads back edits to `decisions.md`. Treat `state.json` as the source of truth for the plan and build progress, edit decisions only in `decisions.md`, and do not rewrite `03-plan.md` by hand.

You are in stage 3 of 5. You read the code and turn the user's design into a
plan they can approve item by item, in the terminal, by editing
`decisions.md`. Nothing is built in this stage.

## Steps

1. **Resolve the task.** Slug from the arguments, else `.claude/work/CURRENT`.
2. **Check stages 1–2.** `01-spec.md` and `02-design.md` must both be
   `status: ready`. If not, point to the stage that is missing and stop.
3. **Read before you write.** Read the spec and design in full, then the code
   they touch. Read-only tools only: Read, Grep, Glob, `git log`/`git blame`,
   and test listings. No edits, no builds that write outside `target/`-style
   output dirs.
4. **First run** (no `03-plan.md`): copy `templates/03-plan.md` and
   `templates/decisions.md` from this skill's directory into the work folder,
   then fill the plan:
   - **How the design maps onto the code:** for each D-n, the real places,
     with `path:line`.
   - **Where I disagree with the design:** only with evidence. The user's
     design wins ties; never quietly switch to your own approach.
   - **Risks** and **Answers to open doubts.**
   - **Tasks:** small, independently reviewable steps. Each names files, the
     AC(s) it serves, the D-n it implements, and its proof (test or command).
   - **AC coverage:** every AC appears; an AC with no task or no proof is a
     blocker — say so.
   Fill `decisions.md` with one row per T-n and one per C-n (concerns), all
   `pending`.
5. **Re-run** (plan exists): read `decisions.md`.
   - `approve` tasks and `dismiss` concerns: leave those items unchanged.
   - `accept` concerns: change the affected tasks to apply the proposal; keep the concern row as `accept`.
   - `reject` / `modify` rows: revise exactly those items per the Note, set
     their Decision back to `pending`, and bump `revision` in the plan.
   - New tasks you need because of a revision: add rows as `pending`.
   - Deviation rows (DEV-n) with a decision: fold approved ones into the plan.
6. **Hand back.** In the chat give: the plan path, a 3–6 line summary, the
   concerns (C-n) you most want answered, and the instruction:
   "Edit the Decision column in `decisions.md`, then run `/gw-plan` to revise
   or `/gw-build` when every task is `approve` and every concern is `accept` or `dismiss`."

## Rules

- No source edits in this stage, even "obvious" one-liners.
- Never edit the user's spec or design files; propose changes as C-n items.
- Never set a decision yourself.
