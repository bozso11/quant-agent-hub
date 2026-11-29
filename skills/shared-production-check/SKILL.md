---
name: shared-production-check
description: Gap analysis of quant code against the team's production standard for scheduled batch jobs (daily or weekly runs). Use when research code, such as a model application script, is about to be handed over to run on a schedule, when a production job is changed, or when asked whether code is production ready.
---

# Production check

Research code that works is not yet production code. This skill lists what is
missing, and fixes it only if asked.

## The standard

The job runs unattended once a day or once a week. If it fails, someone looks
at it and reruns it an hour or two later. So the code must:

- fail loudly rather than produce wrong or partial output,
- say clearly what went wrong,
- be safe to rerun.

Out of scope: high availability, redundancy, failover, automatic retries,
monitoring infrastructure, performance tuning. Do not report these as gaps.

## Pick the scope

| Scope | Use when | What to read |
|---|---|---|
| **Full** | First hand-over of a job | The entry point and everything it calls |
| **Partial** | The user names files or a module | Only those, plus what they call |
| **Change** | The job is already in production | The diff, plus code it touches |

Take the scope from the request. If it is unclear, ask once.

## What to check

1. **Runs unattended** – One command starts it. No notebook, no manual step,
   no prompt. The run date is an argument, not edited in the code.
2. **Configuration** – No hard-coded paths, dates or environment names. No
   credentials in code.
3. **Inputs are validated** – Before computing: inputs exist, are for the
   right date, are not empty, have the expected columns and plausible values.
   Otherwise the job stops.
4. **Fails loudly** – Errors stop the job with a non-zero exit code and a
   clear message. No bare `except`, no silent fallback or default value.
5. **Safe to rerun** – Running twice for the same date gives the same result
   and no duplicates. A failed run leaves no output that looks complete.
6. **Logging** – Uses a logger, not `print`. Records start and end, run date,
   input sources and row counts, model version, output location, warnings.
   Enough to diagnose a failure without rerunning.
7. **Edge cases** – Empty data, missing day or asset, holidays, NaNs, first
   run without history, new or removed instruments.
8. **Output is checked** – A sanity check before publishing: row count,
   missing values, values in a plausible range.
9. **Reproducible** – Dependencies pinned. The model or parameters are loaded
   by explicit version, not "latest". Seeds fixed.
10. **Tested** – One end-to-end test on small sample data, plus tests for the
    core calculation.
11. **Handover note** – A short README: what it does, how to run it, how to
    rerun a past date, inputs, outputs, who to contact.

In **Change** scope, apply only the items the change affects, and check that
the change does not weaken one that was already met.

## How to report

A table, most serious first:

| # | Item | Status | Where | What is missing | Effort |
|---|---|---|---|---|---|

- Status: **Gap – blocking** (can cause wrong, partial or silently missing
  output), **Gap**, **OK** or **n/a**.
- Where: `file:line`. Effort: S, M or L.
- End with one line: **Ready**, **Ready once blocking gaps are closed**, or
  **Not ready**.
- Report only what you saw in the code. Do not invent gaps.

## Offering to fix

After the report, ask which gaps to close. Do not change code before the user
chooses.

When fixing:

- Change behaviour around the calculation, never the calculation itself.
- Run the job on the same input before and after, and confirm the output is
  identical. Report the comparison.
- One gap per commit, so each change is easy to review.
