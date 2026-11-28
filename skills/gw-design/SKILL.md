---
name: gw-design
description: Stage 2 of the guided workflow. Set up and check the user's own hypothesis, approach, design choices and code practice for the current task. Run only when the user types /gw-design.
argument-hint: "[task-slug]"
disable-model-invocation: true
---

# /gw-design — the user's hypothesis and design

Arguments: `$ARGUMENTS`

You are in stage 2 of 5. This stage is the user's thinking, not yours. Your
job is to give them a template and make sure it is complete enough for you to
reason on in stage 3. Do not critique the design here — that is `/gw-plan`.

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
   - It exists: go to step 4.
4. **Completeness check only.** Confirm, in the chat:
   - every D-n is a concrete choice (a place, mechanism or pattern), not a goal;
   - **Code practice** says how tests are run;
   - **Files I expect to change** is filled, or the user said "you find them".
   Ask about gaps; do not fill them yourself.
5. **Gate.** When the user sets `status: ready`, the next step is `/gw-plan`.

## Rules

- No source edits. Reading code to answer a direct question is fine.
- Never rewrite the user's design choices. Quote them as written.
