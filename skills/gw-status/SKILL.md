---
name: gw-status
description: Show where the current guided-workflow task stands — which stage, what is waiting on the user, and the next command. Run only when the user types /gw-status.
argument-hint: "[task-slug]"
disable-model-invocation: true
---

# /gw-status

Arguments: `$ARGUMENTS`

Read-only. Resolve the slug (arguments, else `.claude/work/CURRENT` in the
main checkout root; no slug → list the folders in `.claude/work/`). Then
report, in at most 8 lines:

- spec and design `status`;
- plan `revision`, and counts of decisions by value (approve / pending /
  reject / modify), including DEV-n rows;
- tasks ticked ✅ out of total;
- worktree path and record status, if one exists;
- **Next:** the one command to run, or the one thing the user must edit.
