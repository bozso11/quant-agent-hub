---
name: shared-qa
description: Quality checks to run before calling research code or results finished. Use before reporting a task as done, before sharing numbers, charts or backtest results, and when asked to QA or sanity-check work.
---

# QA before "done"

Work through the list. Run the checks; do not reason about whether they would
pass.

## Checklist

1. **It runs** – Run the code end to end from a clean start. Run the existing
   tests.
2. **The data is what you think it is** – Check shape, date range, duplicates,
   missing values and units. Print them; do not assume.
3. **No look-ahead** – Every value used at time *t* was known at time *t*.
   Check lags, joins, fills and any full-sample statistic (means, scalers,
   fitted parameters).
4. **The numbers are plausible** – Compare with a known benchmark, a previous
   run or a back-of-the-envelope figure. A result that looks too good is a bug
   until shown otherwise.
5. **It is reproducible** – Random seeds are fixed, inputs are identified
   (source and date), and a second run gives the same numbers.
6. **One edge case** – Try at least one awkward input: empty data, a single
   asset, a missing day.

## How to report

State plainly:

- what was checked and passed,
- what failed, with the output,
- what was **not** checked and why.

Never write "verified" for something you did not run.
