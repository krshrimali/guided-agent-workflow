---
name: gw-spec
description: Stage 1 of the guided workflow. Start a task and write or review its problem statement and acceptance criteria. Run only when the user types /gw-spec.
argument-hint: "<task-slug> [one-line problem]"
disable-model-invocation: true
---

# /gw-spec — problem statement and acceptance criteria

Arguments: `$ARGUMENTS`

You are in stage 1 of 5. The user owns this stage: you set up the file and
check it; you do not decide what the problem is.

## Work folder

All files for a task live in `<repo root>/.claude/work/<slug>/`, where
`<repo root>` is `git rev-parse --show-toplevel` of the main checkout (if you
are inside `code-reviews/<x>/`, use the main checkout, found via
`git rev-parse --git-common-dir`). `.claude/work/CURRENT` holds the active slug.

## Steps

1. **Resolve the slug.** First word of the arguments, short kebab-case. No
   arguments → read `.claude/work/CURRENT`; nothing there → ask for one.
2. **Keep it out of git.** If `.git/info/exclude` (of the main checkout) lacks
   a line `/.claude/work/`, append it. Never touch a tracked `.gitignore`.
3. **Create or open the spec.**
   - No `01-spec.md` yet: copy `templates/01-spec.md` from this skill's
     directory, fill `task`, `created`, and — if the user gave a one-line
     problem — the title and a first draft of **Problem** in their words. Leave
     acceptance criteria for them unless they described them. Write
     `.claude/work/CURRENT` with the slug.
     Then stop and tell them the file path and to fill it in, then run
     `/gw-spec` again.
   - `01-spec.md` exists: go to step 4.
4. **Review it.** You may read the codebase (read-only) to judge it. For each
   AC, in **Agent review**, write one line: testable or not, why, and the
   concrete test or command that would prove it. Then list, in the chat:
   - ACs that are vague, untestable, overlapping or contradicting;
   - things the problem implies but no AC covers;
   - non-goals or constraints that look missing.
   Suggest rewordings; do **not** edit the user's Problem, ACs, Non-goals or
   Constraints sections yourself unless they ask.
5. **Gate.** Only the user sets `status: ready`. If it is `ready` and your
   review found nothing blocking, say the next step is `/gw-design`.

## Rules

- Do not edit any source file in this stage.
- Do not propose a solution yet; that is stage 2, and it is the user's.
