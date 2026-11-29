---
name: gw-status
description: Show where the current guided-workflow task stands — which stage, what is waiting on the user, and the next command. Run only when the user types /gw-status.
argument-hint: "[task-slug]"
disable-model-invocation: true
---

# /gw-status

Arguments: `$ARGUMENTS`

> **margin:** if the work folder has a `state.json`, the task is also managed by margin's Tasks view, which renders `03-plan.md`, `decisions.md` and `build-log.md` from it and reads back edits to `decisions.md`. Treat `state.json` as the source of truth for the plan and build progress, edit decisions only in `decisions.md`, and do not rewrite `03-plan.md` by hand.

Read-only. Resolve the slug (arguments, else `.claude/work/CURRENT` in the
main checkout root; no slug → list the folders in `.claude/work/`). Then
report, in at most 8 lines:

- spec and design `status`, and any `*.proposed.md` waiting for `accept` or `discard`;
- plan `revision`, and counts of decisions by value (approve / pending /
  reject / modify), including DEV-n rows;
- tasks ticked ✅ out of total;
- worktree path and record status, if one exists;
- **Next:** the one command to run, or the one thing the user must edit.
