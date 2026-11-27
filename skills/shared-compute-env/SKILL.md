---
name: shared-compute-env
description: Facts about the team's computing environment – where code runs, where data lives, how to submit jobs, which Python environment to use. Use before running heavy jobs, reading or writing shared data, or installing packages.
---

# Computing environment

> TEMPLATE – the hub maintainers fill this in once. Keep it to facts an agent
> cannot guess. Delete the lines that do not apply.

## Where code runs

- Interactive work: `<machine or service>`
- Heavy jobs: `<cluster / scheduler>`, submitted with `<command>`
- Never run `<what>` on `<where>` (for example, long jobs on the login node)

## Where data lives

- Raw data (read-only): `<path>`
- Shared results: `<path>`
- Scratch (may be deleted): `<path>`

## Python

- Environment: `<how to activate>`
- Install packages with `<tool>`; internal package index: `<URL>`

## Limits

- `<memory / CPU / GPU / disk quotas>`

## Who to ask

- `<name or channel>`
