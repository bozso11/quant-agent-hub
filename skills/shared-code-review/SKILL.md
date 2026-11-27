---
name: shared-code-review
description: Review code changes against the team's engineering principles (KISS, DRY, YAGNI and a few others). Use when asked to review a diff, a merge request, a file, or before opening a merge request.
---

# Code review

Review the change, not the whole codebase. Read the diff first, then only as
much surrounding code as you need to judge it.

## What to check

1. **Correct** – Does it do what it claims? Look for wrong logic, off-by-one
   errors, unhandled empty or missing data, and misaligned dates or indices.
2. **KISS** – Is there a simpler way to get the same result? Flag clever code,
   needless abstraction and deep nesting.
3. **DRY** – Is logic copied that already exists in this repo or a team
   library? Point to the existing version.
4. **YAGNI** – Is anything built for a need that does not exist yet (unused
   options, speculative generality)? Suggest removing it.
5. **One job each** – Does each function or module do one thing? Flag
   functions that load, transform and plot in one go.
6. **Readable** – Would a colleague understand it in six months? Check names,
   magic numbers and missing units.
7. **Fails loudly** – Are errors raised rather than swallowed? Flag bare
   `except`, silent fallbacks and silently dropped rows.
8. **Tested** – Is new logic covered by a test or a check someone can rerun?
9. **Safe** – No credentials, tokens or personal absolute paths in the code.

## How to report

- List findings most serious first, each as: `file:line` – the problem – the
  suggested fix.
- Mark each one **must fix** (wrong results or a broken run) or **should fix**
  (a principle is broken but results are right).
- Skip style nitpicks a formatter would handle.
- If nothing serious is found, say so in one line. Do not invent findings.
- Do not rewrite the code unless asked.
