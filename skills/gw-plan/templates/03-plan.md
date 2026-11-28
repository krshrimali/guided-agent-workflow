---
task: <slug>
revision: 1
---

# Plan: <title>

## How the design maps onto the code

<For each D-n: the real files, functions and types it touches, with path:line references.>

## Where I disagree with the design

<Only with evidence (path:line). "None" is a fine answer. The design wins unless you approve a change here.>

- **C-1:** <concern> — evidence: `<path:line>` — proposal: <what instead>

## Risks

- **R-1:** <what could break, and how the plan guards against it>

## Answers to open doubts

- <doubt> → <answer, with evidence>

## Tasks

Each task is small enough to review on its own and names the ACs it serves.

- **T-1:** <what> — files: `<path>` — serves: AC-1 — design: D-1 — proof: `<test name or command>`
- **T-2:** ...

## AC coverage

| AC | Tasks | Proof |
| --- | --- | --- |
| AC-1 | T-1 | `<test>` |
