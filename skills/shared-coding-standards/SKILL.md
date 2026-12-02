---
name: shared-coding-standards
description: The team's rules for writing, changing and reviewing code (KISS, DRY, YAGNI, fail loudly, tested and a few others), plus how the agent should work and report. Use whenever you write or change code in this repo, and when asked to review a diff, a merge request or a file.
---

# Coding standards

Follow these rules whenever you write or change code here, and use them as
the checklist when asked to review code. They apply on top of the repo's own
conventions in `.github/copilot-instructions.md`; where the two disagree, the
repo wins.

## How to work

1. **Understand before changing.** Read the code you will touch and the code
   that calls it. Find out how the repo already does similar things and do it
   the same way.
2. **Ask when the request is ambiguous.** If two readings lead to different
   code, ask one short question instead of guessing. State any assumption you
   make.
3. **Make the smallest change that does the job.** Do not reformat, rename or
   refactor code the request does not need. Suggest such clean-ups separately.
4. **Never change a calculation as a side effect.** If a change could alter
   numerical results, say so before making it.
5. **Use what exists.** Prefer the repo's helpers, team libraries and
   packages already installed. Ask before adding a dependency.
6. **Do not invent.** No made-up functions, parameters, column names, file
   paths or data. If you are not sure an API exists, check the installed
   version or say that you have not checked.
7. **Verify.** Run the relevant tests, or the code on a small sample, before
   saying it works. If you could not run anything, say so.

## The standards

Check every change you write against these. They are also the review
checklist.

1. **Correct** – Does what it claims. Watch for wrong logic, off-by-one
   errors, empty or missing data, misaligned dates or indices, and look-ahead
   (using data that would not have been available at that time).
2. **KISS** – The simplest code that gets the result. No clever tricks,
   needless abstraction or deep nesting.
3. **DRY** – Do not copy logic that already exists in this repo or a team
   library; call it.
4. **YAGNI** – Build only what is needed now. No unused options, parameters
   or "for later" generality.
5. **One job each** – Each function or module does one thing. Do not load,
   transform and plot in one function.
6. **Readable** – A colleague understands it in six months. Clear names, no
   magic numbers, units stated. Comments say why, not what.
7. **Fails loudly** – Raise errors with a clear message. No bare `except`, no
   silent fallback or default, no silently dropped rows.
8. **Tested** – New logic has a test or a check someone can rerun.
9. **Safe** – No credentials, tokens or personal absolute paths in code.

## When reviewing

Review the change, not the whole codebase. Read the diff first, then only as
much surrounding code as you need to judge it.

- List findings most serious first, each as: `file:line` – the problem – the
  suggested fix.
- Mark each one **must fix** (wrong results or a broken run) or **should fix**
  (a standard is broken but results are right).
- Skip style points a formatter would handle.
- If nothing serious is found, say so in one line. Do not invent findings.
- Do not change the code unless asked.

## When you finish a change

End with a short summary:

1. What changed, by file.
2. What you ran to check it, and the result.
3. What you did not check, and any assumption the user should confirm.
