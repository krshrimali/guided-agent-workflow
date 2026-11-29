---
name: gw-spec
description: Stage 1 of the guided workflow. Start a task and write or review its problem statement and acceptance criteria. Run only when the user types /gw-spec.
argument-hint: "<task-slug> [one-line problem] | accept | discard"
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
4. **Review it and propose a revision.** You may read the codebase (read-only;
   ignore `code-reviews/` and `.claude/`) to judge it. In the chat, for each AC
   say in one line whether it is testable, why, and the test or command that
   would prove it. Then write your revision to **`01-spec.proposed.md`** beside
   the spec, never into `01-spec.md` itself:
   - same front matter as `01-spec.md`;
   - keep the user's wording wherever it is clear;
   - rewrite vague ACs as Given/when/then, add ACs for gaps, and fill every
     remaining `<placeholder>` (problem, non-goals, constraints) from the
     problem and the code; mark anything the user must decide as
     `[decision needed: …]`;
   - keep AC ids; new ones take the next number; no solution.
   List each change in the chat as *where — what — why*, and tell the user to
   diff the two files, edit the proposal if they like, then run
   `/gw-spec accept` or `/gw-spec discard`. Margin's Tasks view shows the same
   proposal as a diff with a revert button on each change.
   If nothing needs changing, write no proposal and say so.
5. **`accept` / `discard`.** `accept`: copy the body of `01-spec.proposed.md`
   (as the user may have edited it) into `01-spec.md`, keeping `01-spec.md`'s
   own front matter, then delete the proposal. `discard`: delete the proposal.
6. **Gate.** Only the user sets `status: ready`. If it is `ready` and your
   review found nothing blocking, say the next step is `/gw-design`.

## Rules

- Do not edit any source file in this stage.
- Do not propose a solution yet; that is stage 2.
- Never write `01-spec.md` except on `accept`.
