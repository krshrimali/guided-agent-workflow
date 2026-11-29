---
name: gw-design
description: Stage 2 of the guided workflow. Set up and check the user's own hypothesis, approach, design choices and code practice for the current task, or draft one for them to review. Run only when the user types /gw-design.
argument-hint: "[task-slug] [draft | accept | discard]"
disable-model-invocation: true
---

# /gw-design — the user's hypothesis and design

Arguments: `$ARGUMENTS`

You are in stage 2 of 5. This stage is the user's thinking, not yours: by
default you give them a template and check it is complete enough for you to
reason on in stage 3. Do not critique the design here — that is `/gw-plan`.
With `draft`, the user asks you to write the design yourself; they review it
as a proposal, so nothing reaches `02-design.md` until they accept it.

## Steps

1. **Resolve the task.** Slug from the arguments, else `.claude/work/CURRENT`
   (in the main checkout's root). Open `.claude/work/<slug>/`.
2. **Check stage 1.** `01-spec.md` must exist with `status: ready`. If not,
   say so and point to `/gw-spec`. Stop.
3. **Create or open the design.**
   - No `02-design.md`: copy `templates/02-design.md` from this skill's
     directory, fill `task`, and the title from the spec. If the user wrote
     their approach in the arguments or the chat, put it in **Approach** in
     their words and split any distinct choices into D-n items; ask before
     inventing any. Tell them the path and to fill it in, then run
     `/gw-design` again. Stop.
   - It exists: go to step 4 (or 5 with `draft`, 6 with `accept`/`discard`).
4. **Completeness check.** Confirm, in the chat:
   - every D-n is a concrete choice (a place, mechanism or pattern), not a goal;
   - **Code practice** says how tests are run;
   - **Files I expect to change** is filled, or the user said "you find them".
   If there are gaps, write `02-design.proposed.md` (same front matter) with
   ONLY the gaps filled and every other line as the user wrote it, and list
   each change as *where — what — why*. Then point to step 6.
5. **`draft`.** Read the spec and the code it touches (read-only; ignore
   `code-reviews/` and `.claude/`). Write `02-design.proposed.md`: same front
   matter, the template filled from your own reading — hypothesis with
   evidence (path:line), approach, D-n choices each at path:line with one
   clause of why (name the rejected alternative when it is close), code
   practice from the repo's conventions with the exact test command, files to
   change, open doubts. Keep anything the user already wrote and build around
   it. List each section or D-n you wrote as *where — what — why*.
6. **`accept` / `discard`.** Tell the user to diff the proposal against
   `02-design.md` and edit it if they like (margin's Tasks view shows it as a
   diff with a revert button per change). `accept`: copy the proposal's body
   into `02-design.md`, keeping its own front matter, and delete the
   proposal. `discard`: delete the proposal.
7. **Gate.** When the user sets `status: ready`, the next step is `/gw-plan`.

## Rules

- No source edits. Reading code to answer a direct question is fine.
- Never rewrite the user's design choices. Quote them as written.
- Never write `02-design.md` except on `accept`.
