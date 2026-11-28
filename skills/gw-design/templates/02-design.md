---
task: <slug>
status: draft   # draft -> ready (you set it)
---

# Design: <title>

## Hypothesis

<Why you think the problem happens, or what the solution hinges on.>

## Approach

<How you want it solved, in your own words. Name the mechanism, not just the goal.>

## Design choices

Each choice gets an ID so the plan and the build can point back to it.

- **D-1:** <e.g. "Handle this in the buffer layer, not the renderer.">
- **D-2:** ...

## Code practice

- **Follow:** <patterns, existing modules or functions to reuse, naming, error handling>
- **Avoid:** <patterns, dependencies or shortcuts you do not want>
- **Tests:** <where tests go, what kind, the command that runs them>

## Files I expect to change

- `<path>`: <why>

## Open doubts

- <Anything you are unsure of and want the agent to check.>
